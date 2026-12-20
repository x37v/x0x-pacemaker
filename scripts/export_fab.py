#!/usr/bin/env python3
"""Plot a versioned two-layer fabrication ZIP from the committed KiCad project."""
from io import BytesIO
from pathlib import Path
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
        plots = sorted(p for p in (work/'plots').iterdir() if p.suffix in EXTENSIONS)
        if len(plots) != len(EXTENSIONS) or {p.suffix for p in plots} != EXTENSIONS:
            raise SystemExit('Expected seven Gerbers and one combined drill file.')
        with ZipFile(work/'board.zip', 'w', ZIP_DEFLATED) as archive:
            archive.comment = commit.encode()
            for plot in plots:
                archive.write(plot, plot.name)
        out = ROOT/'fab'
        out.mkdir(exist_ok=True)
        shutil.copyfile(work/'rear.svg', out/f'{name}-rear.svg')
        shutil.copyfile(work/'board.zip', out/f'{name}.zip')
        print(f'Exported fab/{name}.zip and fab/{name}-rear.svg from {commit}')


if __name__ == '__main__':
    main()
