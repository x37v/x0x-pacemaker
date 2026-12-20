#!/usr/bin/env python3
"""Plot standard and PCBWay fabrication ZIPs from the committed KiCad project."""
from io import BytesIO
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
BOARD = 'pacemaker.kicad_pcb'
LAYERS = 'F.Cu,B.Cu,F.Mask,B.Mask,F.Silkscreen,B.Silkscreen,Edge.Cuts'
EXTENSIONS = {'.gtl', '.gbl', '.gts', '.gbs', '.gto', '.gbo', '.gm1', '.drl'}


def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)


def gerber_commands(data):
    """Compare KiCad plots without X2 metadata or format-dependent aperture IDs."""
    apertures = {}
    selected = None
    for line in data.splitlines():
        if line.startswith(('G04', '%T')):
            continue
        definition = re.fullmatch(r'%ADD(\d+)(.+)', line)
        if definition:
            apertures[definition[1]] = definition[2]
            continue
        select = re.fullmatch(r'D(\d+)\*', line)
        if select:
            # X2 can allocate several tools for one shape with different attributes.
            shape = apertures[select[1]]
            if shape != selected:
                yield shape
                selected = shape
        else:
            yield line


def drill_commands(data):
    """Normalize KiCad metric decimal coordinates to integer micrometres."""
    if 'METRIC' not in data:
        raise SystemExit('Expected a metric drill file.')
    for line in data.splitlines():
        if line.startswith('T'):
            yield line
        elif line.startswith(('X', 'Y', 'G85')):
            yield re.sub(r'-?\d+\.\d+', lambda m: str(round(float(m[0])*1000)), line)


def collect_plots(folder):
    files = [p for p in folder.iterdir() if p.suffix in EXTENSIONS]
    plots = {p.suffix: p for p in files}
    if len(files) != len(EXTENSIONS) or plots.keys() != EXTENSIONS or any(
            not p.stat().st_size for p in files):
        raise SystemExit(f'Expected seven Gerbers and one combined drill file in {folder}.')
    return plots


def compare_plots(standard, pcbway):
    for ext, path in standard.items():
        a, b = path.read_text(), pcbway[ext].read_text()
        if ext != '.drl' and re.search(r'^%T[FAOD]', b, re.MULTILINE):
            raise SystemExit(f'Unexpected X2 attributes in PCBWay plot {path.name}.')
        commands = drill_commands if ext == '.drl' else gerber_commands
        if list(commands(a)) != list(commands(b)):
            raise SystemExit(f'PCBWay plot differs from standard export in {path.name}.')


def write_zip(destination, plots, commit, outline):
    with ZipFile(destination, 'w', ZIP_DEFLATED) as archive:
        archive.comment = commit.encode()
        for plot in sorted(plots.values()):
            filename = plot.with_suffix(outline).name if plot.suffix == '.gm1' else plot.name
            archive.write(plot, filename)


def main():
    cli = shutil.which('kicad-cli') or '/Applications/KiCad/KiCad.app/Contents/MacOS/kicad-cli'
    if not Path(cli).is_file():
        raise SystemExit('Install KiCad 10 and put kicad-cli on PATH.')
    commit = git('rev-parse', 'HEAD').decode().strip()
    if git('diff', '--name-only', commit, '--'):
        raise SystemExit('Commit tracked changes before exporting a stamped board.')
    sha = git('rev-parse', '--short=8', commit).decode().strip()
    define = ['-D', f'GIT_SHA={sha}']
    name = f'pacemaker-{sha}'
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        # Pin every input to one revision, even if the working copy changes mid-plot.
        snapshot = git('archive', '--format=zip', commit, '--', '*.kicad_sch',
                       BOARD, 'pacemaker.kicad_pro', 'pacemaker.kicad_sym',
                       'pacemaker.pretty', 'fp-lib-table', 'sym-lib-table')
        with ZipFile(BytesIO(snapshot)) as source:
            source.extractall(work)

        def pcb(*args):
            subprocess.run([cli, 'pcb', *args, BOARD], cwd=work, check=True)

        try:
            pcb('drc', *define, '--refill-zones', '--all-track-errors', '--schematic-parity',
                '--exit-code-violations', '-o', 'drc.rpt')
        except subprocess.CalledProcessError:
            if (work/'drc.rpt').exists():
                print((work/'drc.rpt').read_text())
            raise SystemExit('DRC failed. No new archive was created.')
        pcb('export', 'svg', *define, '--mode-single', '--page-size-mode', '2',
            '--exclude-drawing-sheet', '--black-and-white', '-m',
            '-l', 'B.Silkscreen,Edge.Cuts', '-o', 'rear.svg')
        proof = (work/'rear.svg').read_text()
        for label in (f'Pacemaker altered by xnor   {sha}', 'https://github.com/x37v/x0x-pacemaker'):
            if label not in proof:
                raise SystemExit(f'Missing rear silkscreen label: {label}')
        pcb('export', 'gerbers', *define, '--check-zones', '-l', LAYERS, '-o', 'plots/')
        pcb('export', 'drill', '--excellon-units', 'mm', '-o', 'plots/')
        pcb('export', 'gerbers', *define, '--check-zones', '--no-x2', '--no-netlist',
            '-l', LAYERS, '-o', 'pcbway/')
        pcb('export', 'drill', '--excellon-units', 'mm', '--excellon-min-header',
            '--excellon-zeros-format', 'suppressleading', '-o', 'pcbway/')

        standard = collect_plots(work/'plots')
        pcbway = collect_plots(work/'pcbway')
        compare_plots(standard, pcbway)
        write_zip(work/f'{name}.zip', standard, commit, '.gm1')
        write_zip(work/f'{name}-pcbway.zip', pcbway, commit, '.gko')

        out = ROOT/'fab'
        out.mkdir(exist_ok=True)
        (work/'rear.svg').rename(work/f'{name}-rear.svg')
        print(f'Exporting revision {commit}')
        for suffix in ('.zip', '-pcbway.zip', '-rear.svg'):
            filename = name + suffix
            shutil.copyfile(work/filename, out/filename)
            print(f'  fab/{filename}')


if __name__ == '__main__':
    main()
