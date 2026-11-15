<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<!-- converted from binary EAGLE 4.11 by Eagle Exhumer eagle_bin 1.0 -->
<eagle version="6.0.0">
<drawing>
<settings>
<setting alwaysvectorfont="no" />
<setting verticaltext="up" />
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch" />
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="yes" active="yes" />
<layer number="2" name="Route2" color="1" fill="3" visible="yes" active="yes" />
<layer number="3" name="Route3" color="4" fill="3" visible="yes" active="yes" />
<layer number="4" name="Route4" color="1" fill="4" visible="yes" active="yes" />
<layer number="5" name="Route5" color="4" fill="4" visible="yes" active="yes" />
<layer number="6" name="Route6" color="1" fill="8" visible="yes" active="yes" />
<layer number="7" name="Route7" color="4" fill="8" visible="yes" active="yes" />
<layer number="8" name="Route8" color="1" fill="2" visible="yes" active="yes" />
<layer number="9" name="Route9" color="4" fill="2" visible="yes" active="yes" />
<layer number="10" name="Route10" color="1" fill="7" visible="yes" active="yes" />
<layer number="11" name="Route11" color="4" fill="7" visible="yes" active="yes" />
<layer number="12" name="Route12" color="1" fill="5" visible="yes" active="yes" />
<layer number="13" name="Route13" color="4" fill="5" visible="yes" active="yes" />
<layer number="14" name="Route14" color="1" fill="6" visible="yes" active="yes" />
<layer number="15" name="Route15" color="4" fill="6" visible="yes" active="yes" />
<layer number="16" name="Bottom" color="1" fill="1" visible="yes" active="yes" />
<layer number="17" name="Pads" color="2" fill="1" visible="yes" active="yes" />
<layer number="18" name="Vias" color="2" fill="1" visible="yes" active="yes" />
<layer number="19" name="Unrouted" color="6" fill="1" visible="yes" active="yes" />
<layer number="20" name="Dimension" color="15" fill="1" visible="yes" active="yes" />
<layer number="21" name="tPlace" color="7" fill="1" visible="yes" active="yes" />
<layer number="22" name="bPlace" color="14" fill="1" visible="yes" active="yes" />
<layer number="23" name="tOrigins" color="15" fill="1" visible="yes" active="yes" />
<layer number="24" name="bOrigins" color="15" fill="1" visible="yes" active="yes" />
<layer number="25" name="tNames" color="7" fill="1" visible="yes" active="yes" />
<layer number="26" name="bNames" color="14" fill="1" visible="yes" active="yes" />
<layer number="27" name="tValues" color="7" fill="1" visible="yes" active="yes" />
<layer number="28" name="bValues" color="7" fill="1" visible="yes" active="yes" />
<layer number="29" name="tStop" color="7" fill="3" visible="yes" active="yes" />
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="yes" />
<layer number="31" name="tCream" color="7" fill="4" visible="yes" active="yes" />
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="yes" />
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="yes" />
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="yes" />
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="yes" />
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="yes" />
<layer number="37" name="tTest" color="7" fill="1" visible="yes" active="yes" />
<layer number="38" name="bTest" color="7" fill="1" visible="yes" active="yes" />
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="yes" />
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="yes" />
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="yes" />
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="yes" />
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="yes" />
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="yes" />
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="yes" />
<layer number="46" name="Milling" color="3" fill="1" visible="yes" active="yes" />
<layer number="47" name="Measures" color="7" fill="1" visible="yes" active="yes" />
<layer number="48" name="Document" color="7" fill="1" visible="yes" active="yes" />
<layer number="49" name="Reference" color="7" fill="1" visible="yes" active="yes" />
<layer number="51" name="tDocu" color="7" fill="1" visible="yes" active="yes" />
<layer number="52" name="bDocu" color="7" fill="1" visible="yes" active="yes" />
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes" />
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes" />
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes" />
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes" />
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes" />
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes" />
<layer number="250" name="Descript" color="7" fill="1" visible="no" active="no" />
<layer number="251" name="SMDround" color="7" fill="1" visible="no" active="no" />
</layers>
<schematic>
<description />
<libraries>
<library name="audioint">
<packages>
<package name="POT/SINGLE/PANASONIC">
<text x="-3.956" y="6.061" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.656" y="-6.561" size="1.27" layer="27">&gt;VALUE</text>
<pad name="P$1" x="0" y="0" drill="1.0922" diameter="1.7" />
<pad name="P$2" x="2.5" y="0" drill="1.0922" diameter="1.7" />
<pad name="P$3" x="-2.5" y="0" drill="1.0922" diameter="1.7" />
<wire x1="-4.8" y1="5.3" x2="0" y2="5.3" width="0.127" layer="21" />
<wire x1="0" y1="5.3" x2="4.8" y2="5.3" width="0.127" layer="21" />
<pad name="P$4" x="-4.85" y="-2.2" drill="2.1082" diameter="3.2" />
<pad name="P$5" x="4.85" y="-2.2" drill="2.1082" diameter="3.2" />
<wire x1="-4.8" y1="5.3" x2="-4.8" y2="-4.6" width="0.127" layer="21" />
<wire x1="-4.8" y1="-4.6" x2="4.8" y2="-4.6" width="0.127" layer="21" />
<wire x1="4.8" y1="-4.6" x2="4.8" y2="5.3" width="0.127" layer="21" />
<wire x1="0" y1="5.3" x2="0" y2="3.5" width="0.127" layer="21" />
</package>
<package name="POT/SINGLE/ALPHA">
<text x="-4.056" y="4.861" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.556" y="-7.361" size="1.27" layer="27">&gt;VALUE</text>
<pad name="P$2" x="0" y="0" drill="1.0922" diameter="1.7" />
<pad name="P$1" x="2.5" y="0" drill="1.0922" diameter="1.7" />
<pad name="P$3" x="-2.5" y="0" drill="1.0922" diameter="1.7" />
<wire x1="-5" y1="4.5" x2="0" y2="4.5" width="0.127" layer="21" />
<wire x1="0" y1="4.5" x2="5" y2="4.5" width="0.127" layer="21" />
<pad name="P$4" x="-5" y="-3.3" drill="2.1082" diameter="3.2" />
<pad name="P$5" x="5" y="-3.3" drill="2.1082" diameter="3.2" />
<wire x1="-5" y1="4.5" x2="-5" y2="-5.7" width="0.127" layer="21" />
<wire x1="-5" y1="-5.7" x2="5" y2="-5.7" width="0.127" layer="21" />
<wire x1="5" y1="-5.7" x2="5" y2="4.5" width="0.127" layer="21" />
<wire x1="0" y1="4.5" x2="0" y2="2.7" width="0.127" layer="21" />
</package>
<package name="POT/SINGLE/PANASONIC/VERT">
<text x="-3.356" y="6.561" size="1.27" layer="25">&gt;NAME</text>
<text x="-4.156" y="-9.561" size="1.27" layer="27">&gt;VALUE</text>
<pad name="P$1" x="-2.5" y="-7" drill="1.0922" diameter="1.7" />
<pad name="P$2" x="0" y="-7" drill="1.0922" diameter="1.7" />
<pad name="P$3" x="2.5" y="-7" drill="1.0922" diameter="1.7" />
<wire x1="-4.9" y1="6" x2="4.9" y2="6" width="0.127" layer="21" />
<pad name="P$4" x="-4.4" y="0" drill="2.1082" diameter="3.2" />
<pad name="P$5" x="4.4" y="0" drill="2.1082" diameter="3.2" />
<wire x1="-4.9" y1="6" x2="-4.9" y2="-6.5" width="0.127" layer="21" />
<wire x1="-4.9" y1="-6.5" x2="4.9" y2="-6.5" width="0.127" layer="21" />
<wire x1="4.9" y1="-6.5" x2="4.9" y2="6" width="0.127" layer="21" />
<circle x="0" y="0" radius="4" width="0.127" layer="21" />
<circle x="0" y="0" radius="3" width="0.127" layer="21" />
<wire x1="-2.6" y1="-1.3" x2="2.6" y2="-1.3" width="0.127" layer="21" />
</package>
<package name="HOLE-PAD-#4">
<pad name="B2,8" x="0" y="0" drill="3.175" diameter="5.588" />
<circle x="0" y="0" radius="0.635" width="0.4572" layer="51" />
<circle x="0" y="0" radius="2.921" width="0.1524" layer="21" />
<wire x1="0" y1="2.921" x2="0" y2="2.667" width="0.0508" layer="21" />
<wire x1="0" y1="-2.667" x2="0" y2="-2.921" width="0.0508" layer="21" />
<circle x="0" y="0" radius="3.175" width="0.8128" layer="39" />
<circle x="0" y="0" radius="3.175" width="0.8128" layer="40" />
<circle x="0" y="0" radius="3.175" width="0.8128" layer="43" />
<wire x1="-1.778" y1="0" x2="0" y2="-1.778" width="2.286" layer="51" curve="90" cap="flat" />
<wire x1="0" y1="1.778" x2="1.778" y2="0" width="2.286" layer="51" curve="-90" cap="flat" />
<circle x="0" y="0" radius="1.5" width="0.2032" layer="21" />
</package>
<package name="H0LE/PAD/4-40">
<pad name="P$1" x="0" y="0" drill="3.175" diameter="5.588" />
<circle x="0" y="0" radius="3.556" width="0.127" layer="21" />
</package>
<package name="JMP/10P/DIP/SHROUD">
<pad name="1" x="-5.08" y="-1.27" drill="0.9144" diameter="1.524" shape="square" />
<pad name="2" x="-5.08" y="1.27" drill="0.9144" diameter="1.524" />
<pad name="3" x="-2.54" y="-1.27" drill="0.9144" diameter="1.524" />
<pad name="4" x="-2.54" y="1.27" drill="0.9144" diameter="1.524" />
<pad name="5" x="0" y="-1.27" drill="0.9144" diameter="1.524" />
<pad name="6" x="0" y="1.27" drill="0.9144" diameter="1.524" />
<pad name="7" x="2.54" y="-1.27" drill="0.9144" diameter="1.524" />
<pad name="8" x="2.54" y="1.27" drill="0.9144" diameter="1.524" />
<pad name="9" x="5.08" y="-1.27" drill="0.9144" diameter="1.524" />
<pad name="10" x="5.08" y="1.27" drill="0.9144" diameter="1.524" />
<wire x1="-1.9" y1="-3.32" x2="-1.9" y2="-4.03" width="0.2032" layer="21" />
<wire x1="1.9" y1="-3.32" x2="1.9" y2="-4.03" width="0.2032" layer="21" />
<wire x1="-7.5" y1="-1.97" x2="-6.8" y2="-3.04" width="0.4064" layer="21" />
<wire x1="-6.8" y1="-3.04" x2="-6.1" y2="-1.97" width="0.4064" layer="21" />
<wire x1="-6.1" y1="-1.97" x2="-7.5" y2="-1.97" width="0.4064" layer="21" />
<text x="-7.6" y="-5.61" size="1.27" layer="25">&gt;NAME</text>
<text x="-8.35" y="4.55" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="-10.21" y1="-4.1" x2="-10.21" y2="4.1" width="0.2032" layer="21" />
<wire x1="-10.21" y1="-4.1" x2="10.21" y2="-4.1" width="0.2032" layer="21" />
<wire x1="10.21" y1="-4.1" x2="10.21" y2="4.1" width="0.2032" layer="21" />
<wire x1="10.21" y1="4.1" x2="-10.21" y2="4.1" width="0.2032" layer="21" />
<wire x1="-9.41" y1="-3.3" x2="-9.41" y2="3.3" width="0.2032" layer="21" />
<wire x1="-9.41" y1="3.3" x2="9.41" y2="3.3" width="0.2032" layer="21" />
<wire x1="9.41" y1="3.3" x2="9.41" y2="-3.3" width="0.2032" layer="21" />
<wire x1="9.41" y1="-3.3" x2="1.9" y2="-3.3" width="0.2032" layer="21" />
<wire x1="-1.9" y1="-3.3" x2="-9.41" y2="-3.3" width="0.2032" layer="21" />
<wire x1="-10.21" y1="4.1" x2="-9.41" y2="3.3" width="0.2032" layer="21" />
<wire x1="-10.21" y1="-4.1" x2="-9.41" y2="-3.3" width="0.2032" layer="21" />
<wire x1="10.21" y1="4.1" x2="9.41" y2="3.3" width="0.2032" layer="21" />
<wire x1="9.41" y1="-3.3" x2="10.21" y2="-4.1" width="0.2032" layer="21" />
</package>
<package name="0805A">
<wire x1="1.999" y1="-1.088" x2="1.999" y2="1.088" width="0.2032" layer="21" />
<wire x1="1.999" y1="1.088" x2="-1.999" y2="1.088" width="0.2032" layer="21" />
<wire x1="-1.999" y1="1.088" x2="-1.999" y2="-1.088" width="0.2032" layer="21" />
<wire x1="-1.999" y1="-1.088" x2="1.999" y2="-1.088" width="0.2032" layer="21" />
<smd name="+" x="1.091" y="0" dx="1.27" dy="1.524" layer="1" />
<smd name="-" x="-1.091" y="0" dx="1.27" dy="1.524" layer="1" />
<text x="-2.286" y="1.651" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.286" y="-2.921" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="RES-VERT-.1">
<pad name="1" x="-1.27" y="0" drill="0.8128" diameter="1.4224" />
<pad name="2" x="1.27" y="0" drill="0.8128" diameter="1.4224" />
<text x="0.254" y="1.016" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="0.254" y="-2.2098" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<wire x1="1.27" y1="0" x2="0.635" y2="0" width="0.6096" layer="21" />
<rectangle x1="0.254" y1="-0.3048" x2="0.5588" y2="0.3048" layer="21" />
<wire x1="-0.635" y1="0" x2="-1.27" y2="0" width="0.6096" layer="21" />
<rectangle x1="-0.635" y1="-0.3048" x2="-0.3302" y2="0.3048" layer="21" />
<rectangle x1="-0.3302" y1="-0.3048" x2="0.254" y2="0.3048" layer="21" />
<circle x="-1.27" y="0" radius="1.27" width="0.127" layer="21" />
</package>
<package name="RES-VERT-.2">
<pad name="1" x="-3.81" y="0" drill="0.8128" diameter="1.4224" />
<pad name="2" x="1.27" y="0" drill="0.8128" diameter="1.4224" />
<text x="-2.286" y="1.016" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.286" y="-2.2098" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<wire x1="1.27" y1="0" x2="0.635" y2="0" width="0.6096" layer="21" />
<rectangle x1="0.254" y1="-0.3048" x2="0.5588" y2="0.3048" layer="21" />
<wire x1="-3.175" y1="0" x2="-3.81" y2="0" width="0.6096" layer="21" />
<rectangle x1="-3.175" y1="-0.3048" x2="-2.8702" y2="0.3048" layer="21" />
<circle x="-3.81" y="0" radius="1.27" width="0.127" layer="21" />
<rectangle x1="-2.8956" y1="-0.3048" x2="0.3048" y2="0.3048" layer="21" />
</package>
<package name="0603">
<wire x1="1.618" y1="-0.707" x2="1.618" y2="0.707" width="0.2032" layer="21" />
<wire x1="1.618" y1="0.707" x2="-1.618" y2="0.707" width="0.2032" layer="21" />
<wire x1="-1.618" y1="0.707" x2="-1.618" y2="-0.707" width="0.2032" layer="21" />
<wire x1="-1.618" y1="-0.707" x2="1.618" y2="-0.707" width="0.2032" layer="21" />
<text x="-2.286" y="1.143" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.286" y="-2.54" size="1.27" layer="27">&gt;VALUE</text>
<smd name="P$1" x="-0.889" y="0" dx="1.016" dy="1.016" layer="1" />
<smd name="P$2" x="0.889" y="0" dx="1.016" dy="1.016" layer="1" />
</package>
<package name="CAP/18MMX5MM">
<wire x1="-9" y1="2.5" x2="-9" y2="-2.5" width="0.254" layer="21" />
<wire x1="-9" y1="-2.5" x2="9" y2="-2.5" width="0.254" layer="21" />
<wire x1="9" y1="-2.5" x2="9" y2="2.5" width="0.254" layer="21" />
<wire x1="9" y1="2.5" x2="-9" y2="2.5" width="0.254" layer="21" />
<pad name="P$1" x="-7.5" y="0" drill="0.889" diameter="1.397" />
<pad name="P$2" x="7.5" y="0" drill="0.889" diameter="1.397" />
<text x="-8.5" y="3.5" size="1.27" layer="25">&gt;NAME</text>
<text x="-8.5" y="-4.5" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="DO-214">
<wire x1="3.142" y1="-1.469" x2="3.142" y2="1.469" width="0.2032" layer="21" />
<wire x1="3.142" y1="1.469" x2="-3.142" y2="1.469" width="0.2032" layer="21" />
<wire x1="-3.142" y1="1.469" x2="-3.142" y2="-1.469" width="0.2032" layer="21" />
<wire x1="-3.142" y1="-1.469" x2="3.142" y2="-1.469" width="0.2032" layer="21" />
<text x="-2.794" y="2.159" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.048" y="-3.429" size="1.27" layer="27">&gt;VALUE</text>
<smd name="P$1" x="-1.905" y="0" dx="2.032" dy="2.032" layer="1" />
<smd name="P$2" x="1.905" y="0" dx="2.032" dy="2.032" layer="1" />
<wire x1="-0.602" y1="1.469" x2="-0.602" y2="0.055" width="0.2032" layer="21" />
<wire x1="-0.602" y1="0.055" x2="-0.602" y2="-0.055" width="0.2032" layer="21" />
<wire x1="-0.602" y1="-0.055" x2="-0.602" y2="-1.469" width="0.2032" layer="21" />
<wire x1="0.602" y1="-1.469" x2="0.602" y2="1.469" width="0.2032" layer="21" />
<wire x1="-0.602" y1="-0.055" x2="0.541" y2="-1.469" width="0.2032" layer="21" />
<wire x1="0.541" y1="1.469" x2="-0.602" y2="0.055" width="0.2032" layer="21" />
</package>
<package name="D0-41">
<wire x1="-2.54" y1="1.27" x2="-2.54" y2="0" width="0.254" layer="21" />
<wire x1="-2.54" y1="0" x2="-2.54" y2="-1.27" width="0.254" layer="21" />
<wire x1="-2.54" y1="-1.27" x2="1.27" y2="-1.27" width="0.254" layer="21" />
<wire x1="1.27" y1="-1.27" x2="2.54" y2="-1.27" width="0.254" layer="21" />
<wire x1="2.54" y1="-1.27" x2="2.54" y2="0" width="0.254" layer="21" />
<wire x1="2.54" y1="0" x2="2.54" y2="1.27" width="0.254" layer="21" />
<wire x1="2.54" y1="1.27" x2="1.27" y2="1.27" width="0.254" layer="21" />
<wire x1="1.27" y1="1.27" x2="-2.54" y2="1.27" width="0.254" layer="21" />
<wire x1="1.27" y1="1.27" x2="1.27" y2="-1.27" width="0.254" layer="21" />
<pad name="A" x="-5.08" y="0" drill="0.889" diameter="1.397" />
<pad name="K" x="5.08" y="0" drill="0.889" diameter="1.397" />
<wire x1="-3.81" y1="0" x2="-2.54" y2="0" width="0.254" layer="21" />
<wire x1="2.54" y1="0" x2="3.81" y2="0" width="0.254" layer="21" />
<text x="-2.54" y="2.54" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.54" y="-3.81" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="PAD/SMT/DUAL">
<smd name="P$1" x="-1.27" y="0" dx="3.81" dy="1.778" layer="1" rot="R90" />
<smd name="P$2" x="1.27" y="0" dx="3.81" dy="1.778" layer="1" rot="R90" />
<wire x1="-2.413" y1="-1.778" x2="-2.413" y2="2.159" width="0.127" layer="21" />
<wire x1="-2.413" y1="2.159" x2="2.413" y2="2.159" width="0.127" layer="21" />
<wire x1="2.413" y1="2.159" x2="2.413" y2="-1.778" width="0.127" layer="21" />
</package>
<package name="8-SOIC">
<smd name="1" x="-2.8702" y="1.905" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="8" x="2.8702" y="1.905" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="2" x="-2.8702" y="0.635" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="3" x="-2.8702" y="-0.635" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="7" x="2.8702" y="0.635" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="6" x="2.8702" y="-0.635" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="4" x="-2.8702" y="-1.905" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="5" x="2.8702" y="-1.905" dx="0.508" dy="1.524" layer="1" rot="R270" />
<wire x1="-1.803" y1="2.362" x2="-1.803" y2="-2.362" width="0.1524" layer="21" />
<wire x1="-1.803" y1="-2.362" x2="1.803" y2="-2.362" width="0.1524" layer="21" />
<wire x1="1.803" y1="-2.362" x2="1.803" y2="2.362" width="0.1524" layer="21" />
<text x="-3.302" y="-4.0005" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<text x="-3.556" y="2.7305" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<circle x="-0.9906" y="1.5494" radius="0.3556" width="0.127" layer="21" />
<wire x1="1.803" y1="2.362" x2="-1.803" y2="2.362" width="0.1524" layer="21" />
</package>
<package name="TO-252">
<text x="-3.475" y="5.503" size="1.27" layer="25">&gt;NAME</text>
<text x="-3.221" y="-7.889" size="1.27" layer="27">&gt;VALUE</text>
<wire x1="3.2884" y1="4.1504" x2="3.2884" y2="-2.6344" width="0.1524" layer="21" />
<wire x1="3.2884" y1="-2.6344" x2="-3.2884" y2="-2.6344" width="0.1524" layer="21" />
<wire x1="-3.2884" y1="-2.6344" x2="-3.2884" y2="4.1504" width="0.1524" layer="21" />
<wire x1="-3.2884" y1="4.1504" x2="3.2884" y2="4.1504" width="0.1524" layer="21" />
<smd name="4" x="0" y="1.662" dx="6.35" dy="6.35" layer="1" />
<smd name="P$1" x="-2.286" y="-4.826" dx="2.54" dy="1.016" layer="1" rot="R90" />
<smd name="P$2" x="2.286" y="-4.826" dx="2.54" dy="1.016" layer="1" rot="R270" />
</package>
<package name="3528-21">
<text x="-2.9972" y="2.1844" size="1.27" layer="25">&gt;NAME</text>
<text x="-2.9718" y="-3.4544" size="1.27" layer="27">&gt;VALUE</text>
<smd name="P$1" x="-1.6002" y="0" dx="1.524" dy="2.54" layer="1" rot="R180" />
<smd name="P$2" x="1.6002" y="0" dx="1.524" dy="2.54" layer="1" rot="R180" />
<wire x1="2.794" y1="1.905" x2="-2.159" y2="1.905" width="0.127" layer="21" />
<wire x1="-2.794" y1="1.27" x2="-2.794" y2="-1.27" width="0.127" layer="21" />
<wire x1="-2.159" y1="-1.905" x2="2.794" y2="-1.905" width="0.127" layer="21" />
<wire x1="2.794" y1="-1.905" x2="2.794" y2="1.905" width="0.127" layer="21" />
<wire x1="-2.159" y1="1.905" x2="-2.794" y2="1.27" width="0.127" layer="21" />
<wire x1="-2.159" y1="-1.905" x2="-2.794" y2="-1.27" width="0.127" layer="21" />
</package>
<package name="CAP/.5X.2">
<text x="-2.286" y="5.969" size="1.27" layer="25" ratio="10">&gt;NAME</text>
<text x="-2.032" y="-6.858" size="1.27" layer="27" ratio="10">&gt;VALUE</text>
<pad name="-" x="2.54" y="0" drill="0.9144" diameter="1.524" />
<pad name="+" x="-2.54" y="0" drill="0.9144" diameter="1.524" />
<wire x1="-5.969" y1="-0.381" x2="-5.969" y2="0.381" width="0.1524" layer="21" />
<wire x1="-5.588" y1="0" x2="-6.35" y2="0" width="0.1524" layer="21" />
<circle x="0" y="0" radius="5.08" width="0.1524" layer="21" />
</package>
<package name="CAP/6.3MMX2.5MM">
<pad name="P$1" x="1.25" y="0" drill="0.8128" diameter="1.3208" />
<pad name="P$2" x="-1.25" y="0" drill="0.8128" diameter="1.3208" />
<text x="3.54" y="3.56" size="1.27" layer="27">&gt;VALUE</text>
<text x="3.54" y="1.52" size="1.27" layer="25">&gt;NAME</text>
<wire x1="3.671" y1="-0.254" x2="3.671" y2="0.254" width="0.127" layer="21" />
<wire x1="3.417" y1="0" x2="3.925" y2="0" width="0.127" layer="21" />
<circle x="0" y="0" radius="3.25" width="0.127" layer="21" />
</package>
<package name="CAP/0.72DX0.3LS">
<circle x="0" y="0" radius="9.1475" width="0.2032" layer="21" />
<pad name="P$1" x="-3.81" y="0" drill="1.0668" diameter="1.6764" />
<pad name="P$2" x="3.81" y="0" drill="1.0668" diameter="1.6764" />
<wire x1="9.652" y1="0" x2="11.176" y2="0" width="0.2032" layer="21" />
<wire x1="10.414" y1="-0.762" x2="10.414" y2="0.762" width="0.2032" layer="21" />
<text x="-8.382" y="9.652" size="1.27" layer="25">&gt;NAME</text>
<text x="-8.89" y="-10.922" size="1.27" layer="27">&gt;VALUE</text>
</package>
<package name="CAP/6.3X5.3/SMD">
<wire x1="-3.3" y1="2.3" x2="-3.3" y2="-3.3" width="0.127" layer="21" />
<wire x1="-3.3" y1="-3.3" x2="-1" y2="-3.3" width="0.127" layer="21" />
<wire x1="1" y1="-3.3" x2="3.3" y2="-3.3" width="0.127" layer="21" />
<wire x1="3.3" y1="-3.3" x2="3.3" y2="2.3" width="0.127" layer="21" />
<wire x1="2.3" y1="3.3" x2="1" y2="3.3" width="0.127" layer="21" />
<wire x1="-1" y1="3.3" x2="-2.3" y2="3.3" width="0.127" layer="21" />
<smd name="P$1" x="0" y="2.4" dx="3.2" dy="1.6" layer="1" rot="R90" />
<smd name="P$2" x="0" y="-2.4" dx="3.2" dy="1.6" layer="1" rot="R90" />
<wire x1="-2.3" y1="3.3" x2="-3.3" y2="2.3" width="0.127" layer="21" />
<wire x1="2.3" y1="3.3" x2="3.3" y2="2.3" width="0.127" layer="21" />
<wire x1="-2.7" y1="-1.6" x2="-1" y2="-1.6" width="0.127" layer="21" />
<wire x1="1" y1="-1.6" x2="2.7" y2="-1.6" width="0.127" layer="21" />
<text x="-3.9" y="-3.4" size="1.27" layer="25" rot="R90">&gt;NAME</text>
<text x="5.1" y="-3.5" size="1.27" layer="27" rot="R90">&gt;VALUE</text>
<wire x1="-0.95" y1="-3" x2="-0.95" y2="3" width="0.127" layer="21" curve="-144.857482" />
<wire x1="0.95" y1="-3" x2="0.95" y2="3" width="0.127" layer="21" curve="144.857482" />
<polygon width="0.127" layer="21">
<vertex x="-1" y="-1.6" />
<vertex x="-1" y="-2.95" />
<vertex x="-2.1" y="-2.35" />
<vertex x="-2.7" y="-1.6" />
</polygon>
<polygon width="0.127" layer="21">
<vertex x="1" y="-1.6" />
<vertex x="1" y="-2.95" />
<vertex x="2.1" y="-2.35" />
<vertex x="2.7" y="-1.6" />
</polygon>
</package>
<package name="JMP/10P/DIP">
<pad name="1" x="-1.27" y="5.08" drill="0.9144" diameter="1.524" shape="square" rot="R270" />
<pad name="2" x="1.27" y="5.08" drill="0.9144" diameter="1.524" rot="R270" />
<wire x1="-2.159" y1="6.35" x2="2.159" y2="6.35" width="0.1524" layer="21" />
<wire x1="2.54" y1="4.191" x2="2.159" y2="3.81" width="0.1524" layer="21" />
<pad name="3" x="-1.27" y="2.54" drill="0.9144" diameter="1.524" rot="R270" />
<pad name="4" x="1.27" y="2.54" drill="0.9144" diameter="1.524" rot="R270" />
<pad name="5" x="-1.27" y="0" drill="0.9144" diameter="1.524" rot="R270" />
<pad name="6" x="1.27" y="0" drill="0.9144" diameter="1.524" rot="R270" />
<wire x1="2.159" y1="3.81" x2="2.54" y2="3.429" width="0.1524" layer="21" />
<wire x1="2.54" y1="3.429" x2="2.54" y2="1.651" width="0.1524" layer="21" />
<wire x1="2.159" y1="1.27" x2="2.54" y2="1.651" width="0.1524" layer="21" />
<wire x1="2.159" y1="1.27" x2="2.54" y2="0.889" width="0.1524" layer="21" />
<wire x1="2.54" y1="0.889" x2="2.54" y2="-0.889" width="0.1524" layer="21" />
<wire x1="2.159" y1="-1.27" x2="2.54" y2="-0.889" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-0.889" x2="-2.159" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-0.889" x2="-2.54" y2="0.889" width="0.1524" layer="21" />
<wire x1="-2.159" y1="1.27" x2="-2.54" y2="0.889" width="0.1524" layer="21" />
<wire x1="-2.159" y1="1.27" x2="-2.54" y2="1.651" width="0.1524" layer="21" />
<wire x1="-2.54" y1="1.651" x2="-2.54" y2="3.429" width="0.1524" layer="21" />
<wire x1="-2.159" y1="3.81" x2="-2.54" y2="3.429" width="0.1524" layer="21" />
<wire x1="-2.159" y1="3.81" x2="-2.54" y2="4.191" width="0.1524" layer="21" />
<text x="3.048" y="6.35" size="1.27" layer="25" font="vector" ratio="10" rot="R270">&gt;NAME</text>
<wire x1="2.159" y1="-6.35" x2="-2.159" y2="-6.35" width="0.1524" layer="21" />
<pad name="7" x="-1.27" y="-2.54" drill="0.9144" diameter="1.524" rot="R270" />
<pad name="8" x="1.27" y="-2.54" drill="0.9144" diameter="1.524" rot="R270" />
<pad name="9" x="-1.27" y="-5.08" drill="0.9144" diameter="1.524" rot="R270" />
<pad name="10" x="1.27" y="-5.08" drill="0.9144" diameter="1.524" rot="R270" />
<wire x1="2.159" y1="-1.27" x2="2.54" y2="-1.651" width="0.1524" layer="21" />
<wire x1="2.54" y1="-1.651" x2="2.54" y2="-3.429" width="0.1524" layer="21" />
<wire x1="2.159" y1="-3.81" x2="2.54" y2="-3.429" width="0.1524" layer="21" />
<wire x1="2.159" y1="-3.81" x2="2.54" y2="-4.191" width="0.1524" layer="21" />
<wire x1="2.54" y1="-4.191" x2="2.54" y2="-5.969" width="0.1524" layer="21" />
<wire x1="2.159" y1="-6.35" x2="2.54" y2="-5.969" width="0.1524" layer="21" />
<wire x1="-2.159" y1="-1.27" x2="-2.54" y2="-1.651" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-3.429" x2="-2.54" y2="-1.651" width="0.1524" layer="21" />
<wire x1="-2.159" y1="-3.81" x2="-2.54" y2="-4.191" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-3.429" x2="-2.159" y2="-3.81" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-5.969" x2="-2.54" y2="-4.191" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-5.969" x2="-2.159" y2="-6.35" width="0.1524" layer="21" />
<wire x1="-2.159" y1="6.35" x2="-2.54" y2="5.969" width="0.1524" layer="21" />
<wire x1="-2.54" y1="5.969" x2="-2.54" y2="4.191" width="0.1524" layer="21" />
<wire x1="2.159" y1="6.35" x2="2.54" y2="5.969" width="0.1524" layer="21" />
<wire x1="2.54" y1="5.969" x2="2.54" y2="4.191" width="0.1524" layer="21" />
<text x="-4.445" y="6.35" size="1.27" layer="27" font="vector" ratio="10" rot="R270">&gt;VALUE</text>
</package>
<package name="JMP/6P/SIP">
<pad name="1" x="-6.35" y="0" drill="0.9144" diameter="1.524" shape="square" rot="R90" />
<pad name="2" x="-3.81" y="0" drill="0.9144" diameter="1.524" rot="R90" />
<wire x1="-7.62" y1="-1.016" x2="-7.62" y2="1.016" width="0.1524" layer="21" />
<text x="-3.556" y="1.651" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<pad name="3" x="-1.27" y="0" drill="0.9144" diameter="1.524" rot="R90" />
<wire x1="-0.254" y1="1.27" x2="-2.286" y2="1.27" width="0.1524" layer="21" />
<wire x1="-2.54" y1="1.016" x2="-2.286" y2="1.27" width="0.1524" layer="21" />
<wire x1="-0.254" y1="-1.27" x2="-2.286" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-1.016" x2="-2.286" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-0.254" y1="-1.27" x2="0" y2="-1.016" width="0.1524" layer="21" />
<wire x1="-0.254" y1="1.27" x2="0" y2="1.016" width="0.1524" layer="21" />
<wire x1="-2.794" y1="1.27" x2="-2.54" y2="1.016" width="0.1524" layer="21" />
<wire x1="-2.794" y1="1.27" x2="-4.826" y2="1.27" width="0.1524" layer="21" />
<wire x1="-5.08" y1="1.016" x2="-4.826" y2="1.27" width="0.1524" layer="21" />
<wire x1="-5.334" y1="1.27" x2="-5.08" y2="1.016" width="0.1524" layer="21" />
<wire x1="-7.62" y1="1.016" x2="-7.366" y2="1.27" width="0.1524" layer="21" />
<wire x1="-5.334" y1="1.27" x2="-7.366" y2="1.27" width="0.1524" layer="21" />
<wire x1="-2.794" y1="-1.27" x2="-2.54" y2="-1.016" width="0.1524" layer="21" />
<wire x1="-5.08" y1="-1.016" x2="-4.826" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-5.334" y1="-1.27" x2="-5.08" y2="-1.016" width="0.1524" layer="21" />
<wire x1="-7.62" y1="-1.016" x2="-7.366" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-2.794" y1="-1.27" x2="-4.826" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-5.334" y1="-1.27" x2="-7.366" y2="-1.27" width="0.1524" layer="21" />
<text x="-3.556" y="-3.048" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<pad name="4" x="1.27" y="0" drill="0.9144" diameter="1.524" rot="R90" />
<pad name="5" x="3.81" y="0" drill="0.9144" diameter="1.524" rot="R90" />
<pad name="6" x="6.35" y="0" drill="0.9144" diameter="1.524" rot="R90" />
<wire x1="7.366" y1="1.27" x2="5.334" y2="1.27" width="0.1524" layer="21" />
<wire x1="5.08" y1="1.016" x2="5.334" y2="1.27" width="0.1524" layer="21" />
<wire x1="7.366" y1="-1.27" x2="5.334" y2="-1.27" width="0.1524" layer="21" />
<wire x1="5.08" y1="-1.016" x2="5.334" y2="-1.27" width="0.1524" layer="21" />
<wire x1="7.366" y1="-1.27" x2="7.62" y2="-1.016" width="0.1524" layer="21" />
<wire x1="7.366" y1="1.27" x2="7.62" y2="1.016" width="0.1524" layer="21" />
<wire x1="7.62" y1="1.016" x2="7.62" y2="-1.016" width="0.1524" layer="21" />
<wire x1="4.826" y1="1.27" x2="5.08" y2="1.016" width="0.1524" layer="21" />
<wire x1="4.826" y1="1.27" x2="2.794" y2="1.27" width="0.1524" layer="21" />
<wire x1="2.54" y1="1.016" x2="2.794" y2="1.27" width="0.1524" layer="21" />
<wire x1="2.286" y1="1.27" x2="2.54" y2="1.016" width="0.1524" layer="21" />
<wire x1="0" y1="1.016" x2="0.254" y2="1.27" width="0.1524" layer="21" />
<wire x1="2.286" y1="1.27" x2="0.254" y2="1.27" width="0.1524" layer="21" />
<wire x1="4.826" y1="-1.27" x2="5.08" y2="-1.016" width="0.1524" layer="21" />
<wire x1="2.54" y1="-1.016" x2="2.794" y2="-1.27" width="0.1524" layer="21" />
<wire x1="2.286" y1="-1.27" x2="2.54" y2="-1.016" width="0.1524" layer="21" />
<wire x1="0" y1="-1.016" x2="0.254" y2="-1.27" width="0.1524" layer="21" />
<wire x1="4.826" y1="-1.27" x2="2.794" y2="-1.27" width="0.1524" layer="21" />
<wire x1="2.286" y1="-1.27" x2="0.254" y2="-1.27" width="0.1524" layer="21" />
</package>
<package name="14-PDIP">
<pad name="1" x="-7.62" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="2" x="-5.08" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="7" x="7.62" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="8" x="7.62" y="3.81" drill="0.8128" shape="long" rot="R90" />
<text x="-8.636" y="-3.048" size="1.27" layer="25" font="vector" ratio="12" rot="R90">&gt;NAME</text>
<pad name="3" x="-2.54" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="4" x="0" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="6" x="5.08" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="5" x="2.54" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<text x="-6.731" y="-0.635" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<pad name="9" x="5.08" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="10" x="2.54" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="11" x="0" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="12" x="-2.54" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="13" x="-5.08" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="14" x="-7.62" y="3.81" drill="0.8128" shape="long" rot="R90" />
<wire x1="8.382" y1="2.921" x2="8.382" y2="-2.921" width="0.1524" layer="21" />
<wire x1="-8.382" y1="2.921" x2="-8.382" y2="1.016" width="0.1524" layer="21" />
<wire x1="-8.382" y1="-2.921" x2="-8.382" y2="-1.016" width="0.1524" layer="21" />
<wire x1="-8.382" y1="1.016" x2="-8.382" y2="-1.016" width="0.1524" layer="21" curve="-180" />
<wire x1="-6.858" y1="2.921" x2="-5.842" y2="2.921" width="0.1524" layer="21" />
<wire x1="-4.318" y1="2.921" x2="-3.302" y2="2.921" width="0.1524" layer="21" />
<wire x1="-1.778" y1="2.921" x2="-0.762" y2="2.921" width="0.1524" layer="21" />
<wire x1="0.762" y1="2.921" x2="1.778" y2="2.921" width="0.1524" layer="21" />
<wire x1="3.302" y1="2.921" x2="4.318" y2="2.921" width="0.1524" layer="21" />
<wire x1="5.842" y1="2.921" x2="6.858" y2="2.921" width="0.1524" layer="21" />
<wire x1="6.858" y1="-2.921" x2="5.842" y2="-2.921" width="0.1524" layer="21" />
<wire x1="4.318" y1="-2.921" x2="3.302" y2="-2.921" width="0.1524" layer="21" />
<wire x1="1.778" y1="-2.921" x2="0.762" y2="-2.921" width="0.1524" layer="21" />
<wire x1="-0.762" y1="-2.921" x2="-1.778" y2="-2.921" width="0.1524" layer="21" />
<wire x1="-3.302" y1="-2.921" x2="-4.318" y2="-2.921" width="0.1524" layer="21" />
<wire x1="-5.842" y1="-2.921" x2="-6.858" y2="-2.921" width="0.1524" layer="21" />
</package>
<package name="8-DIP">
<pad name="1" x="-3.81" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="2" x="-1.27" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<text x="-4.826" y="-3.048" size="1.27" layer="25" font="vector" ratio="12" rot="R90">&gt;NAME</text>
<pad name="3" x="1.27" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="4" x="3.81" y="-3.81" drill="0.8128" shape="long" rot="R90" />
<text x="-2.921" y="-0.635" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<pad name="5" x="3.81" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="6" x="1.27" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="7" x="-1.27" y="3.81" drill="0.8128" shape="long" rot="R90" />
<pad name="8" x="-3.81" y="3.81" drill="0.8128" shape="long" rot="R90" />
<wire x1="4.572" y1="2.921" x2="4.572" y2="-2.921" width="0.1524" layer="21" />
<wire x1="-4.572" y1="2.921" x2="-4.572" y2="1.016" width="0.1524" layer="21" />
<wire x1="-4.572" y1="-2.921" x2="-4.572" y2="-1.016" width="0.1524" layer="21" />
<wire x1="-4.572" y1="1.016" x2="-4.572" y2="-1.016" width="0.1524" layer="21" curve="-180" />
<wire x1="-3.048" y1="2.921" x2="-2.032" y2="2.921" width="0.1524" layer="21" />
<wire x1="-0.508" y1="2.921" x2="0.508" y2="2.921" width="0.1524" layer="21" />
<wire x1="2.032" y1="2.921" x2="3.048" y2="2.921" width="0.1524" layer="21" />
<wire x1="3.048" y1="-2.921" x2="2.032" y2="-2.921" width="0.1524" layer="21" />
<wire x1="0.508" y1="-2.921" x2="-0.508" y2="-2.921" width="0.1524" layer="21" />
<wire x1="-2.032" y1="-2.921" x2="-3.048" y2="-2.921" width="0.1524" layer="21" />
</package>
<package name="TO-220">
<pad name="P$1" x="-2.54" y="0" drill="0.9906" shape="long" rot="R90" />
<pad name="P$2" x="0" y="0" drill="0.9906" shape="long" rot="R90" />
<pad name="P$3" x="2.54" y="0" drill="0.9906" shape="long" rot="R90" />
<text x="-3.302" y="3.048" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-3.302" y="-3.302" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<wire x1="-5.08" y1="-1.778" x2="5.08" y2="-1.778" width="0.127" layer="21" />
<wire x1="-5.08" y1="2.794" x2="-5.08" y2="1.524" width="0.127" layer="21" />
<wire x1="-5.08" y1="1.524" x2="-5.08" y2="-1.778" width="0.127" layer="21" />
<wire x1="-5.08" y1="2.794" x2="5.08" y2="2.794" width="0.127" layer="21" />
<wire x1="5.08" y1="2.794" x2="5.08" y2="1.524" width="0.127" layer="21" />
<wire x1="5.08" y1="1.524" x2="5.08" y2="-1.778" width="0.127" layer="21" />
<wire x1="-5.08" y1="1.524" x2="-3.175" y2="1.524" width="0.127" layer="21" />
<wire x1="-1.905" y1="1.524" x2="-0.635" y2="1.524" width="0.127" layer="21" />
<wire x1="0.635" y1="1.524" x2="1.905" y2="1.524" width="0.127" layer="21" />
<wire x1="3.175" y1="1.524" x2="5.08" y2="1.524" width="0.127" layer="21" />
</package>
<package name="1/8&quot;JACK/MONO/ERTHENVAR">
<pad name="P$1" x="0" y="4.9" drill="2.1844" />
<pad name="P$2" x="0" y="-3.3" drill="2.1844" />
<pad name="P$3" x="4.7" y="0" drill="1.0922" />
<pad name="P$4" x="-4.7" y="0" drill="2.1844" />
<text x="2.794" y="-5.334" size="1.27" layer="25" font="vector" ratio="12" rot="R180">&gt;NAME</text>
<text x="-5.207" y="1.905" size="1.27" layer="27" font="vector" ratio="12" rot="R90">&gt;VALUE</text>
<wire x1="-1.651" y1="-2.413" x2="1.651" y2="-2.413" width="0.1524" layer="21" curve="-291.239311" />
<wire x1="-1" y1="-4.7" x2="-4.7" y2="-4.7" width="0.1524" layer="21" />
<wire x1="-4.7" y1="-4.7" x2="-4.7" y2="-1.7" width="0.1524" layer="21" />
<wire x1="-5" y1="-1.7" x2="-5" y2="-5" width="0.1524" layer="21" />
<wire x1="-5" y1="-5" x2="5" y2="-5" width="0.1524" layer="21" />
<wire x1="5" y1="-5" x2="5" y2="-0.9" width="0.1524" layer="21" />
<wire x1="4.7" y1="-0.9" x2="4.7" y2="-4.7" width="0.1524" layer="21" />
<wire x1="4.7" y1="-4.7" x2="1" y2="-4.7" width="0.1524" layer="21" />
<wire x1="-4.7" y1="1.7" x2="-4.7" y2="5.4" width="0.1524" layer="21" />
<wire x1="-4.7" y1="5.4" x2="-4.7" y2="6" width="0.1524" layer="21" />
<wire x1="-4.7" y1="6" x2="-1.3" y2="6" width="0.1524" layer="21" />
<wire x1="1.3" y1="6" x2="4.7" y2="6" width="0.1524" layer="21" />
<wire x1="4.7" y1="6" x2="4.7" y2="5.4" width="0.1524" layer="21" />
<wire x1="4.7" y1="5.4" x2="4.7" y2="0.9" width="0.1524" layer="21" />
<wire x1="5" y1="0.9" x2="5" y2="5.4" width="0.1524" layer="21" />
<wire x1="5" y1="5.4" x2="4.7" y2="5.4" width="0.1524" layer="21" />
<wire x1="-4.7" y1="5.4" x2="-5" y2="5.4" width="0.1524" layer="21" />
<wire x1="-5" y1="5.4" x2="-5" y2="1.7" width="0.1524" layer="21" />
</package>
<package name="JMP/3P/SIP">
<pad name="1" x="-2.54" y="0" drill="0.9144" diameter="1.524" shape="square" rot="R90" />
<pad name="2" x="0" y="0" drill="0.9144" diameter="1.524" rot="R90" />
<wire x1="-3.81" y1="-1.016" x2="-3.81" y2="1.016" width="0.1524" layer="21" />
<text x="-3.556" y="1.651" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<pad name="3" x="2.54" y="0" drill="0.9144" diameter="1.524" rot="R90" />
<wire x1="3.556" y1="1.27" x2="1.524" y2="1.27" width="0.1524" layer="21" />
<wire x1="1.27" y1="1.016" x2="1.524" y2="1.27" width="0.1524" layer="21" />
<wire x1="3.556" y1="-1.27" x2="1.524" y2="-1.27" width="0.1524" layer="21" />
<wire x1="1.27" y1="-1.016" x2="1.524" y2="-1.27" width="0.1524" layer="21" />
<wire x1="3.556" y1="-1.27" x2="3.81" y2="-1.016" width="0.1524" layer="21" />
<wire x1="3.556" y1="1.27" x2="3.81" y2="1.016" width="0.1524" layer="21" />
<wire x1="3.81" y1="1.016" x2="3.81" y2="-1.016" width="0.1524" layer="21" />
<wire x1="1.016" y1="1.27" x2="1.27" y2="1.016" width="0.1524" layer="21" />
<wire x1="1.016" y1="1.27" x2="-1.016" y2="1.27" width="0.1524" layer="21" />
<wire x1="-1.27" y1="1.016" x2="-1.016" y2="1.27" width="0.1524" layer="21" />
<wire x1="-1.524" y1="1.27" x2="-1.27" y2="1.016" width="0.1524" layer="21" />
<wire x1="-3.81" y1="1.016" x2="-3.556" y2="1.27" width="0.1524" layer="21" />
<wire x1="-1.524" y1="1.27" x2="-3.556" y2="1.27" width="0.1524" layer="21" />
<wire x1="1.016" y1="-1.27" x2="1.27" y2="-1.016" width="0.1524" layer="21" />
<wire x1="-1.27" y1="-1.016" x2="-1.016" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-1.524" y1="-1.27" x2="-1.27" y2="-1.016" width="0.1524" layer="21" />
<wire x1="-3.81" y1="-1.016" x2="-3.556" y2="-1.27" width="0.1524" layer="21" />
<wire x1="1.016" y1="-1.27" x2="-1.016" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-1.524" y1="-1.27" x2="-3.556" y2="-1.27" width="0.1524" layer="21" />
<text x="-3.556" y="-2.8702" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
</package>
<package name="JMP/2P/SIP">
<pad name="1" x="-1.27" y="0" drill="0.9144" diameter="1.524" shape="square" rot="R270" />
<pad name="2" x="1.27" y="0" drill="0.9144" diameter="1.524" rot="R270" />
<text x="-2.54" y="1.651" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<wire x1="0" y1="1.016" x2="0.254" y2="1.27" width="0.1524" layer="21" />
<wire x1="0" y1="1.016" x2="-0.254" y2="1.27" width="0.1524" layer="21" />
<wire x1="0" y1="-1.016" x2="0.254" y2="-1.27" width="0.1524" layer="21" />
<wire x1="0" y1="-1.016" x2="-0.254" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-0.254" y1="-1.27" x2="-2.286" y2="-1.27" width="0.1524" layer="21" />
<wire x1="-2.54" y1="-1.016" x2="-2.286" y2="-1.27" width="0.1524" layer="21" />
<wire x1="2.286" y1="-1.27" x2="2.54" y2="-1.016" width="0.1524" layer="21" />
<wire x1="2.286" y1="-1.27" x2="0.254" y2="-1.27" width="0.1524" layer="21" />
<wire x1="2.54" y1="-1.016" x2="2.54" y2="1.016" width="0.1524" layer="21" />
<wire x1="2.286" y1="1.27" x2="2.54" y2="1.016" width="0.1524" layer="21" />
<wire x1="2.286" y1="1.27" x2="0.254" y2="1.27" width="0.1524" layer="21" />
<wire x1="-0.254" y1="1.27" x2="-2.286" y2="1.27" width="0.1524" layer="21" />
<wire x1="-2.54" y1="1.016" x2="-2.286" y2="1.27" width="0.1524" layer="21" />
<wire x1="-2.54" y1="1.016" x2="-2.54" y2="-1.016" width="0.1524" layer="21" />
<text x="-2.54" y="-2.921" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
</package>
<package name="CAP/5MMX2MM">
<circle x="0" y="0" radius="2.5" width="0.1524" layer="21" />
<pad name="P$1" x="1" y="0" drill="0.8128" diameter="1.3208" />
<pad name="P$2" x="-1" y="0" drill="0.8128" diameter="1.3208" />
<text x="2.54" y="2.794" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<text x="2.54" y="1.27" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<wire x1="2.921" y1="-0.254" x2="2.921" y2="0.254" width="0.1524" layer="21" />
<wire x1="2.667" y1="0" x2="3.175" y2="0" width="0.1524" layer="21" />
</package>
<package name="RES-HOR-0.4">
<wire x1="-1.905" y1="1.27" x2="1.905" y2="1.27" width="0.254" layer="21" />
<wire x1="-1.905" y1="-1.27" x2="1.905" y2="-1.27" width="0.254" layer="21" />
<wire x1="-1.905" y1="1.27" x2="-3.175" y2="0" width="0.254" layer="21" curve="90" />
<wire x1="-3.175" y1="0" x2="-1.905" y2="-1.27" width="0.254" layer="21" curve="90" />
<wire x1="1.905" y1="1.27" x2="3.175" y2="0" width="0.254" layer="21" curve="-90" />
<wire x1="3.175" y1="0" x2="1.905" y2="-1.27" width="0.254" layer="21" curve="-90" />
<pad name="P$1" x="-5.08" y="0" drill="0.889" diameter="1.397" />
<pad name="P$2" x="5.08" y="0" drill="0.889" diameter="1.397" />
<wire x1="-3.175" y1="0" x2="-4.064" y2="0" width="0.254" layer="21" />
<wire x1="3.175" y1="0" x2="4.064" y2="0" width="0.254" layer="21" />
<text x="-3.81" y="1.905" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-3.81" y="-3.175" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
</package>
<package name="CAP/.15X.08">
<wire x1="1.016" y1="1.016" x2="-1.016" y2="1.016" width="0.1524" layer="21" />
<wire x1="-1.016" y1="-1.016" x2="1.016" y2="-1.016" width="0.1524" layer="21" />
<wire x1="1.016" y1="1.016" x2="1.016" y2="-1.016" width="0.1524" layer="21" curve="-180" />
<wire x1="-1.016" y1="-1.016" x2="-1.016" y2="1.016" width="0.1524" layer="21" curve="-180" />
<pad name="P$1" x="1.27" y="0" drill="0.8128" diameter="1.3208" />
<pad name="P$2" x="-1.27" y="0" drill="0.8128" diameter="1.3208" />
<text x="-2.286" y="1.27" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-2.286" y="-2.667" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
</package>
<package name="TOGGLE/2MD">
<wire x1="4.572" y1="-4.064" x2="-4.572" y2="-4.064" width="0.127" layer="21" />
<wire x1="-4.572" y1="-4.064" x2="-4.572" y2="4.064" width="0.127" layer="21" />
<wire x1="-4.572" y1="4.064" x2="0" y2="4.064" width="0.127" layer="21" />
<wire x1="0" y1="4.064" x2="4.572" y2="4.064" width="0.127" layer="21" />
<wire x1="4.572" y1="4.064" x2="4.572" y2="-4.064" width="0.127" layer="21" />
<wire x1="1.27" y1="2.794" x2="0" y2="4.064" width="0.127" layer="21" curve="90" />
<wire x1="0" y1="4.064" x2="-1.27" y2="2.794" width="0.127" layer="21" curve="90" />
<wire x1="0" y1="-1.016" x2="1.016" y2="0" width="0.127" layer="21" curve="90" />
<wire x1="1.016" y1="0" x2="1.27" y2="2.794" width="0.127" layer="21" />
<wire x1="0" y1="-1.016" x2="-1.016" y2="0" width="0.127" layer="21" curve="-90" />
<wire x1="-1.016" y1="0" x2="-1.27" y2="2.794" width="0.127" layer="21" />
<wire x1="-1.143" y1="0.635" x2="1.143" y2="0.635" width="0.127" layer="21" curve="247.338481" />
<pad name="P$1" x="-2.54" y="2.54" drill="0.9906" />
<pad name="P$2" x="-2.54" y="0" drill="0.9906" />
<pad name="P$3" x="-2.54" y="-2.54" drill="0.9906" />
<pad name="P$4" x="2.54" y="-2.54" drill="0.9906" />
<pad name="P$5" x="2.54" y="0" drill="0.9906" />
<pad name="P$6" x="2.54" y="2.54" drill="0.9906" />
<text x="-4.064" y="4.318" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-4.064" y="-5.588" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<circle x="-4.064" y="3.556" radius="0.3592" width="0.127" layer="21" />
<wire x1="-1.2954" y1="2.794" x2="-1.7018" y2="2.5654" width="0.127" layer="21" curve="8.71395" />
<wire x1="-2.5654" y1="1.7018" x2="-2.9972" y2="0.6858" width="0.127" layer="21" curve="20.794667" />
<wire x1="-2.9718" y1="-0.762" x2="-2.54" y2="-1.7018" width="0.127" layer="21" curve="19.352542" />
<wire x1="-1.6764" y1="-2.5654" x2="1.6764" y2="-2.5654" width="0.127" layer="21" curve="66.326449" />
<wire x1="2.5908" y1="-1.651" x2="2.9718" y2="-0.7366" width="0.127" layer="21" curve="18.669997" />
<wire x1="2.9718" y1="0.762" x2="2.5654" y2="1.6764" width="0.127" layer="21" curve="18.754121" />
<wire x1="1.6764" y1="2.5654" x2="1.27" y2="2.794" width="0.127" layer="21" curve="8.67281" />
</package>
<package name="DO-35">
<pad name="C" x="-3.81" y="0" drill="0.8128" diameter="1.3208" />
<pad name="A" x="3.81" y="0" drill="0.8128" diameter="1.3208" />
<text x="-2.159" y="1.27" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-2.159" y="-2.667" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<rectangle x1="-1.905" y1="-1.016" x2="-1.397" y2="1.016" layer="21" />
<wire x1="-0.635" y1="0" x2="0" y2="0" width="0.1524" layer="21" />
<wire x1="1.016" y1="0.635" x2="1.016" y2="-0.635" width="0.1524" layer="21" />
<wire x1="1.016" y1="-0.635" x2="0" y2="0" width="0.1524" layer="21" />
<wire x1="0" y1="0" x2="1.016" y2="0.635" width="0.1524" layer="21" />
<wire x1="0" y1="0.635" x2="0" y2="0" width="0.1524" layer="21" />
<wire x1="0" y1="0" x2="0" y2="-0.635" width="0.1524" layer="21" />
<wire x1="2.032" y1="1.016" x2="2.286" y2="0.762" width="0.1524" layer="21" curve="-90" />
<wire x1="-2.286" y1="0.762" x2="-2.032" y2="1.016" width="0.1524" layer="21" curve="-90" />
<wire x1="-2.286" y1="-0.762" x2="-2.032" y2="-1.016" width="0.1524" layer="21" curve="90" />
<wire x1="2.032" y1="-1.016" x2="2.286" y2="-0.762" width="0.1524" layer="21" curve="90" />
<wire x1="2.286" y1="-0.762" x2="2.286" y2="0.762" width="0.1524" layer="21" />
<wire x1="-2.286" y1="0.762" x2="-2.286" y2="-0.762" width="0.1524" layer="21" />
<wire x1="-2.032" y1="1.016" x2="2.032" y2="1.016" width="0.1524" layer="21" />
<wire x1="-2.032" y1="-1.016" x2="2.032" y2="-1.016" width="0.1524" layer="21" />
<wire x1="1.0668" y1="0" x2="1.6256" y2="0" width="0.1524" layer="21" />
<rectangle x1="-3.048" y1="-0.127" x2="-2.286" y2="0.127" layer="21" />
<rectangle x1="2.286" y1="-0.127" x2="3.048" y2="0.127" layer="21" />
</package>
<package name="14-SOIC">
<smd name="1" x="-2.8575" y="3.81" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="14" x="2.8575" y="3.81" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="2" x="-2.8575" y="2.54" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="3" x="-2.8575" y="1.27" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="13" x="2.8575" y="2.54" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="12" x="2.8575" y="1.27" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="4" x="-2.8575" y="0" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="11" x="2.8575" y="0" dx="0.508" dy="1.524" layer="1" rot="R270" />
<text x="-3.302" y="4.5085" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<smd name="5" x="-2.8575" y="-1.27" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="6" x="-2.8575" y="-2.54" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="10" x="2.8575" y="-1.27" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="9" x="2.8575" y="-2.54" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="7" x="-2.8575" y="-3.81" dx="0.508" dy="1.524" layer="1" rot="R270" />
<smd name="8" x="2.8575" y="-3.81" dx="0.508" dy="1.524" layer="1" rot="R270" />
<wire x1="-1.791" y1="4.267" x2="-1.791" y2="-4.267" width="0.1524" layer="21" />
<wire x1="-1.791" y1="-4.267" x2="1.791" y2="-4.267" width="0.1524" layer="21" />
<wire x1="1.791" y1="-4.267" x2="1.791" y2="4.267" width="0.1524" layer="21" />
<text x="-3.302" y="-5.7785" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<wire x1="1.791" y1="4.267" x2="-1.791" y2="4.267" width="0.1524" layer="21" />
<circle x="-0.7747" y="3.2512" radius="0.5334" width="0.1524" layer="21" />
</package>
<package name="POT/SINGLE/ALPHA/VERT">
<text x="-2.856" y="8.361" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-3.556" y="-7.261" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<pad name="P$2" x="0" y="7" drill="1.0922" diameter="1.7" />
<pad name="P$1" x="2.5" y="7" drill="1.0922" diameter="1.7" />
<pad name="P$3" x="-2.5" y="7" drill="1.0922" diameter="1.7" />
<wire x1="-5" y1="6" x2="5" y2="6" width="0.1524" layer="21" />
<pad name="P$4" x="-4.7" y="0" drill="2.1082" diameter="3.2" />
<pad name="P$5" x="4.7" y="0" drill="2.1082" diameter="3.2" />
<wire x1="-5" y1="-5.5" x2="5" y2="-5.5" width="0.1524" layer="21" />
<circle x="0" y="0" radius="3" width="0.1524" layer="21" />
<wire x1="-5" y1="6" x2="-5" y2="1.7" width="0.1524" layer="21" />
<wire x1="-5" y1="-5.5" x2="-5" y2="-1.7" width="0.1524" layer="21" />
<wire x1="5" y1="-5.5" x2="5" y2="-1.7" width="0.1524" layer="21" />
<wire x1="5" y1="6" x2="5" y2="1.7" width="0.1524" layer="21" />
</package>
<package name="SMALLBEAR-9MM">
<circle x="0" y="0" radius="3.302" width="0.1524" layer="21" />
<wire x1="-4.826" y1="-4.9022" x2="4.826" y2="-4.9022" width="0.1524" layer="21" />
<wire x1="4.826" y1="6.4262" x2="-4.826" y2="6.4262" width="0.1524" layer="21" />
<pad name="P$1" x="-2.5" y="7.5" drill="0.9906" />
<pad name="P$2" x="0" y="7.5" drill="0.9906" />
<pad name="P$3" x="2.5" y="7.5" drill="0.9906" />
<pad name="P$4" x="-5.2832" y="0" drill="1.0922" />
<pad name="P$5" x="5.2832" y="0" drill="1.0922" />
<text x="-3.81" y="8.636" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-3.81" y="-6.604" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<wire x1="-4.826" y1="6.4262" x2="-4.826" y2="0.9144" width="0.1524" layer="21" />
<wire x1="-4.826" y1="-0.9144" x2="-4.826" y2="-4.9022" width="0.1524" layer="21" />
<wire x1="4.826" y1="-0.9144" x2="4.826" y2="-4.9022" width="0.1524" layer="21" />
<wire x1="4.826" y1="6.4262" x2="4.826" y2="0.9144" width="0.1524" layer="21" />
</package>
<package name="0603-SM">
<text x="-1.286" y="0.843" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-1.286" y="-2.04" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<smd name="P$1" x="-0.8255" y="0" dx="0.889" dy="1.016" layer="1" />
<smd name="P$2" x="0.8255" y="0" dx="0.889" dy="1.016" layer="1" />
<wire x1="-0.254" y1="0.508" x2="0.254" y2="0.508" width="0.1524" layer="21" />
<wire x1="-0.254" y1="-0.508" x2="0.254" y2="-0.508" width="0.1524" layer="21" />
</package>
<package name="0805/SMALL">
<smd name="2" x="1.091" y="0" dx="1.27" dy="1.524" layer="1" />
<smd name="1" x="-1.091" y="0" dx="1.27" dy="1.524" layer="1" />
<text x="-1.686" y="0.951" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-1.686" y="-2.221" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<wire x1="-0.331" y1="0.762" x2="0.331" y2="0.762" width="0.1524" layer="21" />
<wire x1="-0.331" y1="-0.762" x2="0.331" y2="-0.762" width="0.1524" layer="21" />
</package>
<package name="SOD-123">
<text x="-1.821" y="1.259" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-1.875" y="-2.429" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<smd name="P$1" x="-1.678" y="0" dx="1" dy="1" layer="1" />
<smd name="P$2" x="1.678" y="0" dx="1" dy="1" layer="1" />
<wire x1="-1.4" y1="0.9" x2="-0.5" y2="0.9" width="0.1524" layer="21" />
<wire x1="-0.5" y1="0.9" x2="1.4" y2="0.9" width="0.1524" layer="21" />
<wire x1="1.4" y1="0.9" x2="1.4" y2="0.7" width="0.1524" layer="21" />
<wire x1="-1.4" y1="0.9" x2="-1.4" y2="0.7" width="0.1524" layer="21" />
<wire x1="-1.4" y1="-0.7" x2="-1.4" y2="-0.9" width="0.1524" layer="21" />
<wire x1="-1.4" y1="-0.9" x2="-0.5" y2="-0.9" width="0.1524" layer="21" />
<wire x1="-0.5" y1="-0.9" x2="1.4" y2="-0.9" width="0.1524" layer="21" />
<wire x1="1.4" y1="-0.9" x2="1.4" y2="-0.7" width="0.1524" layer="21" />
<wire x1="-0.5" y1="0.9" x2="-0.5" y2="-0.9" width="0.1524" layer="21" />
<wire x1="-0.4" y1="0" x2="0.4" y2="0.8" width="0.1524" layer="21" />
<wire x1="0.4" y1="0.8" x2="0.4" y2="-0.8" width="0.1524" layer="21" />
<wire x1="0.4" y1="-0.8" x2="-0.4" y2="0" width="0.1524" layer="21" />
</package>
<package name="SOT-23-3">
<smd name="P$1" x="0" y="1.05" dx="0.8" dy="1" layer="1" />
<smd name="P$2" x="0.95" y="-1.05" dx="0.8" dy="1" layer="1" rot="R180" />
<smd name="P$3" x="-0.95" y="-1.05" dx="0.8" dy="1" layer="1" rot="R180" />
<wire x1="1.5" y1="0.65" x2="1.5" y2="-0.65" width="0.1524" layer="21" />
<wire x1="-1.5" y1="-0.65" x2="-1.5" y2="0.65" width="0.1524" layer="21" />
<text x="-1.596" y="1.716" size="1.27" layer="25" font="vector" ratio="12">&gt;NAME</text>
<text x="-1.596" y="-3.0098" size="1.27" layer="27" font="vector" ratio="12">&gt;VALUE</text>
<wire x1="-1.5" y1="0.65" x2="-0.55" y2="0.65" width="0.1524" layer="21" />
<wire x1="1.5" y1="0.65" x2="0.55" y2="0.65" width="0.1524" layer="21" />
<wire x1="-0.4" y1="-0.65" x2="0.4" y2="-0.65" width="0.1524" layer="21" />
</package>
</packages>
<symbols>
<symbol name="SWITCH/DPDT/ON-ON-ON">
<pin name="P$1" x="-5.08" y="2.54" visible="off" length="short" />
<pin name="P$2" x="-5.08" y="-5.08" visible="off" length="short" />
<pin name="P$3" x="5.08" y="5.08" visible="off" length="short" rot="R180" />
<pin name="P$4" x="5.08" y="0" visible="off" length="short" rot="R180" />
<pin name="P$5" x="5.08" y="-2.54" visible="off" length="short" rot="R180" />
<pin name="P$6" x="5.08" y="-7.62" visible="off" length="short" rot="R180" />
<circle x="-1.27" y="2.54" radius="0.3592" width="0.254" layer="94" />
<circle x="-1.27" y="-5.08" radius="0.3592" width="0.254" layer="94" />
<circle x="1.016" y="5.08" radius="0.3592" width="0.254" layer="94" />
<circle x="2.032" y="2.54" radius="0.3592" width="0.254" layer="94" />
<circle x="1.016" y="0" radius="0.3592" width="0.254" layer="94" />
<circle x="1.016" y="-2.54" radius="0.3592" width="0.254" layer="94" />
<circle x="2.032" y="-5.08" radius="0.3592" width="0.254" layer="94" />
<circle x="1.016" y="-7.62" radius="0.3592" width="0.254" layer="94" />
<wire x1="-1.016" y1="2.794" x2="1.27" y2="4.318" width="0.254" layer="94" />
<wire x1="-1.016" y1="-4.826" x2="1.27" y2="-3.302" width="0.254" layer="94" />
<wire x1="0" y1="2.794" x2="0" y2="1.27" width="0.1524" layer="94" />
<wire x1="0" y1="0.508" x2="0" y2="-1.016" width="0.1524" layer="94" />
<wire x1="0" y1="-1.778" x2="0" y2="-3.302" width="0.1524" layer="94" />
<wire x1="1.524" y1="5.08" x2="2.54" y2="5.08" width="0.254" layer="94" />
<wire x1="1.524" y1="0" x2="2.032" y2="0" width="0.254" layer="94" />
<wire x1="2.032" y1="0" x2="2.54" y2="0" width="0.254" layer="94" />
<wire x1="1.524" y1="-2.54" x2="2.032" y2="-2.54" width="0.254" layer="94" />
<wire x1="2.032" y1="-2.54" x2="2.54" y2="-2.54" width="0.254" layer="94" />
<wire x1="1.524" y1="-7.62" x2="2.54" y2="-7.62" width="0.254" layer="94" />
<wire x1="2.032" y1="-4.572" x2="2.032" y2="-2.54" width="0.254" layer="94" />
<wire x1="2.032" y1="2.032" x2="2.032" y2="0" width="0.254" layer="94" />
<wire x1="-2.54" y1="2.54" x2="-1.778" y2="2.54" width="0.254" layer="94" />
<wire x1="-2.54" y1="-5.08" x2="-1.778" y2="-5.08" width="0.254" layer="94" />
<text x="-2.54" y="-10.16" size="1.778" layer="95">&gt;NAME</text>
<text x="-2.54" y="-12.7" size="1.778" layer="96">&gt;VALUE</text>
<circle x="1.778" y="6.096" radius="0.508" width="0.254" layer="95" />
</symbol>
<symbol name="MECHANICAL">
<pin name="MT" x="0" y="2.54" visible="off" length="short" direction="pas" rot="R270" />
<wire x1="-2.54" y1="0" x2="2.54" y2="0" width="0.254" layer="94" />
<text x="-1.27" y="-2.54" size="1.27" layer="94">MT</text>
</symbol>
<symbol name="1/8&quot;JACK/MONO/SWITCHED">
<wire x1="-7.62" y1="2.54" x2="-5.08" y2="2.54" width="0.1524" layer="94" />
<wire x1="-5.08" y1="2.54" x2="-5.08" y2="4.445" width="0.1524" layer="94" />
<wire x1="-5.08" y1="4.445" x2="-5.461" y2="3.302" width="0.1524" layer="94" />
<wire x1="-5.461" y1="3.302" x2="-4.699" y2="3.302" width="0.1524" layer="94" />
<wire x1="-4.699" y1="3.302" x2="-5.08" y2="4.445" width="0.1524" layer="94" />
<wire x1="-3.81" y1="5.08" x2="-1.27" y2="2.54" width="0.254" layer="94" />
<wire x1="-1.27" y1="2.54" x2="-0.635" y2="3.175" width="0.254" layer="94" />
<pin name="5" x="-10.16" y="5.08" visible="off" length="short" direction="pas" />
<pin name="4" x="-10.16" y="2.54" visible="off" length="short" direction="pas" />
<pin name="1" x="0" y="-5.08" visible="off" length="short" direction="pas" rot="R90" />
<circle x="-7.62" y="5.08" radius="0.127" width="0.4064" layer="94" />
<text x="-5.08" y="6.35" size="1.778" layer="95">&gt;NAME</text>
<wire x1="1.27" y1="-2.54" x2="1.27" y2="5.08" width="0.254" layer="94" />
<wire x1="1.27" y1="-2.54" x2="2.54" y2="-2.54" width="0.254" layer="94" />
<wire x1="2.54" y1="-2.54" x2="3.81" y2="-2.54" width="0.254" layer="94" />
<wire x1="1.27" y1="5.08" x2="3.81" y2="5.08" width="0.254" layer="94" />
<wire x1="-7.62" y1="5.08" x2="-3.81" y2="5.08" width="0.254" layer="94" />
<text x="-12.7" y="-2.54" size="1.778" layer="96">&gt;VALUE</text>
<wire x1="3.81" y1="-2.54" x2="3.81" y2="5.08" width="0.254" layer="94" />
<pin name="P$1" x="2.54" y="-5.08" visible="off" length="short" rot="R90" />
<wire x1="2.54" y1="-2.54" x2="0" y2="-2.54" width="0.254" layer="94" />
</symbol>
<symbol name="OP-AMP">
<pin name="-IN" x="-7.62" y="-2.54" visible="pad" length="short" direction="in" swaplevel="1" />
<pin name="+IN" x="-7.62" y="2.54" visible="pad" length="short" direction="in" swaplevel="1" />
<pin name="OUT" x="7.62" y="0" visible="pad" length="short" direction="out" rot="R180" />
<text x="0" y="3.175" size="1.778" layer="95">&gt;NAME</text>
<text x="0" y="-5.08" size="1.778" layer="96">&gt;VALUE</text>
<wire x1="-3.81" y1="3.175" x2="-3.81" y2="1.905" width="0.1524" layer="94" />
<wire x1="-4.445" y1="2.54" x2="-3.175" y2="2.54" width="0.1524" layer="94" />
<wire x1="-4.445" y1="-2.54" x2="-3.175" y2="-2.54" width="0.1524" layer="94" />
<wire x1="5.08" y1="0" x2="-5.08" y2="5.08" width="0.4064" layer="94" />
<wire x1="-5.08" y1="5.08" x2="-5.08" y2="-5.08" width="0.4064" layer="94" />
<wire x1="-5.08" y1="-5.08" x2="5.08" y2="0" width="0.4064" layer="94" />
</symbol>
<symbol name="OP-AMP-VCC">
<pin name="-IN" x="-7.62" y="-2.54" visible="pad" length="short" direction="in" swaplevel="1" />
<pin name="+IN" x="-7.62" y="2.54" visible="pad" length="short" direction="in" swaplevel="1" />
<pin name="OUT" x="7.62" y="0" visible="pad" length="short" direction="out" rot="R180" />
<text x="0" y="3.175" size="1.778" layer="95">&gt;NAME</text>
<text x="0" y="-5.08" size="1.778" layer="96">&gt;VALUE</text>
<wire x1="-3.81" y1="3.175" x2="-3.81" y2="1.905" width="0.1524" layer="94" />
<wire x1="-4.445" y1="2.54" x2="-3.175" y2="2.54" width="0.1524" layer="94" />
<wire x1="-4.445" y1="-2.54" x2="-3.175" y2="-2.54" width="0.1524" layer="94" />
<wire x1="-2.54" y1="5.08" x2="-2.54" y2="3.8862" width="0.1524" layer="94" />
<wire x1="-2.54" y1="-3.9116" x2="-2.54" y2="-5.08" width="0.1524" layer="94" />
<wire x1="5.08" y1="0" x2="-5.08" y2="5.08" width="0.4064" layer="94" />
<wire x1="-5.08" y1="5.08" x2="-5.08" y2="-5.08" width="0.4064" layer="94" />
<wire x1="-5.08" y1="-5.08" x2="5.08" y2="0" width="0.4064" layer="94" />
<pin name="V+" x="-2.54" y="-7.62" visible="pad" length="short" direction="pwr" rot="R90" />
<pin name="V-" x="-2.54" y="7.62" visible="pad" length="short" direction="pwr" rot="R270" />
<text x="-1.27" y="-5.715" size="0.8128" layer="93" rot="R90">V+</text>
<text x="-1.27" y="4.445" size="0.8128" layer="93" rot="R90">V-</text>
</symbol>
<symbol name="JMP/3P/SIP">
<pin name="1" x="-2.54" y="2.54" visible="pad" length="short" direction="pas" />
<pin name="2" x="-2.54" y="0" visible="pad" length="short" direction="pas" />
<pin name="3" x="-2.54" y="-2.54" visible="pad" length="short" direction="pas" />
<wire x1="0" y1="-2.54" x2="1.27" y2="-2.54" width="0.1524" layer="94" />
<text x="0" y="3.81" size="1.778" layer="95">&gt;NAME</text>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.1524" layer="94" />
<wire x1="0" y1="2.54" x2="1.27" y2="2.54" width="0.1524" layer="94" />
<wire x1="2.54" y1="-2.54" x2="1.27" y2="-2.54" width="0.4064" layer="94" />
<wire x1="2.54" y1="0" x2="1.27" y2="0" width="0.4064" layer="94" />
<wire x1="2.54" y1="2.54" x2="1.27" y2="2.54" width="0.4064" layer="94" />
<wire x1="0" y1="3.175" x2="0" y2="-3.175" width="0.4064" layer="94" />
<wire x1="0" y1="-3.175" x2="5.715" y2="-3.175" width="0.4064" layer="94" />
<wire x1="5.715" y1="-3.175" x2="5.715" y2="3.175" width="0.4064" layer="94" />
<wire x1="5.715" y1="3.175" x2="0" y2="3.175" width="0.4064" layer="94" />
<text x="0" y="-5.715" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="HOLE-PAD">
<pin name="MOUNT" x="2.54" y="0" visible="off" length="short" direction="pas" rot="R180" />
<text x="2.794" y="0.5842" size="1.778" layer="95">&gt;NAME</text>
<text x="2.794" y="-2.4638" size="1.778" layer="96">&gt;VALUE</text>
<wire x1="0.254" y1="2.032" x2="2.032" y2="0.254" width="1.016" layer="94" curve="-75.749967" cap="flat" />
<wire x1="-2.032" y1="0.254" x2="-0.254" y2="2.032" width="1.016" layer="94" curve="-75.749967" cap="flat" />
<wire x1="-2.032" y1="-0.254" x2="-0.254" y2="-2.032" width="1.016" layer="94" curve="75.749967" cap="flat" />
<wire x1="0.254" y1="-2.032" x2="2.032" y2="-0.254" width="1.016" layer="94" curve="75.749967" cap="flat" />
<circle x="0" y="0" radius="1.524" width="0.0508" layer="94" />
</symbol>
<symbol name="JMP/10P/DIP">
<pin name="1" x="-7.62" y="5.08" visible="pad" length="short" direction="pas" />
<pin name="2" x="7.62" y="5.08" visible="pad" length="short" direction="pas" rot="R180" />
<text x="-5.08" y="7.62" size="1.778" layer="95">&gt;NAME</text>
<wire x1="2.54" y1="5.08" x2="3.81" y2="5.08" width="0.4064" layer="94" />
<wire x1="3.81" y1="5.08" x2="5.08" y2="5.08" width="0.1524" layer="94" />
<wire x1="-2.54" y1="5.08" x2="-3.81" y2="5.08" width="0.4064" layer="94" />
<wire x1="-3.81" y1="5.08" x2="-5.08" y2="5.08" width="0.1524" layer="94" />
<pin name="3" x="-7.62" y="2.54" visible="pad" length="short" direction="pas" />
<pin name="4" x="7.62" y="2.54" visible="pad" length="short" direction="pas" rot="R180" />
<wire x1="2.54" y1="2.54" x2="3.81" y2="2.54" width="0.4064" layer="94" />
<wire x1="3.81" y1="2.54" x2="5.08" y2="2.54" width="0.1524" layer="94" />
<wire x1="-2.54" y1="2.54" x2="-3.81" y2="2.54" width="0.4064" layer="94" />
<wire x1="-3.81" y1="2.54" x2="-5.08" y2="2.54" width="0.1524" layer="94" />
<pin name="5" x="-7.62" y="0" visible="pad" length="short" direction="pas" />
<pin name="6" x="7.62" y="0" visible="pad" length="short" direction="pas" rot="R180" />
<wire x1="2.54" y1="0" x2="3.81" y2="0" width="0.4064" layer="94" />
<wire x1="3.81" y1="0" x2="5.08" y2="0" width="0.1524" layer="94" />
<wire x1="-2.54" y1="0" x2="-3.81" y2="0" width="0.4064" layer="94" />
<wire x1="-3.81" y1="0" x2="-5.08" y2="0" width="0.1524" layer="94" />
<pin name="7" x="-7.62" y="-2.54" visible="pad" length="short" direction="pas" />
<pin name="8" x="7.62" y="-2.54" visible="pad" length="short" direction="pas" rot="R180" />
<wire x1="2.54" y1="-2.54" x2="3.81" y2="-2.54" width="0.4064" layer="94" />
<wire x1="3.81" y1="-2.54" x2="5.08" y2="-2.54" width="0.1524" layer="94" />
<wire x1="-2.54" y1="-2.54" x2="-3.81" y2="-2.54" width="0.4064" layer="94" />
<wire x1="-3.81" y1="-2.54" x2="-5.08" y2="-2.54" width="0.1524" layer="94" />
<pin name="9" x="-7.62" y="-5.08" visible="pad" length="short" direction="pas" />
<pin name="10" x="7.62" y="-5.08" visible="pad" length="short" direction="pas" rot="R180" />
<wire x1="2.54" y1="-5.08" x2="3.81" y2="-5.08" width="0.4064" layer="94" />
<wire x1="3.81" y1="-5.08" x2="5.08" y2="-5.08" width="0.1524" layer="94" />
<wire x1="-2.54" y1="-5.08" x2="-3.81" y2="-5.08" width="0.4064" layer="94" />
<wire x1="-3.81" y1="-5.08" x2="-5.08" y2="-5.08" width="0.1524" layer="94" />
<text x="-5.08" y="-9.525" size="1.778" layer="96">&gt;VALUE</text>
<wire x1="5.08" y1="-6.985" x2="5.08" y2="6.985" width="0.4064" layer="94" />
<wire x1="5.08" y1="6.985" x2="-5.08" y2="6.985" width="0.4064" layer="94" />
<wire x1="-5.08" y1="6.985" x2="-5.08" y2="-6.985" width="0.4064" layer="94" />
<wire x1="-5.08" y1="-6.985" x2="5.08" y2="-6.985" width="0.4064" layer="94" />
</symbol>
<symbol name="JMP/6P/SIP">
<pin name="1" x="-5.08" y="7.62" visible="pad" length="short" direction="pas" />
<pin name="2" x="-5.08" y="5.08" visible="pad" length="short" direction="pas" />
<pin name="3" x="-5.08" y="2.54" visible="pad" length="short" direction="pas" />
<wire x1="-2.54" y1="2.54" x2="-1.27" y2="2.54" width="0.1524" layer="94" />
<text x="-2.54" y="8.89" size="1.778" layer="95">&gt;NAME</text>
<wire x1="-2.54" y1="5.08" x2="-1.27" y2="5.08" width="0.1524" layer="94" />
<wire x1="-2.54" y1="7.62" x2="-1.27" y2="7.62" width="0.1524" layer="94" />
<wire x1="0" y1="2.54" x2="-1.27" y2="2.54" width="0.4064" layer="94" />
<wire x1="0" y1="5.08" x2="-1.27" y2="5.08" width="0.4064" layer="94" />
<wire x1="0" y1="7.62" x2="-1.27" y2="7.62" width="0.4064" layer="94" />
<wire x1="-2.54" y1="8.255" x2="-2.54" y2="2.54" width="0.4064" layer="94" />
<wire x1="-2.54" y1="2.54" x2="-2.54" y2="2.032" width="0.4064" layer="94" />
<wire x1="-2.54" y1="2.032" x2="-2.54" y2="1.905" width="0.4064" layer="94" />
<wire x1="3.175" y1="1.905" x2="3.175" y2="8.255" width="0.4064" layer="94" />
<wire x1="3.175" y1="8.255" x2="-2.54" y2="8.255" width="0.4064" layer="94" />
<pin name="4" x="-5.08" y="0" visible="pad" length="short" direction="pas" />
<pin name="5" x="-5.08" y="-2.54" visible="pad" length="short" direction="pas" />
<pin name="6" x="-5.08" y="-5.08" visible="pad" length="short" direction="pas" />
<wire x1="-2.54" y1="-5.08" x2="-1.27" y2="-5.08" width="0.1524" layer="94" />
<wire x1="-2.54" y1="-2.54" x2="-1.27" y2="-2.54" width="0.1524" layer="94" />
<wire x1="-2.54" y1="0" x2="-1.27" y2="0" width="0.1524" layer="94" />
<wire x1="0" y1="-5.08" x2="-1.27" y2="-5.08" width="0.4064" layer="94" />
<wire x1="0" y1="-2.54" x2="-1.27" y2="-2.54" width="0.4064" layer="94" />
<wire x1="0" y1="0" x2="-1.27" y2="0" width="0.4064" layer="94" />
<wire x1="-2.54" y1="2.032" x2="-2.54" y2="0" width="0.4064" layer="94" />
<wire x1="-2.54" y1="0" x2="-2.54" y2="-5.715" width="0.4064" layer="94" />
<wire x1="-2.54" y1="-5.715" x2="3.175" y2="-5.715" width="0.4064" layer="94" />
<wire x1="3.175" y1="-5.715" x2="3.175" y2="1.778" width="0.4064" layer="94" />
<text x="-2.54" y="-8.255" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="555">
<pin name="GND" x="-12.7" y="5.08" length="short" />
<pin name="TRIG" x="-12.7" y="2.54" length="short" />
<pin name="OUT" x="-12.7" y="0" length="short" />
<pin name="RESET" x="-12.7" y="-2.54" length="short" />
<pin name="CV" x="12.7" y="-2.54" length="short" rot="R180" />
<pin name="THRESH" x="12.7" y="0" length="short" rot="R180" />
<pin name="DISCHG" x="12.7" y="2.54" length="short" rot="R180" />
<pin name="VCC" x="12.7" y="5.08" length="short" rot="R180" />
<wire x1="-10.16" y1="7.62" x2="10.16" y2="7.62" width="0.254" layer="94" />
<wire x1="10.16" y1="7.62" x2="10.16" y2="-5.08" width="0.254" layer="94" />
<wire x1="10.16" y1="-5.08" x2="-10.16" y2="-5.08" width="0.254" layer="94" />
<wire x1="-10.16" y1="-5.08" x2="-10.16" y2="7.62" width="0.254" layer="94" />
<text x="0" y="-7.62" size="1.778" layer="95">&gt;NAME</text>
<text x="0" y="-10.16" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="POT">
<pin name="1" x="0" y="-7.62" visible="off" length="short" direction="pas" rot="R90" />
<pin name="3" x="0" y="7.62" visible="off" length="short" direction="pas" rot="R270" />
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180" />
<wire x1="0" y1="-5.08" x2="0" y2="-4.572" width="0.1524" layer="94" />
<wire x1="0" y1="-4.572" x2="-1.016" y2="-3.81" width="0.254" layer="94" />
<wire x1="-1.016" y1="-3.81" x2="1.27" y2="-2.54" width="0.254" layer="94" />
<wire x1="1.27" y1="-2.54" x2="-1.016" y2="-1.27" width="0.254" layer="94" />
<wire x1="-1.016" y1="-1.27" x2="1.27" y2="0" width="0.254" layer="94" />
<wire x1="1.27" y1="0" x2="-1.016" y2="1.27" width="0.254" layer="94" />
<wire x1="-1.016" y1="1.27" x2="1.27" y2="2.54" width="0.254" layer="94" />
<wire x1="1.27" y1="2.54" x2="-1.016" y2="3.81" width="0.254" layer="94" />
<wire x1="-1.016" y1="3.81" x2="0" y2="4.572" width="0.254" layer="94" />
<wire x1="0" y1="4.572" x2="0" y2="5.08" width="0.1524" layer="94" />
<text x="-1.27" y="-2.54" size="1.778" layer="95" rot="R90">&gt;PART</text>
<text x="-3.81" y="-2.54" size="1.778" layer="96" rot="R90">&gt;VALUE</text>
<wire x1="2.032" y1="-2.159" x2="2.667" y2="-3.429" width="0.1524" layer="94" />
<wire x1="2.667" y1="-3.429" x2="1.397" y2="-3.429" width="0.1524" layer="94" />
<wire x1="1.397" y1="-3.429" x2="2.032" y2="-2.159" width="0.1524" layer="94" />
<text x="0.762" y="-6.858" size="1.27" layer="94">CW</text>
<polygon width="0.254" layer="94">
<vertex x="1.27" y="0" />
<vertex x="2.54" y="0.762" />
<vertex x="2.54" y="-0.762" />
</polygon>
<wire x1="2.032" y1="-3.556" x2="2.032" y2="-4.572" width="0.2032" layer="94" />
</symbol>
<symbol name="RESISTOR">
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1" rot="R180" />
<text x="-3.81" y="1.4986" size="1.778" layer="95">&gt;NAME</text>
<text x="-3.81" y="-3.302" size="1.778" layer="96">&gt;VALUE</text>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1" />
<wire x1="-2.54" y1="0" x2="-2.159" y2="1.016" width="0.2032" layer="94" />
<wire x1="-2.159" y1="1.016" x2="-1.524" y2="-1.016" width="0.2032" layer="94" />
<wire x1="-1.524" y1="-1.016" x2="-0.889" y2="1.016" width="0.2032" layer="94" />
<wire x1="-0.889" y1="1.016" x2="-0.254" y2="-1.016" width="0.2032" layer="94" />
<wire x1="-0.254" y1="-1.016" x2="0.381" y2="1.016" width="0.2032" layer="94" />
<wire x1="0.381" y1="1.016" x2="1.016" y2="-1.016" width="0.2032" layer="94" />
<wire x1="1.016" y1="-1.016" x2="1.651" y2="1.016" width="0.2032" layer="94" />
<wire x1="1.651" y1="1.016" x2="2.286" y2="-1.016" width="0.2032" layer="94" />
<wire x1="2.286" y1="-1.016" x2="2.54" y2="0" width="0.2032" layer="94" />
</symbol>
<symbol name="CAPACITOR">
<pin name="1" x="0" y="2.54" visible="off" length="short" direction="pas" swaplevel="1" rot="R270" />
<pin name="2" x="0" y="-5.08" visible="off" length="short" direction="pas" swaplevel="1" rot="R90" />
<text x="1.524" y="0.381" size="1.778" layer="95">&gt;NAME</text>
<text x="1.524" y="-4.699" size="1.778" layer="96">&gt;VALUE</text>
<rectangle x1="-2.032" y1="-2.032" x2="2.032" y2="-1.524" layer="94" />
<rectangle x1="-2.032" y1="-1.016" x2="2.032" y2="-0.508" layer="94" />
<wire x1="0" y1="0" x2="0" y2="-0.508" width="0.1524" layer="94" />
<wire x1="0" y1="-2.54" x2="0" y2="-2.032" width="0.1524" layer="94" />
</symbol>
<symbol name="DIODE">
<pin name="A" x="-2.54" y="0" visible="off" length="short" direction="pas" />
<pin name="C" x="2.54" y="0" visible="off" length="short" direction="pas" rot="R180" />
<text x="-2.3114" y="1.8796" size="1.778" layer="95">&gt;NAME</text>
<text x="-2.3114" y="-3.7338" size="1.778" layer="96">&gt;VALUE</text>
<wire x1="1.397" y1="1.143" x2="1.397" y2="-1.143" width="0.254" layer="94" />
<polygon width="0.254" layer="94">
<vertex x="1.27" y="0" />
<vertex x="-0.762" y="1.016" />
<vertex x="-0.762" y="-1.016" />
</polygon>
</symbol>
<symbol name="JMP/2P/SIP">
<pin name="1" x="-2.54" y="0" visible="pad" length="short" direction="pas" />
<pin name="2" x="-2.54" y="-2.54" visible="pad" length="short" direction="pas" />
<text x="0" y="1.27" size="1.778" layer="95">&gt;NAME</text>
<wire x1="0" y1="-2.54" x2="1.27" y2="-2.54" width="0.1524" layer="94" />
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.1524" layer="94" />
<wire x1="2.54" y1="-2.54" x2="1.27" y2="-2.54" width="0.4064" layer="94" />
<wire x1="2.54" y1="0" x2="1.27" y2="0" width="0.4064" layer="94" />
<wire x1="0" y1="0.635" x2="0" y2="-3.175" width="0.4064" layer="94" />
<wire x1="0" y1="-3.175" x2="5.715" y2="-3.175" width="0.4064" layer="94" />
<wire x1="5.715" y1="-3.175" x2="5.715" y2="0.635" width="0.4064" layer="94" />
<wire x1="5.715" y1="0.635" x2="0" y2="0.635" width="0.4064" layer="94" />
<text x="0" y="-5.715" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="7414">
<pin name="IN" x="-7.62" y="0" visible="pad" length="short" direction="in" />
<pin name="OUT" x="7.62" y="0" visible="pad" length="short" direction="out" rot="R180" />
<text x="0" y="3.175" size="1.778" layer="95">&gt;NAME</text>
<text x="0" y="-5.08" size="1.778" layer="96">&gt;VALUE</text>
<wire x1="-5.08" y1="5.08" x2="-5.08" y2="-5.08" width="0.4064" layer="94" />
<wire x1="-5.08" y1="5.08" x2="3.429" y2="0" width="0.4064" layer="94" />
<wire x1="3.429" y1="0" x2="-5.08" y2="-5.08" width="0.4064" layer="94" />
<circle x="4.318" y="0" radius="0.762" width="0.254" layer="94" />
<wire x1="-2.54" y1="1.27" x2="-1.016" y2="1.27" width="0.254" layer="94" />
<wire x1="-1.016" y1="1.27" x2="-0.254" y2="1.27" width="0.254" layer="94" />
<wire x1="-4.318" y1="-1.27" x2="-3.556" y2="-1.27" width="0.254" layer="94" />
<wire x1="-3.556" y1="-1.27" x2="-2.032" y2="-1.27" width="0.254" layer="94" />
<wire x1="-2.54" y1="1.27" x2="-3.556" y2="-1.27" width="0.254" layer="94" />
<wire x1="-2.032" y1="-1.27" x2="-1.016" y2="1.27" width="0.254" layer="94" />
</symbol>
<symbol name="PWR-GND">
<pin name="GND" x="0" y="-5.08" visible="pad" length="short" direction="pwr" rot="R90" />
<pin name="VCC" x="0" y="5.08" visible="pad" length="short" direction="pwr" rot="R270" />
<text x="-1.651" y="-0.889" size="1.778" layer="95">&gt;PART</text>
<text x="1.905" y="-7.62" size="1.27" layer="95" rot="R90">GND</text>
<text x="1.905" y="5.08" size="1.27" layer="95" rot="R90">VCC</text>
</symbol>
<symbol name="78XX">
<pin name="IN" x="-7.62" y="0" visible="off" length="short" direction="in" />
<pin name="GND" x="0" y="-7.62" visible="off" length="short" direction="in" rot="R90" />
<pin name="OUT" x="7.62" y="0" visible="off" length="short" direction="pas" rot="R180" />
<wire x1="-5.08" y1="-5.08" x2="5.08" y2="-5.08" width="0.4064" layer="94" />
<wire x1="5.08" y1="-5.08" x2="5.08" y2="2.54" width="0.4064" layer="94" />
<wire x1="5.08" y1="2.54" x2="-5.08" y2="2.54" width="0.4064" layer="94" />
<wire x1="-5.08" y1="2.54" x2="-5.08" y2="-5.08" width="0.4064" layer="94" />
<text x="2.54" y="-7.62" size="1.778" layer="95">&gt;NAME</text>
<text x="2.54" y="-10.16" size="1.778" layer="96">&gt;VALUE</text>
<text x="-2.032" y="-4.318" size="1.524" layer="95">GND</text>
<text x="-4.445" y="-0.635" size="1.524" layer="95">IN</text>
<text x="0.635" y="-0.635" size="1.524" layer="95">OUT</text>
</symbol>
<symbol name="CAPACITOR-POL">
<wire x1="-2.54" y1="0" x2="2.54" y2="0" width="0.254" layer="94" />
<wire x1="0" y1="-1.016" x2="0" y2="-2.54" width="0.1524" layer="94" />
<wire x1="0" y1="-1" x2="2.4892" y2="-1.8542" width="0.254" layer="94" curve="-37.878202" cap="flat" />
<wire x1="-2.4669" y1="-1.8504" x2="0" y2="-1.0161" width="0.254" layer="94" curve="-37.376341" cap="flat" />
<pin name="+" x="0" y="2.54" visible="off" length="short" direction="pas" swaplevel="1" rot="R270" />
<pin name="-" x="0" y="-5.08" visible="off" length="short" direction="pas" swaplevel="1" rot="R90" />
<text x="1.016" y="0.635" size="1.778" layer="95">&gt;NAME</text>
<text x="1.016" y="-4.191" size="1.778" layer="96">&gt;VALUE</text>
<rectangle x1="-2.253" y1="0.668" x2="-1.364" y2="0.795" layer="94" />
<rectangle x1="-1.872" y1="0.287" x2="-1.745" y2="1.176" layer="94" />
</symbol>
<symbol name="7400">
<wire x1="-5.08" y1="-3.81" x2="-5.08" y2="3.81" width="0.4064" layer="94" />
<wire x1="-5.08" y1="3.81" x2="-0.508" y2="3.81" width="0.4064" layer="94" />
<wire x1="-5.08" y1="-3.81" x2="-0.508" y2="-3.81" width="0.4064" layer="94" />
<wire x1="-0.508" y1="3.81" x2="-0.508" y2="-3.81" width="0.4064" layer="94" curve="-180" />
<pin name="A" x="-7.62" y="2.54" visible="pad" length="short" swaplevel="1" />
<pin name="B" x="-7.62" y="-2.54" visible="pad" length="short" swaplevel="1" />
<circle x="4.318" y="0" radius="0.762" width="0.254" layer="94" />
<pin name="Y" x="7.62" y="0" visible="pad" length="short" rot="R180" />
<text x="-4.064" y="4.318" size="1.778" layer="95">&gt;NAME</text>
<text x="-4.064" y="-6.35" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="HOLE-PAD" prefix="J" uservalue="yes">
<gates>
<gate name="G$1" symbol="HOLE-PAD" x="0" y="0" />
</gates>
<devices>
<device name="" package="HOLE-PAD-#4">
<connects>
<connect gate="G$1" pin="MOUNT" pad="B2,8" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="4/40" package="H0LE/PAD/4-40">
<connects>
<connect gate="G$1" pin="MOUNT" pad="P$1" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="JMP/10P/DIP">
<gates>
<gate name="G$1" symbol="JMP/10P/DIP" x="0" y="0" />
</gates>
<devices>
<device name="" package="JMP/10P/DIP/SHROUD">
<connects>
<connect gate="G$1" pin="1" pad="1" />
<connect gate="G$1" pin="2" pad="2" />
<connect gate="G$1" pin="3" pad="3" />
<connect gate="G$1" pin="4" pad="4" />
<connect gate="G$1" pin="5" pad="5" />
<connect gate="G$1" pin="6" pad="6" />
<connect gate="G$1" pin="7" pad="7" />
<connect gate="G$1" pin="8" pad="8" />
<connect gate="G$1" pin="9" pad="9" />
<connect gate="G$1" pin="10" pad="10" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="HEADER" package="JMP/10P/DIP">
<connects>
<connect gate="G$1" pin="1" pad="1" />
<connect gate="G$1" pin="2" pad="2" />
<connect gate="G$1" pin="3" pad="3" />
<connect gate="G$1" pin="4" pad="4" />
<connect gate="G$1" pin="5" pad="5" />
<connect gate="G$1" pin="6" pad="6" />
<connect gate="G$1" pin="7" pad="7" />
<connect gate="G$1" pin="8" pad="8" />
<connect gate="G$1" pin="9" pad="9" />
<connect gate="G$1" pin="10" pad="10" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="JMP/6P/SIP" prefix="J" uservalue="yes">
<gates>
<gate name="G$1" symbol="JMP/6P/SIP" x="0" y="-2.54" />
</gates>
<devices>
<device name="" package="JMP/6P/SIP">
<connects>
<connect gate="G$1" pin="1" pad="1" />
<connect gate="G$1" pin="2" pad="2" />
<connect gate="G$1" pin="3" pad="3" />
<connect gate="G$1" pin="4" pad="4" />
<connect gate="G$1" pin="5" pad="5" />
<connect gate="G$1" pin="6" pad="6" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="COMPARATOR/QUAD" prefix="U" uservalue="yes">
<gates>
<gate name="A" symbol="OP-AMP-VCC" x="0" y="27.94" addlevel="must" swaplevel="1" />
<gate name="B" symbol="OP-AMP" x="0" y="10.16" addlevel="must" swaplevel="1" />
<gate name="C" symbol="OP-AMP" x="0" y="-7.62" addlevel="must" swaplevel="1" />
<gate name="D" symbol="OP-AMP" x="0" y="-25.4" addlevel="must" swaplevel="1" />
</gates>
<devices>
<device name="LM339/DIP" package="14-PDIP">
<connects>
<connect gate="B" pin="OUT" pad="1" />
<connect gate="A" pin="OUT" pad="2" />
<connect gate="B" pin="+IN" pad="7" />
<connect gate="C" pin="-IN" pad="8" />
<connect gate="A" pin="V+" pad="3" />
<connect gate="A" pin="-IN" pad="4" />
<connect gate="B" pin="-IN" pad="6" />
<connect gate="A" pin="+IN" pad="5" />
<connect gate="C" pin="+IN" pad="9" />
<connect gate="D" pin="-IN" pad="10" />
<connect gate="D" pin="+IN" pad="11" />
<connect gate="A" pin="V-" pad="12" />
<connect gate="D" pin="OUT" pad="13" />
<connect gate="C" pin="OUT" pad="14" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="OPAMP/DUAL" prefix="U" uservalue="yes">
<gates>
<gate name="A" symbol="OP-AMP" x="0" y="7.62" addlevel="must" swaplevel="1" />
<gate name="B" symbol="OP-AMP" x="0" y="-7.62" addlevel="must" swaplevel="1" />
<gate name="G$3" symbol="PWR-GND" x="-20.32" y="0" addlevel="must" />
</gates>
<devices>
<device name="DIP" package="8-DIP">
<connects>
<connect gate="A" pin="OUT" pad="1" />
<connect gate="A" pin="-IN" pad="2" />
<connect gate="A" pin="+IN" pad="3" />
<connect gate="G$3" pin="GND" pad="4" />
<connect gate="B" pin="+IN" pad="5" />
<connect gate="B" pin="-IN" pad="6" />
<connect gate="B" pin="OUT" pad="7" />
<connect gate="G$3" pin="VCC" pad="8" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="SOIC" package="8-SOIC">
<connects>
<connect gate="A" pin="OUT" pad="1" />
<connect gate="G$3" pin="VCC" pad="8" />
<connect gate="A" pin="-IN" pad="2" />
<connect gate="A" pin="+IN" pad="3" />
<connect gate="B" pin="OUT" pad="7" />
<connect gate="B" pin="-IN" pad="6" />
<connect gate="G$3" pin="GND" pad="4" />
<connect gate="B" pin="+IN" pad="5" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="555" prefix="U" uservalue="yes">
<gates>
<gate name="G$1" symbol="555" x="0" y="-2.54" />
</gates>
<devices>
<device name="8-DIP" package="8-DIP">
<connects>
<connect gate="G$1" pin="GND" pad="1" />
<connect gate="G$1" pin="TRIG" pad="2" />
<connect gate="G$1" pin="OUT" pad="3" />
<connect gate="G$1" pin="RESET" pad="4" />
<connect gate="G$1" pin="CV" pad="5" />
<connect gate="G$1" pin="THRESH" pad="6" />
<connect gate="G$1" pin="DISCHG" pad="7" />
<connect gate="G$1" pin="VCC" pad="8" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="78XX" prefix="U" uservalue="yes">
<gates>
<gate name="G$1" symbol="78XX" x="0" y="0" />
</gates>
<devices>
<device name="TO-252" package="TO-252">
<connects>
<connect gate="G$1" pin="GND" pad="4" />
<connect gate="G$1" pin="IN" pad="P$1" />
<connect gate="G$1" pin="OUT" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="TO-220" package="TO-220">
<connects>
<connect gate="G$1" pin="IN" pad="P$1" />
<connect gate="G$1" pin="GND" pad="P$2" />
<connect gate="G$1" pin="OUT" pad="P$3" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="1/8&quot;JACK/MONO/SWITCHED" prefix="J" uservalue="yes">
<gates>
<gate name="G$1" symbol="1/8&quot;JACK/MONO/SWITCHED" x="2.54" y="0" />
</gates>
<devices>
<device name="" package="1/8&quot;JACK/MONO/ERTHENVAR">
<connects>
<connect gate="G$1" pin="5" pad="P$1" />
<connect gate="G$1" pin="4" pad="P$2" />
<connect gate="G$1" pin="1" pad="P$3" />
<connect gate="G$1" pin="P$1" pad="P$4" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="JMP/3P/SIP" prefix="J" uservalue="yes">
<gates>
<gate name="G$1" symbol="JMP/3P/SIP" x="-2.54" y="0" />
</gates>
<devices>
<device name="" package="JMP/3P/SIP">
<connects>
<connect gate="G$1" pin="1" pad="1" />
<connect gate="G$1" pin="2" pad="2" />
<connect gate="G$1" pin="3" pad="3" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="JMP/2P/SIP" prefix="J" uservalue="yes">
<gates>
<gate name="G$1" symbol="JMP/2P/SIP" x="0" y="0" />
</gates>
<devices>
<device name="" package="JMP/2P/SIP">
<connects>
<connect gate="G$1" pin="1" pad="1" />
<connect gate="G$1" pin="2" pad="2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="SMT" package="PAD/SMT/DUAL">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CAPACITOR-POL" prefix="C" uservalue="yes">
<gates>
<gate name="G$1" symbol="CAPACITOR-POL" x="0" y="0" />
</gates>
<devices>
<device name="0805" package="0805A">
<connects>
<connect gate="G$1" pin="+" pad="+" />
<connect gate="G$1" pin="-" pad="-" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="3528-21" package="3528-21">
<connects>
<connect gate="G$1" pin="+" pad="P$1" />
<connect gate="G$1" pin="-" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name=".5X.2" package="CAP/.5X.2">
<connects>
<connect gate="G$1" pin="-" pad="-" />
<connect gate="G$1" pin="+" pad="+" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="5MMX2MM" package="CAP/5MMX2MM">
<connects>
<connect gate="G$1" pin="+" pad="P$1" />
<connect gate="G$1" pin="-" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="6.3MMX2.5MM" package="CAP/6.3MMX2.5MM">
<connects>
<connect gate="G$1" pin="+" pad="P$1" />
<connect gate="G$1" pin="-" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="0.72DX0.3LS" package="CAP/0.72DX0.3LS">
<connects>
<connect gate="G$1" pin="-" pad="P$1" />
<connect gate="G$1" pin="+" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="6.3X5.3/SMD" package="CAP/6.3X5.3/SMD">
<connects>
<connect gate="G$1" pin="+" pad="P$1" />
<connect gate="G$1" pin="-" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SWITCH/DPDT/ON-ON-ON" prefix="S" uservalue="yes">
<gates>
<gate name="G$1" symbol="SWITCH/DPDT/ON-ON-ON" x="0" y="0" />
</gates>
<devices>
<device name="2MD6" package="TOGGLE/2MD">
<connects>
<connect gate="G$1" pin="P$4" pad="P$1" />
<connect gate="G$1" pin="P$1" pad="P$2" />
<connect gate="G$1" pin="P$3" pad="P$3" />
<connect gate="G$1" pin="P$5" pad="P$4" />
<connect gate="G$1" pin="P$2" pad="P$5" />
<connect gate="G$1" pin="P$6" pad="P$6" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="7400" prefix="U" uservalue="yes">
<gates>
<gate name="A" symbol="7400" x="-15.24" y="7.62" addlevel="must" swaplevel="1" />
<gate name="B" symbol="7400" x="-15.24" y="-7.62" addlevel="must" swaplevel="1" />
<gate name="C" symbol="7400" x="5.08" y="7.62" addlevel="must" swaplevel="1" />
<gate name="D" symbol="7400" x="5.08" y="-7.62" addlevel="must" swaplevel="1" />
<gate name="G$5" symbol="PWR-GND" x="-25.4" y="0" addlevel="must" />
</gates>
<devices>
<device name="14-DIP" package="14-PDIP">
<connects>
<connect gate="A" pin="A" pad="1" />
<connect gate="A" pin="B" pad="2" />
<connect gate="G$5" pin="GND" pad="7" />
<connect gate="C" pin="Y" pad="8" />
<connect gate="A" pin="Y" pad="3" />
<connect gate="B" pin="A" pad="4" />
<connect gate="B" pin="Y" pad="6" />
<connect gate="B" pin="B" pad="5" />
<connect gate="C" pin="B" pad="9" />
<connect gate="C" pin="A" pad="10" />
<connect gate="D" pin="Y" pad="11" />
<connect gate="D" pin="A" pad="12" />
<connect gate="D" pin="B" pad="13" />
<connect gate="G$5" pin="VCC" pad="14" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="7414" prefix="U" uservalue="yes">
<gates>
<gate name="A" symbol="7414" x="-10.16" y="12.7" addlevel="must" swaplevel="1" />
<gate name="B" symbol="7414" x="10.16" y="12.7" addlevel="must" swaplevel="1" />
<gate name="C" symbol="7414" x="-10.16" y="0" addlevel="must" swaplevel="1" />
<gate name="D" symbol="7414" x="10.16" y="0" addlevel="must" swaplevel="1" />
<gate name="E" symbol="7414" x="-10.16" y="-12.7" addlevel="must" swaplevel="1" />
<gate name="F" symbol="7414" x="10.16" y="-12.7" addlevel="must" swaplevel="1" />
<gate name="G$7" symbol="PWR-GND" x="-30.48" y="0" addlevel="must" />
</gates>
<devices>
<device name="SOIC" package="14-SOIC">
<connects>
<connect gate="A" pin="IN" pad="1" />
<connect gate="G$7" pin="VCC" pad="14" />
<connect gate="A" pin="OUT" pad="2" />
<connect gate="B" pin="IN" pad="3" />
<connect gate="F" pin="IN" pad="13" />
<connect gate="F" pin="OUT" pad="12" />
<connect gate="B" pin="OUT" pad="4" />
<connect gate="E" pin="IN" pad="11" />
<connect gate="C" pin="IN" pad="5" />
<connect gate="C" pin="OUT" pad="6" />
<connect gate="E" pin="OUT" pad="10" />
<connect gate="D" pin="IN" pad="9" />
<connect gate="G$7" pin="GND" pad="7" />
<connect gate="D" pin="OUT" pad="8" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="14-DIP" package="14-PDIP">
<connects>
<connect gate="A" pin="IN" pad="1" />
<connect gate="A" pin="OUT" pad="2" />
<connect gate="G$7" pin="GND" pad="7" />
<connect gate="D" pin="OUT" pad="8" />
<connect gate="B" pin="IN" pad="3" />
<connect gate="B" pin="OUT" pad="4" />
<connect gate="C" pin="OUT" pad="6" />
<connect gate="C" pin="IN" pad="5" />
<connect gate="D" pin="IN" pad="9" />
<connect gate="E" pin="OUT" pad="10" />
<connect gate="E" pin="IN" pad="11" />
<connect gate="F" pin="OUT" pad="12" />
<connect gate="F" pin="IN" pad="13" />
<connect gate="G$7" pin="VCC" pad="14" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="POT" prefix="VR" uservalue="yes">
<gates>
<gate name="G$1" symbol="POT" x="0" y="0" addlevel="must" />
<gate name="G$2" symbol="MECHANICAL" x="-5.08" y="-7.62" addlevel="must" swaplevel="1" />
<gate name="G$3" symbol="MECHANICAL" x="5.08" y="-7.62" addlevel="must" swaplevel="1" />
</gates>
<devices>
<device name="PANASONIC" package="POT/SINGLE/PANASONIC">
<connects>
<connect gate="G$1" pin="2" pad="P$1" />
<connect gate="G$1" pin="1" pad="P$2" />
<connect gate="G$1" pin="3" pad="P$3" />
<connect gate="G$2" pin="MT" pad="P$4" />
<connect gate="G$3" pin="MT" pad="P$5" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="ALPHA" package="POT/SINGLE/ALPHA">
<connects>
<connect gate="G$1" pin="2" pad="P$2" />
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="3" pad="P$3" />
<connect gate="G$2" pin="MT" pad="P$4" />
<connect gate="G$3" pin="MT" pad="P$5" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="ALPHA/VERT" package="POT/SINGLE/ALPHA/VERT">
<connects>
<connect gate="G$1" pin="2" pad="P$2" />
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="3" pad="P$3" />
<connect gate="G$2" pin="MT" pad="P$4" />
<connect gate="G$3" pin="MT" pad="P$5" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="" package="POT/SINGLE/PANASONIC/VERT">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
<connect gate="G$1" pin="3" pad="P$3" />
<connect gate="G$2" pin="MT" pad="P$4" />
<connect gate="G$3" pin="MT" pad="P$5" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="SMALLBEAR-9MM" package="SMALLBEAR-9MM">
<connects>
<connect gate="G$1" pin="3" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
<connect gate="G$1" pin="1" pad="P$3" />
<connect gate="G$2" pin="MT" pad="P$4" />
<connect gate="G$3" pin="MT" pad="P$5" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="RESISTOR" prefix="R" uservalue="yes">
<gates>
<gate name="G$1" symbol="RESISTOR" x="0" y="0" />
</gates>
<devices>
<device name="0805" package="0805A">
<connects>
<connect gate="G$1" pin="1" pad="+" />
<connect gate="G$1" pin="2" pad="-" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name=".1" package="RES-VERT-.1">
<connects>
<connect gate="G$1" pin="1" pad="1" />
<connect gate="G$1" pin="2" pad="2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name=".2" package="RES-VERT-.2">
<connects>
<connect gate="G$1" pin="1" pad="1" />
<connect gate="G$1" pin="2" pad="2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="0603" package="0603">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="0603-SM" package="0603-SM">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="RES-HOR-0.4" package="RES-HOR-0.4">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CAPACITOR" prefix="C" uservalue="yes">
<gates>
<gate name="G$1" symbol="CAPACITOR" x="0" y="0" />
</gates>
<devices>
<device name="0805" package="0805A">
<connects>
<connect gate="G$1" pin="1" pad="+" />
<connect gate="G$1" pin="2" pad="-" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="" package="CAP/.15X.08">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="0603" package="0603">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="0603=SM" package="0603-SM">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="0805-SM" package="0805/SMALL">
<connects>
<connect gate="G$1" pin="2" pad="2" />
<connect gate="G$1" pin="1" pad="1" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="18MMX5MM" package="CAP/18MMX5MM">
<connects>
<connect gate="G$1" pin="1" pad="P$1" />
<connect gate="G$1" pin="2" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="DIODE" prefix="D" uservalue="yes">
<gates>
<gate name="G$1" symbol="DIODE" x="0" y="0" />
</gates>
<devices>
<device name="0805" package="0805A">
<connects>
<connect gate="G$1" pin="A" pad="+" />
<connect gate="G$1" pin="C" pad="-" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="DO-214" package="DO-214">
<connects>
<connect gate="G$1" pin="C" pad="P$1" />
<connect gate="G$1" pin="A" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="SOD-123" package="SOD-123">
<connects>
<connect gate="G$1" pin="C" pad="P$1" />
<connect gate="G$1" pin="A" pad="P$2" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="D0-35" package="DO-35">
<connects>
<connect gate="G$1" pin="C" pad="C" />
<connect gate="G$1" pin="A" pad="A" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="DO-41" package="D0-41">
<connects>
<connect gate="G$1" pin="A" pad="A" />
<connect gate="G$1" pin="C" pad="K" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
<device name="SOT23-3" package="SOT-23-3">
<connects>
<connect gate="G$1" pin="C" pad="P$1" />
<connect gate="G$1" pin="A" pad="P$3" />
</connects>
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="supply2">
<packages />
<symbols>
<symbol name="PE">
<pin name="PE" x="0" y="2.54" visible="off" length="short" direction="sup" rot="R270" />
<wire x1="-1.27" y1="-0.762" x2="1.27" y2="-0.762" width="0.254" layer="94" />
<wire x1="-0.635" y1="-1.524" x2="0.635" y2="-1.524" width="0.254" layer="94" />
<wire x1="-1.905" y1="0" x2="1.905" y2="0" width="0.254" layer="94" />
<text x="-4.445" y="-4.699" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="+05V">
<pin name="+5V" x="0" y="-2.54" visible="off" length="short" direction="sup" rot="R90" />
<circle x="0" y="1.27" radius="1.27" width="0.254" layer="94" />
<wire x1="-0.635" y1="1.27" x2="0.635" y2="1.27" width="0.1524" layer="94" />
<wire x1="0" y1="0.635" x2="0" y2="1.905" width="0.1524" layer="94" />
<text x="-1.905" y="3.175" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="V+">
<pin name="V+" x="0" y="-2.54" visible="off" length="short" direction="sup" rot="R90" />
<wire x1="1.27" y1="-1.905" x2="0" y2="0" width="0.254" layer="94" />
<wire x1="0" y1="0" x2="-1.27" y2="-1.905" width="0.254" layer="94" />
<text x="-1.27" y="1.27" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
<symbol name="V-">
<pin name="V-" x="0" y="2.54" visible="off" length="short" direction="sup" rot="R270" />
<wire x1="-1.27" y1="1.905" x2="0" y2="0" width="0.254" layer="94" />
<wire x1="0" y1="0" x2="1.27" y2="1.905" width="0.254" layer="94" />
<text x="-1.27" y="-2.54" size="1.778" layer="96">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="PE" prefix="V">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;</description>
<gates>
<gate name="PE" symbol="PE" x="0" y="0" />
</gates>
<devices>
<device name="">
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="+5V" prefix="V">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;</description>
<gates>
<gate name="+5V" symbol="+05V" x="0" y="0" />
</gates>
<devices>
<device name="">
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="V+" prefix="P+">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;</description>
<gates>
<gate name="1" symbol="V+" x="0" y="0" />
</gates>
<devices>
<device name="">
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="V-" prefix="V">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;</description>
<gates>
<gate name="1" symbol="V-" x="0" y="0" />
</gates>
<devices>
<device name="">
<technologies>
<technology name="" />
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes />
<variantdefs />
<classes>
<class number="0" name="default" width="0" drill="0" />
</classes>
<parts>
<part name="S1" library="audioint" deviceset="SWITCH/DPDT/ON-ON-ON" device="2MD6" value="" />
<part name="S2" library="audioint" deviceset="SWITCH/DPDT/ON-ON-ON" device="2MD6" value="" />
<part name="VR1" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="1MA" />
<part name="VR2" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="50kA" />
<part name="VR3" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="50kB" />
<part name="VR4" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="50kB" />
<part name="VR5" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="50kA" />
<part name="VR6" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="50kA" />
<part name="VR7" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="50kB" />
<part name="VR8" library="audioint" deviceset="POT" device="SMALLBEAR-9MM" value="50kB" />
<part name="ENVMOD_CV" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="ACCENT_CV" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="CUTOFF_CV" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="VCF_OUT" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="VCF_IN" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="CV_IN" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="VCA_OUT" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="DECAY_CV" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="U2" library="audioint" deviceset="COMPARATOR/QUAD" device="LM339/DIP" value="LM339" />
<part name="ENVMOD" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="RES1" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="CUTOFF" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="ACCENT" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="DECAY" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="TUNE" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="VOL" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="RES2" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="GATE_IN" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="ACCENT_IN" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="SLIDE_IN" library="audioint" deviceset="1/8&quot;JACK/MONO/SWITCHED" device="" value="" />
<part name="J20" library="audioint" deviceset="HOLE-PAD" device="4/40" value="" />
<part name="J22" library="audioint" deviceset="HOLE-PAD" device="4/40" value="" />
<part name="J23" library="audioint" deviceset="HOLE-PAD" device="4/40" value="" />
<part name="J0" library="audioint" deviceset="JMP/10P/DIP" device="HEADER" value="EURO-HEADER" />
<part name="J2" library="audioint" deviceset="JMP/6P/SIP" device="" value="" />
<part name="U3" library="audioint" deviceset="555" device="8-DIP" value="LM555" />
<part name="GND" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND1" library="supply2" deviceset="PE" device="" value="GND" />
<part name="V1" library="supply2" deviceset="+5V" device="" />
<part name="12V" library="supply2" deviceset="V+" device="" value="12V" />
<part name="GND2" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R1" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R2" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R3" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R4" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R5" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="C1" library="audioint" deviceset="CAPACITOR" device="" value=".1uF" />
<part name="C2" library="audioint" deviceset="CAPACITOR" device="" value="4.7nF" />
<part name="GND3" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R6" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="100" />
<part name="V2" library="supply2" deviceset="+5V" device="" />
<part name="GND4" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND5" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND6" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND7" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R7" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="2.2k" />
<part name="R8" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="2.2k" />
<part name="R9" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="2.2k" />
<part name="R10" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="2.2k" />
<part name="V3" library="supply2" deviceset="+5V" device="" />
<part name="V4" library="supply2" deviceset="+5V" device="" />
<part name="V5" library="supply2" deviceset="+5V" device="" />
<part name="V6" library="supply2" deviceset="+5V" device="" />
<part name="12V1" library="supply2" deviceset="V+" device="" value="12V" />
<part name="C3" library="audioint" deviceset="CAPACITOR" device="" value=".1uF" />
<part name="GND9" library="supply2" deviceset="PE" device="" value="GND" />
<part name="C4" library="audioint" deviceset="CAPACITOR" device="" value=".1uF" />
<part name="R11" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R12" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R13" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R14" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R15" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R16" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R17" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R18" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="D1" library="audioint" deviceset="DIODE" device="D0-35" value="1N4148" />
<part name="D2" library="audioint" deviceset="DIODE" device="D0-35" value="1N4148" />
<part name="D3" library="audioint" deviceset="DIODE" device="D0-35" value="1N4148" />
<part name="D4" library="audioint" deviceset="DIODE" device="D0-35" value="1N4148" />
<part name="GND10" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND11" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND12" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND13" library="supply2" deviceset="PE" device="" value="GND" />
<part name="J6" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="J3" library="audioint" deviceset="JMP/3P/SIP" device="" value="" />
<part name="GND14" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R19" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="100k" />
<part name="R20" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="100k" />
<part name="R21" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="150k" />
<part name="GND15" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R22" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="220k" />
<part name="R23" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="220k" />
<part name="GND16" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND17" library="supply2" deviceset="PE" device="" value="GND" />
<part name="12V2" library="supply2" deviceset="V+" device="" value="12V" />
<part name="-12V" library="supply2" deviceset="V-" device="" value="-12V" />
<part name="C8" library="audioint" deviceset="CAPACITOR" device="" value=".1uF" />
<part name="C9" library="audioint" deviceset="CAPACITOR" device="" value=".1uF" />
<part name="GND18" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND19" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R24" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="1k" />
<part name="GND20" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R25" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="100k" />
<part name="GND21" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R26" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="12k" />
<part name="GND22" library="supply2" deviceset="PE" device="" value="GND" />
<part name="R27" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="1k" />
<part name="R28" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="100K" />
<part name="R29" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="2.2k" />
<part name="GND23" library="supply2" deviceset="PE" device="" value="GND" />
<part name="J7" library="audioint" deviceset="JMP/2P/SIP" device="" value="" />
<part name="GND24" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND25" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND26" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND27" library="supply2" deviceset="PE" device="" value="GND" />
<part name="U4" library="audioint" deviceset="7414" device="14-DIP" value="74HC14" />
<part name="GND28" library="supply2" deviceset="PE" device="" value="GND" />
<part name="V7" library="supply2" deviceset="+5V" device="" />
<part name="R31" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R32" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="R33" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="10k" />
<part name="U1" library="audioint" deviceset="OPAMP/DUAL" device="DIP" value="TL072" />
<part name="U5" library="audioint" deviceset="7400" device="14-DIP" value="74HC00" />
<part name="V8" library="supply2" deviceset="+5V" device="" />
<part name="GND29" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND31" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND30" library="supply2" deviceset="PE" device="" value="GND" />
<part name="U6" library="audioint" deviceset="78XX" device="TO-220" value="7805" />
<part name="C10" library="audioint" deviceset="CAPACITOR-POL" device="5MMX2MM" value="100uF/25V" />
<part name="C11" library="audioint" deviceset="CAPACITOR-POL" device="5MMX2MM" value="100uF/10V" />
<part name="C12" library="audioint" deviceset="CAPACITOR-POL" device="5MMX2MM" value="100uF/25V" />
<part name="GND32" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND33" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND34" library="supply2" deviceset="PE" device="" value="GND" />
<part name="V9" library="supply2" deviceset="+5V" device="" />
<part name="12V3" library="supply2" deviceset="V+" device="" value="12V" />
<part name="-12V1" library="supply2" deviceset="V-" device="" value="-12V" />
<part name="GND35" library="supply2" deviceset="PE" device="" value="GND" />
<part name="-12V2" library="supply2" deviceset="V-" device="" value="-12V" />
<part name="12V4" library="supply2" deviceset="V+" device="" value="12V" />
<part name="GND36" library="supply2" deviceset="PE" device="" value="GND" />
<part name="GND37" library="supply2" deviceset="PE" device="" value="GND" />
<part name="V10" library="supply2" deviceset="+5V" device="" />
<part name="R30" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="220k" />
<part name="R34" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="470k" />
<part name="R35" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="36k" />
<part name="R36" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="36k" />
<part name="R37" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="36k" />
<part name="R38" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="36k" />
<part name="R39" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="51k" />
<part name="R40" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="51k" />
<part name="R41" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="51k" />
<part name="R42" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="51k" />
<part name="V11" library="supply2" deviceset="+5V" device="" />
<part name="V12" library="supply2" deviceset="+5V" device="" />
<part name="V13" library="supply2" deviceset="+5V" device="" />
<part name="V14" library="supply2" deviceset="+5V" device="" />
<part name="C5" library="audioint" deviceset="CAPACITOR-POL" device="5MMX2MM" value="1uF/50V" />
<part name="C6" library="audioint" deviceset="CAPACITOR-POL" device="5MMX2MM" value="1uF/50V" />
<part name="C7" library="audioint" deviceset="CAPACITOR-POL" device="5MMX2MM" value="1uF/50V" />
<part name="C13" library="audioint" deviceset="CAPACITOR-POL" device="5MMX2MM" value="100uF/25V" />
<part name="C14" library="audioint" deviceset="CAPACITOR" device="" value=".1uF" />
<part name="C15" library="audioint" deviceset="CAPACITOR" device="" value=".1uF" />
<part name="J8" library="audioint" deviceset="JMP/2P/SIP" device="" value="" />
<part name="V15" library="supply2" deviceset="+5V" device="" />
<part name="GND38" library="supply2" deviceset="PE" device="" value="GND" />
<part name="J1" library="audioint" deviceset="JMP/6P/SIP" device="" value="" />
<part name="12V5" library="supply2" deviceset="V+" device="" value="12V" />
<part name="V16" library="supply2" deviceset="+5V" device="" />
<part name="R43" library="audioint" deviceset="RESISTOR" device="RES-HOR-0.4" value="100k" />
<part name="C16" library="audioint" deviceset="CAPACITOR" device="" value="100pF" />
<part name="C17" library="audioint" deviceset="CAPACITOR" device="" value="100pF" />
</parts>
<sheets>
<sheet>
<plain>
<text x="152.4" y="-17.78" size="6.4516" layer="95">x0x-heart pacemaker</text>
<text x="152.4" y="-27.94" size="6.4516" layer="95">guest openmusiclabs 2.24.14</text>
</plain>
<instances>
<instance part="S1" gate="G$1" x="205.74" y="177.8" />
<instance part="S2" gate="G$1" x="226.06" y="170.18" rot="MR180" />
<instance part="VR1" gate="G$1" x="160.02" y="205.74" rot="MR0" />
<instance part="VR1" gate="G$2" x="25.4" y="187.96" />
<instance part="VR1" gate="G$3" x="33.02" y="187.96" />
<instance part="VR2" gate="G$1" x="220.98" y="205.74" rot="MR0" />
<instance part="VR2" gate="G$2" x="40.64" y="187.96" />
<instance part="VR2" gate="G$3" x="48.26" y="187.96" />
<instance part="VR3" gate="G$1" x="254" y="205.74" rot="MR0" />
<instance part="VR3" gate="G$2" x="55.88" y="187.96" />
<instance part="VR3" gate="G$3" x="63.5" y="187.96" />
<instance part="VR4" gate="G$1" x="129.54" y="205.74" rot="MR0" />
<instance part="VR4" gate="G$2" x="71.12" y="187.96" />
<instance part="VR4" gate="G$3" x="78.74" y="187.96" />
<instance part="VR5" gate="G$1" x="99.06" y="205.74" rot="MR0" />
<instance part="VR5" gate="G$2" x="86.36" y="187.96" />
<instance part="VR5" gate="G$3" x="93.98" y="187.96" />
<instance part="VR6" gate="G$1" x="38.1" y="205.74" rot="MR0" />
<instance part="VR6" gate="G$2" x="101.6" y="187.96" />
<instance part="VR6" gate="G$3" x="109.22" y="187.96" />
<instance part="VR7" gate="G$1" x="190.5" y="205.74" rot="MR0" />
<instance part="VR7" gate="G$2" x="116.84" y="187.96" />
<instance part="VR7" gate="G$3" x="124.46" y="187.96" />
<instance part="VR8" gate="G$1" x="68.58" y="205.74" rot="R180" />
<instance part="VR8" gate="G$2" x="132.08" y="187.96" />
<instance part="VR8" gate="G$3" x="139.7" y="187.96" />
<instance part="ENVMOD_CV" gate="G$1" x="22.86" y="73.66" rot="MR0" />
<instance part="ACCENT_CV" gate="G$1" x="22.86" y="48.26" rot="MR0" />
<instance part="CUTOFF_CV" gate="G$1" x="22.86" y="22.86" rot="MR0" />
<instance part="VCF_OUT" gate="G$1" x="299.72" y="137.16" />
<instance part="VCF_IN" gate="G$1" x="160.02" y="157.48" rot="MR0" />
<instance part="CV_IN" gate="G$1" x="96.52" y="2.54" rot="MR0" />
<instance part="VCA_OUT" gate="G$1" x="299.72" y="93.98" />
<instance part="DECAY_CV" gate="G$1" x="22.86" y="-2.54" rot="MR0" />
<instance part="U2" gate="A" x="106.68" y="144.78" />
<instance part="U2" gate="B" x="106.68" y="106.68" />
<instance part="U2" gate="C" x="106.68" y="91.44" />
<instance part="U2" gate="D" x="106.68" y="121.92" />
<instance part="ENVMOD" gate="G$1" x="25.4" y="205.74" rot="MR0" />
<instance part="RES1" gate="G$1" x="238.76" y="205.74" rot="MR0" />
<instance part="CUTOFF" gate="G$1" x="86.36" y="205.74" rot="MR0" />
<instance part="ACCENT" gate="G$1" x="116.84" y="205.74" rot="MR0" />
<instance part="DECAY" gate="G$1" x="147.32" y="205.74" rot="MR0" />
<instance part="TUNE" gate="G$1" x="177.8" y="205.74" rot="MR0" />
<instance part="VOL" gate="G$1" x="208.28" y="205.74" rot="MR0" />
<instance part="RES2" gate="G$1" x="55.88" y="205.74" rot="MR0" />
<instance part="GATE_IN" gate="G$1" x="96.52" y="25.4" rot="MR0" />
<instance part="ACCENT_IN" gate="G$1" x="96.52" y="71.12" rot="MR0" />
<instance part="SLIDE_IN" gate="G$1" x="96.52" y="48.26" rot="MR0" />
<instance part="J20" gate="G$1" x="25.4" y="177.8" />
<instance part="J22" gate="G$1" x="25.4" y="170.18" />
<instance part="J23" gate="G$1" x="25.4" y="162.56" />
<instance part="J0" gate="G$1" x="254" y="53.34" />
<instance part="J2" gate="G$1" x="213.36" y="71.12" />
<instance part="U3" gate="G$1" x="35.56" y="121.92" />
<instance part="GND" gate="PE" x="147.32" y="187.96" smashed="yes">
<attribute name="VALUE" x="149.987" y="185.547" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND1" gate="PE" x="33.02" y="157.48" smashed="yes">
<attribute name="VALUE" x="35.687" y="155.067" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="V1" gate="+5V" x="50.8" y="142.24" />
<instance part="12V" gate="1" x="60.96" y="139.7" />
<instance part="GND2" gate="PE" x="30.48" y="134.62" smashed="yes">
<attribute name="VALUE" x="33.147" y="132.207" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R1" gate="G$1" x="60.96" y="132.08" rot="R90" />
<instance part="R2" gate="G$1" x="91.44" y="142.24" rot="R180" />
<instance part="R3" gate="G$1" x="91.44" y="119.38" rot="R180" />
<instance part="R4" gate="G$1" x="91.44" y="88.9" rot="R180" />
<instance part="R5" gate="G$1" x="91.44" y="104.14" rot="R180" />
<instance part="C1" gate="G$1" x="50.8" y="109.22" smashed="yes" rot="R180">
<attribute name="NAME" x="49.276" y="113.919" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="49.276" y="108.839" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="C2" gate="G$1" x="60.96" y="109.22" smashed="yes" rot="R180">
<attribute name="NAME" x="59.436" y="113.919" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="63.881" y="115.316" size="1.778" layer="96" rot="R270" />
</instance>
<instance part="GND3" gate="PE" x="50.8" y="104.14" smashed="yes">
<attribute name="VALUE" x="53.467" y="101.727" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R6" gate="G$1" x="60.96" y="121.92" rot="R90" />
<instance part="V2" gate="+5V" x="15.24" y="124.46" />
<instance part="GND4" gate="PE" x="22.86" y="66.04" smashed="yes">
<attribute name="VALUE" x="25.527" y="63.627" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND5" gate="PE" x="22.86" y="40.64" smashed="yes">
<attribute name="VALUE" x="25.527" y="38.227" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND6" gate="PE" x="22.86" y="15.24" smashed="yes">
<attribute name="VALUE" x="25.527" y="12.827" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND7" gate="PE" x="22.86" y="-10.16" smashed="yes">
<attribute name="VALUE" x="25.527" y="-12.573" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R7" gate="G$1" x="129.54" y="152.4" rot="R90" />
<instance part="R8" gate="G$1" x="119.38" y="129.54" rot="R90" />
<instance part="R9" gate="G$1" x="134.62" y="129.54" rot="R90" />
<instance part="R10" gate="G$1" x="127" y="129.54" rot="R90" />
<instance part="V3" gate="+5V" x="129.54" y="160.02" />
<instance part="V4" gate="+5V" x="119.38" y="137.16" />
<instance part="V5" gate="+5V" x="134.62" y="137.16" />
<instance part="V6" gate="+5V" x="127" y="137.16" />
<instance part="12V1" gate="1" x="116.84" y="175.26" />
<instance part="C3" gate="G$1" x="317.5" y="60.96" smashed="yes" rot="R270">
<attribute name="NAME" x="318.516" y="65.659" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="313.944" y="56.261" size="1.778" layer="96" />
</instance>
<instance part="GND9" gate="PE" x="99.06" y="167.64" smashed="yes">
<attribute name="VALUE" x="101.727" y="165.227" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="C4" gate="G$1" x="40.64" y="139.7" smashed="yes" rot="R90">
<attribute name="NAME" x="44.196" y="144.399" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="44.196" y="136.779" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R11" gate="G$1" x="40.64" y="78.74" rot="R180" />
<instance part="R12" gate="G$1" x="50.8" y="78.74" rot="R180" />
<instance part="R13" gate="G$1" x="40.64" y="53.34" rot="R180" />
<instance part="R14" gate="G$1" x="50.8" y="53.34" rot="R180" />
<instance part="R15" gate="G$1" x="40.64" y="27.94" rot="R180" />
<instance part="R16" gate="G$1" x="50.8" y="27.94" rot="R180" />
<instance part="R17" gate="G$1" x="40.64" y="2.54" rot="R180" />
<instance part="R18" gate="G$1" x="50.8" y="2.54" rot="R180" />
<instance part="D1" gate="G$1" x="45.72" y="71.12" smashed="yes" rot="R90">
<attribute name="NAME" x="43.8404" y="68.8086" size="1.778" layer="95" rot="R90" />
<attribute name="VALUE" x="49.4538" y="66.2686" size="1.778" layer="96" rot="R90" />
</instance>
<instance part="D2" gate="G$1" x="45.72" y="45.72" smashed="yes" rot="R90">
<attribute name="NAME" x="43.8404" y="43.4086" size="1.778" layer="95" rot="R90" />
<attribute name="VALUE" x="49.4538" y="40.8686" size="1.778" layer="96" rot="R90" />
</instance>
<instance part="D3" gate="G$1" x="45.72" y="20.32" smashed="yes" rot="R90">
<attribute name="NAME" x="43.8404" y="18.0086" size="1.778" layer="95" rot="R90" />
<attribute name="VALUE" x="49.4538" y="15.4686" size="1.778" layer="96" rot="R90" />
</instance>
<instance part="D4" gate="G$1" x="45.72" y="-5.08" smashed="yes" rot="R90">
<attribute name="NAME" x="43.8404" y="-7.3914" size="1.778" layer="95" rot="R90" />
<attribute name="VALUE" x="49.4538" y="-9.9314" size="1.778" layer="96" rot="R90" />
</instance>
<instance part="GND10" gate="PE" x="45.72" y="63.5" smashed="yes">
<attribute name="VALUE" x="48.387" y="61.087" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND11" gate="PE" x="45.72" y="38.1" smashed="yes">
<attribute name="VALUE" x="48.387" y="35.687" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND12" gate="PE" x="45.72" y="12.7" smashed="yes">
<attribute name="VALUE" x="48.387" y="10.287" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND13" gate="PE" x="45.72" y="-12.7" smashed="yes">
<attribute name="VALUE" x="48.387" y="-15.113" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="J6" gate="G$1" x="162.56" y="177.8" rot="MR0" />
<instance part="J3" gate="G$1" x="154.94" y="132.08" rot="MR180" />
<instance part="GND14" gate="PE" x="160.02" y="149.86" smashed="yes">
<attribute name="VALUE" x="162.687" y="147.447" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R19" gate="G$1" x="180.34" y="162.56" rot="R180" />
<instance part="R20" gate="G$1" x="190.5" y="154.94" rot="R270" />
<instance part="R21" gate="G$1" x="200.66" y="162.56" />
<instance part="GND15" gate="PE" x="190.5" y="147.32" smashed="yes">
<attribute name="VALUE" x="193.167" y="144.907" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R22" gate="G$1" x="180.34" y="182.88" rot="R180" />
<instance part="R23" gate="G$1" x="180.34" y="172.72" />
<instance part="GND16" gate="PE" x="167.64" y="170.18" smashed="yes">
<attribute name="VALUE" x="170.307" y="167.767" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND17" gate="PE" x="236.22" y="162.56" smashed="yes">
<attribute name="VALUE" x="238.887" y="160.147" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="12V2" gate="1" x="307.34" y="66.04" />
<instance part="-12V" gate="1" x="307.34" y="38.1" />
<instance part="C8" gate="G$1" x="109.22" y="157.48" smashed="yes" rot="R90">
<attribute name="NAME" x="115.316" y="160.909" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="117.856" y="155.829" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="C9" gate="G$1" x="317.5" y="43.18" smashed="yes" rot="R270">
<attribute name="NAME" x="318.516" y="47.879" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="318.516" y="40.259" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND18" gate="PE" x="322.58" y="38.1" smashed="yes">
<attribute name="VALUE" x="325.247" y="35.687" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND19" gate="PE" x="322.58" y="55.88" smashed="yes">
<attribute name="VALUE" x="325.247" y="53.467" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R24" gate="G$1" x="281.94" y="142.24" />
<instance part="GND20" gate="PE" x="299.72" y="129.54" smashed="yes">
<attribute name="VALUE" x="302.387" y="127.127" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R25" gate="G$1" x="264.16" y="132.08" rot="R180" />
<instance part="GND21" gate="PE" x="238.76" y="127" smashed="yes">
<attribute name="VALUE" x="241.427" y="124.587" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R26" gate="G$1" x="246.38" y="132.08" />
<instance part="GND22" gate="PE" x="299.72" y="86.36" smashed="yes">
<attribute name="VALUE" x="302.387" y="83.947" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="R27" gate="G$1" x="281.94" y="99.06" />
<instance part="R28" gate="G$1" x="264.16" y="88.9" />
<instance part="R29" gate="G$1" x="248.92" y="88.9" />
<instance part="GND23" gate="PE" x="241.3" y="83.82" smashed="yes">
<attribute name="VALUE" x="243.967" y="81.407" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="J7" gate="G$1" x="236.22" y="101.6" rot="MR0" />
<instance part="GND24" gate="PE" x="96.52" y="-5.08" smashed="yes">
<attribute name="VALUE" x="99.187" y="-7.493" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND25" gate="PE" x="96.52" y="17.78" smashed="yes">
<attribute name="VALUE" x="99.187" y="15.367" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND26" gate="PE" x="96.52" y="63.5" smashed="yes">
<attribute name="VALUE" x="99.187" y="61.087" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND27" gate="PE" x="96.52" y="40.64" smashed="yes">
<attribute name="VALUE" x="99.187" y="38.227" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="U4" gate="A" x="134.62" y="30.48" />
<instance part="U4" gate="B" x="152.4" y="30.48" />
<instance part="U4" gate="C" x="129.54" y="76.2" />
<instance part="U4" gate="D" x="149.86" y="76.2" />
<instance part="U4" gate="E" x="149.86" y="53.34" />
<instance part="U4" gate="F" x="129.54" y="53.34" />
<instance part="U4" gate="G$7" x="274.32" y="50.8" />
<instance part="GND28" gate="PE" x="274.32" y="43.18" smashed="yes">
<attribute name="VALUE" x="276.987" y="40.767" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="V7" gate="+5V" x="274.32" y="58.42" />
<instance part="R31" gate="G$1" x="119.38" y="30.48" rot="R180" />
<instance part="R32" gate="G$1" x="114.3" y="76.2" rot="R180" />
<instance part="R33" gate="G$1" x="114.3" y="53.34" rot="R180" />
<instance part="U1" gate="A" x="264.16" y="142.24" />
<instance part="U1" gate="B" x="264.16" y="99.06" />
<instance part="U1" gate="G$3" x="307.34" y="50.8" />
<instance part="U5" gate="A" x="149.86" y="104.14" rot="MR180" />
<instance part="U5" gate="B" x="170.18" y="88.9" />
<instance part="U5" gate="C" x="190.5" y="88.9" />
<instance part="U5" gate="D" x="187.96" y="132.08" />
<instance part="U5" gate="G$5" x="292.1" y="50.8" />
<instance part="V8" gate="+5V" x="292.1" y="58.42" />
<instance part="GND29" gate="PE" x="292.1" y="43.18" smashed="yes">
<attribute name="VALUE" x="294.767" y="40.767" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND31" gate="PE" x="205.74" y="60.96" smashed="yes">
<attribute name="VALUE" x="208.407" y="58.547" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND30" gate="PE" x="149.86" y="124.46" smashed="yes">
<attribute name="VALUE" x="152.527" y="122.047" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="U6" gate="G$1" x="251.46" y="15.24" />
<instance part="C10" gate="G$1" x="233.68" y="10.16" />
<instance part="C11" gate="G$1" x="264.16" y="10.16" />
<instance part="C12" gate="G$1" x="215.9" y="10.16" />
<instance part="GND32" gate="PE" x="264.16" y="2.54" smashed="yes">
<attribute name="VALUE" x="266.827" y="0.127" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND33" gate="PE" x="233.68" y="2.54" smashed="yes">
<attribute name="VALUE" x="236.347" y="0.127" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND34" gate="PE" x="251.46" y="2.54" smashed="yes">
<attribute name="VALUE" x="254.127" y="0.127" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="V9" gate="+5V" x="264.16" y="17.78" />
<instance part="12V3" gate="1" x="233.68" y="20.32" />
<instance part="-12V1" gate="1" x="215.9" y="0" />
<instance part="GND35" gate="PE" x="205.74" y="10.16" smashed="yes">
<attribute name="VALUE" x="208.407" y="7.747" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="-12V2" gate="1" x="236.22" y="53.34" />
<instance part="12V4" gate="1" x="266.7" y="55.88" />
<instance part="GND36" gate="PE" x="243.84" y="40.64" smashed="yes">
<attribute name="VALUE" x="246.507" y="38.227" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="GND37" gate="PE" x="170.18" y="0" smashed="yes">
<attribute name="VALUE" x="172.847" y="-2.413" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="V10" gate="+5V" x="167.64" y="20.32" />
<instance part="R30" gate="G$1" x="254" y="162.56" rot="R270" />
<instance part="R34" gate="G$1" x="261.62" y="162.56" rot="R270" />
<instance part="R35" gate="G$1" x="58.42" y="71.12" rot="R270" />
<instance part="R36" gate="G$1" x="58.42" y="45.72" rot="R270" />
<instance part="R37" gate="G$1" x="58.42" y="20.32" rot="R270" />
<instance part="R38" gate="G$1" x="58.42" y="-5.08" rot="R270" />
<instance part="R39" gate="G$1" x="66.04" y="83.82" rot="R90" />
<instance part="R40" gate="G$1" x="66.04" y="58.42" rot="R90" />
<instance part="R41" gate="G$1" x="66.04" y="33.02" rot="R90" />
<instance part="R42" gate="G$1" x="66.04" y="7.62" rot="R90" />
<instance part="V11" gate="+5V" x="66.04" y="91.44" />
<instance part="V12" gate="+5V" x="66.04" y="66.04" />
<instance part="V13" gate="+5V" x="66.04" y="40.64" />
<instance part="V14" gate="+5V" x="66.04" y="15.24" />
<instance part="C5" gate="G$1" x="190.5" y="182.88" smashed="yes" rot="R90">
<attribute name="NAME" x="192.024" y="187.325" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="197.104" y="179.451" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="C6" gate="G$1" x="190.5" y="172.72" smashed="yes" rot="R90">
<attribute name="NAME" x="192.024" y="177.165" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="197.104" y="169.291" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="C7" gate="G$1" x="213.36" y="162.56" smashed="yes" rot="R270">
<attribute name="NAME" x="211.836" y="165.735" size="1.778" layer="95" />
<attribute name="VALUE" x="217.424" y="159.131" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="C13" gate="G$1" x="111.76" y="170.18" smashed="yes" rot="R270">
<attribute name="NAME" x="108.966" y="164.465" size="1.778" layer="95" />
<attribute name="VALUE" x="100.076" y="173.609" size="1.778" layer="96" />
</instance>
<instance part="C14" gate="G$1" x="279.4" y="53.34" />
<instance part="C15" gate="G$1" x="297.18" y="53.34" />
<instance part="J8" gate="G$1" x="241.3" y="167.64" rot="MR180" />
<instance part="V15" gate="+5V" x="38.1" y="-7.62" />
<instance part="GND38" gate="PE" x="177.8" y="124.46" smashed="yes">
<attribute name="VALUE" x="180.467" y="122.047" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="J1" gate="G$1" x="177.8" y="10.16" />
<instance part="12V5" gate="1" x="96.52" y="134.62" />
<instance part="V16" gate="+5V" x="38.1" y="43.18" />
<instance part="R43" gate="G$1" x="111.76" y="22.86" rot="R270" />
<instance part="C16" gate="G$1" x="264.16" y="78.74" smashed="yes" rot="R90">
<attribute name="NAME" x="267.716" y="83.439" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="270.256" y="75.819" size="1.778" layer="96" rot="R180" />
</instance>
<instance part="C17" gate="G$1" x="264.16" y="121.92" smashed="yes" rot="R90">
<attribute name="NAME" x="267.716" y="126.619" size="1.778" layer="95" rot="R180" />
<attribute name="VALUE" x="270.256" y="118.999" size="1.778" layer="96" rot="R180" />
</instance>
</instances>
<busses />
<nets>
<net name="N$2" class="0">
<segment>
<pinref part="ENVMOD" gate="G$1" pin="1" />
<wire x1="27.94" y1="208.28" x2="30.48" y2="208.28" width="0.1524" layer="91" />
<wire x1="30.48" y1="208.28" x2="30.48" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR6" gate="G$1" pin="3" />
<wire x1="30.48" y1="213.36" x2="38.1" y2="213.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$3" class="0">
<segment>
<pinref part="ENVMOD" gate="G$1" pin="3" />
<wire x1="27.94" y1="203.2" x2="30.48" y2="203.2" width="0.1524" layer="91" />
<wire x1="30.48" y1="203.2" x2="30.48" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR6" gate="G$1" pin="1" />
<wire x1="30.48" y1="198.12" x2="38.1" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$1" class="0">
<segment>
<pinref part="ENVMOD" gate="G$1" pin="2" />
<pinref part="VR6" gate="G$1" pin="2" />
<wire x1="27.94" y1="205.74" x2="33.02" y2="205.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$4" class="0">
<segment>
<pinref part="RES1" gate="G$1" pin="3" />
<wire x1="241.3" y1="203.2" x2="243.84" y2="203.2" width="0.1524" layer="91" />
<wire x1="243.84" y1="203.2" x2="243.84" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR3" gate="G$1" pin="1" />
<wire x1="243.84" y1="198.12" x2="254" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$5" class="0">
<segment>
<pinref part="RES1" gate="G$1" pin="2" />
<pinref part="VR3" gate="G$1" pin="2" />
<wire x1="241.3" y1="205.74" x2="246.38" y2="205.74" width="0.1524" layer="91" />
<wire x1="246.38" y1="205.74" x2="248.92" y2="205.74" width="0.1524" layer="91" />
<wire x1="246.38" y1="205.74" x2="246.38" y2="190.5" width="0.1524" layer="91" />
<wire x1="246.38" y1="190.5" x2="254" y2="190.5" width="0.1524" layer="91" />
<wire x1="254" y1="190.5" x2="254" y2="167.64" width="0.1524" layer="91" />
<junction x="246.38" y="205.74" />
<pinref part="R30" gate="G$1" pin="1" />
</segment>
</net>
<net name="N$6" class="0">
<segment>
<pinref part="RES1" gate="G$1" pin="1" />
<wire x1="241.3" y1="208.28" x2="243.84" y2="208.28" width="0.1524" layer="91" />
<wire x1="243.84" y1="208.28" x2="243.84" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR3" gate="G$1" pin="3" />
<wire x1="243.84" y1="213.36" x2="254" y2="213.36" width="0.1524" layer="91" />
<pinref part="R34" gate="G$1" pin="1" />
<wire x1="254" y1="213.36" x2="261.62" y2="213.36" width="0.1524" layer="91" />
<wire x1="261.62" y1="213.36" x2="261.62" y2="167.64" width="0.1524" layer="91" />
<junction x="254" y="213.36" />
</segment>
</net>
<net name="N$7" class="0">
<segment>
<pinref part="CUTOFF" gate="G$1" pin="3" />
<wire x1="88.9" y1="203.2" x2="91.44" y2="203.2" width="0.1524" layer="91" />
<wire x1="91.44" y1="203.2" x2="91.44" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR5" gate="G$1" pin="1" />
<wire x1="91.44" y1="198.12" x2="99.06" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$8" class="0">
<segment>
<pinref part="CUTOFF" gate="G$1" pin="1" />
<wire x1="88.9" y1="208.28" x2="91.44" y2="208.28" width="0.1524" layer="91" />
<wire x1="91.44" y1="208.28" x2="91.44" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR5" gate="G$1" pin="3" />
<wire x1="91.44" y1="213.36" x2="99.06" y2="213.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$9" class="0">
<segment>
<pinref part="CUTOFF" gate="G$1" pin="2" />
<pinref part="VR5" gate="G$1" pin="2" />
<wire x1="88.9" y1="205.74" x2="93.98" y2="205.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$10" class="0">
<segment>
<pinref part="ACCENT" gate="G$1" pin="2" />
<pinref part="VR4" gate="G$1" pin="2" />
<wire x1="119.38" y1="205.74" x2="124.46" y2="205.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$11" class="0">
<segment>
<pinref part="ACCENT" gate="G$1" pin="3" />
<wire x1="119.38" y1="203.2" x2="121.92" y2="203.2" width="0.1524" layer="91" />
<wire x1="121.92" y1="203.2" x2="121.92" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR4" gate="G$1" pin="1" />
<wire x1="121.92" y1="198.12" x2="129.54" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$12" class="0">
<segment>
<pinref part="ACCENT" gate="G$1" pin="1" />
<wire x1="119.38" y1="208.28" x2="121.92" y2="208.28" width="0.1524" layer="91" />
<wire x1="121.92" y1="208.28" x2="121.92" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR4" gate="G$1" pin="3" />
<wire x1="121.92" y1="213.36" x2="129.54" y2="213.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$13" class="0">
<segment>
<pinref part="DECAY" gate="G$1" pin="2" />
<pinref part="VR1" gate="G$1" pin="2" />
<wire x1="149.86" y1="205.74" x2="154.94" y2="205.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$14" class="0">
<segment>
<pinref part="DECAY" gate="G$1" pin="1" />
<wire x1="149.86" y1="208.28" x2="152.4" y2="208.28" width="0.1524" layer="91" />
<wire x1="152.4" y1="208.28" x2="152.4" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR1" gate="G$1" pin="3" />
<wire x1="152.4" y1="213.36" x2="160.02" y2="213.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$15" class="0">
<segment>
<pinref part="DECAY" gate="G$1" pin="3" />
<wire x1="149.86" y1="203.2" x2="152.4" y2="203.2" width="0.1524" layer="91" />
<wire x1="152.4" y1="203.2" x2="152.4" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR1" gate="G$1" pin="1" />
<wire x1="152.4" y1="198.12" x2="160.02" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$16" class="0">
<segment>
<pinref part="TUNE" gate="G$1" pin="2" />
<pinref part="VR7" gate="G$1" pin="2" />
<wire x1="180.34" y1="205.74" x2="185.42" y2="205.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$17" class="0">
<segment>
<pinref part="TUNE" gate="G$1" pin="3" />
<wire x1="180.34" y1="203.2" x2="182.88" y2="203.2" width="0.1524" layer="91" />
<wire x1="182.88" y1="203.2" x2="182.88" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR7" gate="G$1" pin="1" />
<wire x1="182.88" y1="198.12" x2="190.5" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$18" class="0">
<segment>
<pinref part="TUNE" gate="G$1" pin="1" />
<wire x1="180.34" y1="208.28" x2="182.88" y2="208.28" width="0.1524" layer="91" />
<wire x1="182.88" y1="208.28" x2="182.88" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR7" gate="G$1" pin="3" />
<wire x1="182.88" y1="213.36" x2="190.5" y2="213.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$19" class="0">
<segment>
<pinref part="VOL" gate="G$1" pin="2" />
<pinref part="VR2" gate="G$1" pin="2" />
<wire x1="210.82" y1="205.74" x2="215.9" y2="205.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$20" class="0">
<segment>
<pinref part="VOL" gate="G$1" pin="3" />
<wire x1="210.82" y1="203.2" x2="213.36" y2="203.2" width="0.1524" layer="91" />
<wire x1="213.36" y1="203.2" x2="213.36" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR2" gate="G$1" pin="1" />
<wire x1="213.36" y1="198.12" x2="220.98" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$21" class="0">
<segment>
<pinref part="VOL" gate="G$1" pin="1" />
<wire x1="210.82" y1="208.28" x2="213.36" y2="208.28" width="0.1524" layer="91" />
<wire x1="213.36" y1="208.28" x2="213.36" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR2" gate="G$1" pin="3" />
<wire x1="213.36" y1="213.36" x2="220.98" y2="213.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$22" class="0">
<segment>
<pinref part="RES2" gate="G$1" pin="2" />
<pinref part="VR8" gate="G$1" pin="2" />
<wire x1="58.42" y1="205.74" x2="63.5" y2="205.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$23" class="0">
<segment>
<pinref part="RES2" gate="G$1" pin="1" />
<wire x1="58.42" y1="208.28" x2="60.96" y2="208.28" width="0.1524" layer="91" />
<wire x1="60.96" y1="208.28" x2="60.96" y2="213.36" width="0.1524" layer="91" />
<pinref part="VR8" gate="G$1" pin="1" />
<wire x1="60.96" y1="213.36" x2="68.58" y2="213.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$24" class="0">
<segment>
<pinref part="RES2" gate="G$1" pin="3" />
<wire x1="58.42" y1="203.2" x2="60.96" y2="203.2" width="0.1524" layer="91" />
<wire x1="60.96" y1="203.2" x2="60.96" y2="198.12" width="0.1524" layer="91" />
<pinref part="VR8" gate="G$1" pin="3" />
<wire x1="60.96" y1="198.12" x2="68.58" y2="198.12" width="0.1524" layer="91" />
</segment>
</net>
<net name="PE" class="0">
<segment>
<pinref part="VR1" gate="G$2" pin="MT" />
<pinref part="VR1" gate="G$3" pin="MT" />
<wire x1="25.4" y1="190.5" x2="33.02" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR2" gate="G$2" pin="MT" />
<wire x1="33.02" y1="190.5" x2="40.64" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR2" gate="G$3" pin="MT" />
<wire x1="40.64" y1="190.5" x2="48.26" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR3" gate="G$2" pin="MT" />
<wire x1="48.26" y1="190.5" x2="55.88" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR3" gate="G$3" pin="MT" />
<wire x1="55.88" y1="190.5" x2="63.5" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR4" gate="G$2" pin="MT" />
<wire x1="63.5" y1="190.5" x2="71.12" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR4" gate="G$3" pin="MT" />
<wire x1="71.12" y1="190.5" x2="78.74" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR5" gate="G$2" pin="MT" />
<wire x1="78.74" y1="190.5" x2="86.36" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR5" gate="G$3" pin="MT" />
<wire x1="86.36" y1="190.5" x2="93.98" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR6" gate="G$2" pin="MT" />
<wire x1="93.98" y1="190.5" x2="101.6" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR6" gate="G$3" pin="MT" />
<wire x1="101.6" y1="190.5" x2="109.22" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR7" gate="G$2" pin="MT" />
<wire x1="109.22" y1="190.5" x2="116.84" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR7" gate="G$3" pin="MT" />
<wire x1="116.84" y1="190.5" x2="124.46" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR8" gate="G$2" pin="MT" />
<wire x1="124.46" y1="190.5" x2="132.08" y2="190.5" width="0.1524" layer="91" />
<pinref part="VR8" gate="G$3" pin="MT" />
<wire x1="132.08" y1="190.5" x2="139.7" y2="190.5" width="0.1524" layer="91" />
<wire x1="139.7" y1="190.5" x2="147.32" y2="190.5" width="0.1524" layer="91" />
<pinref part="GND" gate="PE" pin="PE" />
<junction x="33.02" y="190.5" />
<junction x="40.64" y="190.5" />
<junction x="48.26" y="190.5" />
<junction x="55.88" y="190.5" />
<junction x="63.5" y="190.5" />
<junction x="71.12" y="190.5" />
<junction x="78.74" y="190.5" />
<junction x="86.36" y="190.5" />
<junction x="93.98" y="190.5" />
<junction x="101.6" y="190.5" />
<junction x="109.22" y="190.5" />
<junction x="116.84" y="190.5" />
<junction x="124.46" y="190.5" />
<junction x="132.08" y="190.5" />
<junction x="139.7" y="190.5" />
</segment>
<segment>
<pinref part="J20" gate="G$1" pin="MOUNT" />
<wire x1="27.94" y1="177.8" x2="33.02" y2="177.8" width="0.1524" layer="91" />
<wire x1="33.02" y1="177.8" x2="33.02" y2="170.18" width="0.1524" layer="91" />
<wire x1="33.02" y1="170.18" x2="33.02" y2="162.56" width="0.1524" layer="91" />
<wire x1="33.02" y1="162.56" x2="33.02" y2="160.02" width="0.1524" layer="91" />
<pinref part="J23" gate="G$1" pin="MOUNT" />
<wire x1="27.94" y1="162.56" x2="33.02" y2="162.56" width="0.1524" layer="91" />
<pinref part="J22" gate="G$1" pin="MOUNT" />
<wire x1="27.94" y1="170.18" x2="33.02" y2="170.18" width="0.1524" layer="91" />
<pinref part="GND1" gate="PE" pin="PE" />
<junction x="33.02" y="162.56" />
<junction x="33.02" y="170.18" />
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="GND" />
<wire x1="22.86" y1="127" x2="20.32" y2="127" width="0.1524" layer="91" />
<wire x1="20.32" y1="127" x2="20.32" y2="139.7" width="0.1524" layer="91" />
<wire x1="20.32" y1="139.7" x2="30.48" y2="139.7" width="0.1524" layer="91" />
<wire x1="30.48" y1="139.7" x2="30.48" y2="137.16" width="0.1524" layer="91" />
<pinref part="GND2" gate="PE" pin="PE" />
<pinref part="C4" gate="G$1" pin="1" />
<wire x1="30.48" y1="139.7" x2="38.1" y2="139.7" width="0.1524" layer="91" />
<junction x="30.48" y="139.7" />
</segment>
<segment>
<pinref part="C1" gate="G$1" pin="1" />
<pinref part="GND3" gate="PE" pin="PE" />
<pinref part="C2" gate="G$1" pin="1" />
<wire x1="50.8" y1="106.68" x2="60.96" y2="106.68" width="0.1524" layer="91" />
<junction x="50.8" y="106.68" />
</segment>
<segment>
<pinref part="ENVMOD_CV" gate="G$1" pin="1" />
<pinref part="GND4" gate="PE" pin="PE" />
<pinref part="ENVMOD_CV" gate="G$1" pin="P$1" />
<wire x1="20.32" y1="68.58" x2="22.86" y2="68.58" width="0.1524" layer="91" />
<junction x="22.86" y="68.58" />
<pinref part="ENVMOD_CV" gate="G$1" pin="4" />
<wire x1="22.86" y1="68.58" x2="33.02" y2="68.58" width="0.1524" layer="91" />
<wire x1="33.02" y1="68.58" x2="33.02" y2="76.2" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="CUTOFF_CV" gate="G$1" pin="1" />
<pinref part="GND6" gate="PE" pin="PE" />
<pinref part="CUTOFF_CV" gate="G$1" pin="P$1" />
<wire x1="20.32" y1="17.78" x2="22.86" y2="17.78" width="0.1524" layer="91" />
<junction x="22.86" y="17.78" />
<pinref part="CUTOFF_CV" gate="G$1" pin="4" />
<wire x1="22.86" y1="17.78" x2="33.02" y2="17.78" width="0.1524" layer="91" />
<wire x1="33.02" y1="17.78" x2="33.02" y2="25.4" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="D1" gate="G$1" pin="A" />
<pinref part="GND10" gate="PE" pin="PE" />
<wire x1="45.72" y1="66.04" x2="45.72" y2="68.58" width="0.1524" layer="91" />
<pinref part="R35" gate="G$1" pin="2" />
<wire x1="58.42" y1="66.04" x2="45.72" y2="66.04" width="0.1524" layer="91" />
<junction x="45.72" y="66.04" />
</segment>
<segment>
<pinref part="D2" gate="G$1" pin="A" />
<pinref part="GND11" gate="PE" pin="PE" />
<wire x1="45.72" y1="40.64" x2="45.72" y2="43.18" width="0.1524" layer="91" />
<pinref part="R36" gate="G$1" pin="2" />
<wire x1="58.42" y1="40.64" x2="45.72" y2="40.64" width="0.1524" layer="91" />
<junction x="45.72" y="40.64" />
</segment>
<segment>
<pinref part="D3" gate="G$1" pin="A" />
<pinref part="GND12" gate="PE" pin="PE" />
<wire x1="45.72" y1="15.24" x2="45.72" y2="17.78" width="0.1524" layer="91" />
<pinref part="R37" gate="G$1" pin="2" />
<wire x1="45.72" y1="15.24" x2="58.42" y2="15.24" width="0.1524" layer="91" />
<junction x="45.72" y="15.24" />
</segment>
<segment>
<pinref part="D4" gate="G$1" pin="A" />
<pinref part="GND13" gate="PE" pin="PE" />
<wire x1="45.72" y1="-10.16" x2="45.72" y2="-7.62" width="0.1524" layer="91" />
<pinref part="R38" gate="G$1" pin="2" />
<wire x1="58.42" y1="-10.16" x2="45.72" y2="-10.16" width="0.1524" layer="91" />
<junction x="45.72" y="-10.16" />
</segment>
<segment>
<pinref part="VCF_IN" gate="G$1" pin="1" />
<pinref part="GND14" gate="PE" pin="PE" />
<pinref part="VCF_IN" gate="G$1" pin="P$1" />
<wire x1="157.48" y1="152.4" x2="160.02" y2="152.4" width="0.1524" layer="91" />
<pinref part="VCF_IN" gate="G$1" pin="4" />
<wire x1="160.02" y1="152.4" x2="170.18" y2="152.4" width="0.1524" layer="91" />
<wire x1="170.18" y1="152.4" x2="170.18" y2="160.02" width="0.1524" layer="91" />
<junction x="160.02" y="152.4" />
</segment>
<segment>
<pinref part="R20" gate="G$1" pin="2" />
<pinref part="GND15" gate="PE" pin="PE" />
</segment>
<segment>
<wire x1="167.64" y1="177.8" x2="167.64" y2="172.72" width="0.1524" layer="91" />
<pinref part="GND16" gate="PE" pin="PE" />
<pinref part="J6" gate="G$1" pin="2" />
<wire x1="165.1" y1="177.8" x2="167.64" y2="177.8" width="0.1524" layer="91" />
</segment>
<segment>
<wire x1="238.76" y1="167.64" x2="236.22" y2="167.64" width="0.1524" layer="91" />
<wire x1="236.22" y1="167.64" x2="236.22" y2="165.1" width="0.1524" layer="91" />
<pinref part="GND17" gate="PE" pin="PE" />
<pinref part="J8" gate="G$1" pin="1" />
<pinref part="S2" gate="G$1" pin="P$6" />
<wire x1="231.14" y1="177.8" x2="236.22" y2="177.8" width="0.1524" layer="91" />
<wire x1="236.22" y1="177.8" x2="236.22" y2="167.64" width="0.1524" layer="91" />
<pinref part="S2" gate="G$1" pin="P$3" />
<wire x1="231.14" y1="165.1" x2="236.22" y2="165.1" width="0.1524" layer="91" />
<junction x="236.22" y="165.1" />
<junction x="236.22" y="167.64" />
</segment>
<segment>
<pinref part="C9" gate="G$1" pin="1" />
<wire x1="320.04" y1="43.18" x2="322.58" y2="43.18" width="0.1524" layer="91" />
<wire x1="322.58" y1="43.18" x2="322.58" y2="40.64" width="0.1524" layer="91" />
<pinref part="GND18" gate="PE" pin="PE" />
</segment>
<segment>
<wire x1="322.58" y1="60.96" x2="322.58" y2="58.42" width="0.1524" layer="91" />
<pinref part="GND19" gate="PE" pin="PE" />
<pinref part="C3" gate="G$1" pin="1" />
<wire x1="320.04" y1="60.96" x2="322.58" y2="60.96" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="VCF_OUT" gate="G$1" pin="1" />
<pinref part="VCF_OUT" gate="G$1" pin="P$1" />
<wire x1="302.26" y1="132.08" x2="299.72" y2="132.08" width="0.1524" layer="91" />
<pinref part="GND20" gate="PE" pin="PE" />
<junction x="299.72" y="132.08" />
</segment>
<segment>
<pinref part="R26" gate="G$1" pin="1" />
<pinref part="GND21" gate="PE" pin="PE" />
<wire x1="241.3" y1="132.08" x2="238.76" y2="132.08" width="0.1524" layer="91" />
<wire x1="238.76" y1="132.08" x2="238.76" y2="129.54" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="VCA_OUT" gate="G$1" pin="P$1" />
<pinref part="VCA_OUT" gate="G$1" pin="1" />
<wire x1="302.26" y1="88.9" x2="299.72" y2="88.9" width="0.1524" layer="91" />
<pinref part="GND22" gate="PE" pin="PE" />
<junction x="299.72" y="88.9" />
</segment>
<segment>
<pinref part="R29" gate="G$1" pin="1" />
<wire x1="243.84" y1="88.9" x2="241.3" y2="88.9" width="0.1524" layer="91" />
<wire x1="241.3" y1="88.9" x2="241.3" y2="86.36" width="0.1524" layer="91" />
<pinref part="GND23" gate="PE" pin="PE" />
<junction x="241.3" y="88.9" />
<wire x1="238.76" y1="99.06" x2="241.3" y2="99.06" width="0.1524" layer="91" />
<wire x1="241.3" y1="99.06" x2="241.3" y2="88.9" width="0.1524" layer="91" />
<pinref part="J7" gate="G$1" pin="2" />
</segment>
<segment>
<pinref part="CV_IN" gate="G$1" pin="P$1" />
<pinref part="CV_IN" gate="G$1" pin="1" />
<wire x1="93.98" y1="-2.54" x2="96.52" y2="-2.54" width="0.1524" layer="91" />
<pinref part="GND24" gate="PE" pin="PE" />
<junction x="96.52" y="-2.54" />
<pinref part="CV_IN" gate="G$1" pin="4" />
<wire x1="96.52" y1="-2.54" x2="106.68" y2="-2.54" width="0.1524" layer="91" />
<wire x1="106.68" y1="-2.54" x2="106.68" y2="5.08" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="GATE_IN" gate="G$1" pin="P$1" />
<pinref part="GATE_IN" gate="G$1" pin="1" />
<wire x1="93.98" y1="20.32" x2="96.52" y2="20.32" width="0.1524" layer="91" />
<pinref part="GND25" gate="PE" pin="PE" />
<junction x="96.52" y="20.32" />
<pinref part="GATE_IN" gate="G$1" pin="4" />
<wire x1="96.52" y1="20.32" x2="106.68" y2="20.32" width="0.1524" layer="91" />
<wire x1="106.68" y1="20.32" x2="106.68" y2="27.94" width="0.1524" layer="91" />
<wire x1="106.68" y1="20.32" x2="106.68" y2="17.78" width="0.1524" layer="91" />
<pinref part="R43" gate="G$1" pin="2" />
<wire x1="106.68" y1="17.78" x2="111.76" y2="17.78" width="0.1524" layer="91" />
<junction x="106.68" y="20.32" />
</segment>
<segment>
<pinref part="ACCENT_IN" gate="G$1" pin="P$1" />
<pinref part="ACCENT_IN" gate="G$1" pin="1" />
<wire x1="93.98" y1="66.04" x2="96.52" y2="66.04" width="0.1524" layer="91" />
<pinref part="GND26" gate="PE" pin="PE" />
<junction x="96.52" y="66.04" />
<pinref part="ACCENT_IN" gate="G$1" pin="4" />
<wire x1="96.52" y1="66.04" x2="106.68" y2="66.04" width="0.1524" layer="91" />
<wire x1="106.68" y1="66.04" x2="106.68" y2="73.66" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="SLIDE_IN" gate="G$1" pin="P$1" />
<pinref part="SLIDE_IN" gate="G$1" pin="1" />
<wire x1="93.98" y1="43.18" x2="96.52" y2="43.18" width="0.1524" layer="91" />
<pinref part="GND27" gate="PE" pin="PE" />
<junction x="96.52" y="43.18" />
<pinref part="SLIDE_IN" gate="G$1" pin="4" />
<wire x1="96.52" y1="43.18" x2="106.68" y2="43.18" width="0.1524" layer="91" />
<wire x1="106.68" y1="43.18" x2="106.68" y2="50.8" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="U4" gate="G$7" pin="GND" />
<pinref part="GND28" gate="PE" pin="PE" />
<pinref part="C14" gate="G$1" pin="2" />
<wire x1="279.4" y1="48.26" x2="279.4" y2="45.72" width="0.1524" layer="91" />
<wire x1="279.4" y1="45.72" x2="274.32" y2="45.72" width="0.1524" layer="91" />
<junction x="274.32" y="45.72" />
</segment>
<segment>
<pinref part="U5" gate="G$5" pin="GND" />
<pinref part="GND29" gate="PE" pin="PE" />
<pinref part="C15" gate="G$1" pin="2" />
<wire x1="297.18" y1="48.26" x2="297.18" y2="45.72" width="0.1524" layer="91" />
<wire x1="297.18" y1="45.72" x2="292.1" y2="45.72" width="0.1524" layer="91" />
<junction x="292.1" y="45.72" />
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="3" />
<wire x1="208.28" y1="73.66" x2="205.74" y2="73.66" width="0.1524" layer="91" />
<wire x1="205.74" y1="73.66" x2="205.74" y2="71.12" width="0.1524" layer="91" />
<wire x1="205.74" y1="71.12" x2="205.74" y2="63.5" width="0.1524" layer="91" />
<pinref part="J2" gate="G$1" pin="4" />
<wire x1="208.28" y1="71.12" x2="205.74" y2="71.12" width="0.1524" layer="91" />
<pinref part="GND31" gate="PE" pin="PE" />
<junction x="205.74" y="71.12" />
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="1" />
<pinref part="GND30" gate="PE" pin="PE" />
<wire x1="152.4" y1="129.54" x2="149.86" y2="129.54" width="0.1524" layer="91" />
<wire x1="149.86" y1="129.54" x2="149.86" y2="127" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="C11" gate="G$1" pin="-" />
<pinref part="GND32" gate="PE" pin="PE" />
</segment>
<segment>
<pinref part="C10" gate="G$1" pin="-" />
<pinref part="GND33" gate="PE" pin="PE" />
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="GND" />
<pinref part="GND34" gate="PE" pin="PE" />
<wire x1="251.46" y1="7.62" x2="251.46" y2="5.08" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="GND35" gate="PE" pin="PE" />
<wire x1="205.74" y1="12.7" x2="205.74" y2="15.24" width="0.1524" layer="91" />
<pinref part="C12" gate="G$1" pin="+" />
<wire x1="205.74" y1="15.24" x2="215.9" y2="15.24" width="0.1524" layer="91" />
<wire x1="215.9" y1="15.24" x2="215.9" y2="12.7" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="J0" gate="G$1" pin="7" />
<pinref part="J0" gate="G$1" pin="8" />
<wire x1="246.38" y1="50.8" x2="261.62" y2="50.8" width="0.1524" layer="91" />
<pinref part="J0" gate="G$1" pin="5" />
<pinref part="J0" gate="G$1" pin="6" />
<wire x1="246.38" y1="53.34" x2="261.62" y2="53.34" width="0.1524" layer="91" />
<pinref part="J0" gate="G$1" pin="3" />
<pinref part="J0" gate="G$1" pin="4" />
<wire x1="246.38" y1="55.88" x2="261.62" y2="55.88" width="0.1524" layer="91" />
<wire x1="246.38" y1="55.88" x2="243.84" y2="55.88" width="0.1524" layer="91" />
<wire x1="243.84" y1="55.88" x2="243.84" y2="53.34" width="0.1524" layer="91" />
<wire x1="243.84" y1="53.34" x2="243.84" y2="50.8" width="0.1524" layer="91" />
<wire x1="243.84" y1="50.8" x2="243.84" y2="43.18" width="0.1524" layer="91" />
<wire x1="246.38" y1="53.34" x2="243.84" y2="53.34" width="0.1524" layer="91" />
<wire x1="246.38" y1="50.8" x2="243.84" y2="50.8" width="0.1524" layer="91" />
<pinref part="GND36" gate="PE" pin="PE" />
<junction x="243.84" y="53.34" />
<junction x="243.84" y="50.8" />
<junction x="246.38" y="55.88" />
<junction x="246.38" y="53.34" />
<junction x="246.38" y="50.8" />
</segment>
<segment>
<wire x1="172.72" y1="15.24" x2="170.18" y2="15.24" width="0.1524" layer="91" />
<wire x1="170.18" y1="15.24" x2="170.18" y2="2.54" width="0.1524" layer="91" />
<pinref part="GND37" gate="PE" pin="PE" />
<pinref part="J1" gate="G$1" pin="1" />
<wire x1="170.18" y1="15.24" x2="170.18" y2="17.78" width="0.1524" layer="91" />
<wire x1="170.18" y1="17.78" x2="172.72" y2="17.78" width="0.1524" layer="91" />
<pinref part="J1" gate="G$1" pin="2" />
<junction x="170.18" y="15.24" />
</segment>
<segment>
<junction x="22.86" y="-7.62" />
<pinref part="DECAY_CV" gate="G$1" pin="1" />
<pinref part="GND7" gate="PE" pin="PE" />
<wire x1="20.32" y1="-7.62" x2="22.86" y2="-7.62" width="0.1524" layer="91" />
<pinref part="DECAY_CV" gate="G$1" pin="P$1" />
</segment>
<segment>
<pinref part="U5" gate="D" pin="B" />
<pinref part="U5" gate="D" pin="A" />
<wire x1="177.8" y1="134.62" x2="180.34" y2="134.62" width="0.1524" layer="91" />
<wire x1="177.8" y1="134.62" x2="177.8" y2="129.54" width="0.1524" layer="91" />
<wire x1="177.8" y1="129.54" x2="180.34" y2="129.54" width="0.1524" layer="91" />
<pinref part="GND38" gate="PE" pin="PE" />
<wire x1="177.8" y1="127" x2="177.8" y2="129.54" width="0.1524" layer="91" />
<junction x="177.8" y="129.54" />
</segment>
<segment>
<pinref part="U2" gate="A" pin="V-" />
<wire x1="104.14" y1="170.18" x2="104.14" y2="157.48" width="0.1524" layer="91" />
<wire x1="104.14" y1="157.48" x2="104.14" y2="152.4" width="0.1524" layer="91" />
<pinref part="GND9" gate="PE" pin="PE" />
<wire x1="99.06" y1="170.18" x2="104.14" y2="170.18" width="0.1524" layer="91" />
<pinref part="C13" gate="G$1" pin="-" />
<wire x1="104.14" y1="170.18" x2="106.68" y2="170.18" width="0.1524" layer="91" />
<junction x="104.14" y="170.18" />
<pinref part="C8" gate="G$1" pin="1" />
<wire x1="104.14" y1="157.48" x2="106.68" y2="157.48" width="0.1524" layer="91" />
<junction x="104.14" y="157.48" />
</segment>
<segment>
<junction x="22.86" y="43.18" />
<pinref part="ACCENT_CV" gate="G$1" pin="1" />
<pinref part="GND5" gate="PE" pin="PE" />
<wire x1="20.32" y1="43.18" x2="22.86" y2="43.18" width="0.1524" layer="91" />
<pinref part="ACCENT_CV" gate="G$1" pin="P$1" />
</segment>
</net>
<net name="+5V" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="VCC" />
<wire x1="48.26" y1="127" x2="50.8" y2="127" width="0.1524" layer="91" />
<wire x1="50.8" y1="127" x2="50.8" y2="139.7" width="0.1524" layer="91" />
<pinref part="V1" gate="+5V" pin="+5V" />
<pinref part="C4" gate="G$1" pin="2" />
<wire x1="45.72" y1="139.7" x2="50.8" y2="139.7" width="0.1524" layer="91" />
<junction x="50.8" y="139.7" />
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="RESET" />
<wire x1="22.86" y1="119.38" x2="15.24" y2="119.38" width="0.1524" layer="91" />
<wire x1="15.24" y1="119.38" x2="15.24" y2="121.92" width="0.1524" layer="91" />
<pinref part="V2" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="R7" gate="G$1" pin="2" />
<pinref part="V3" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="R8" gate="G$1" pin="2" />
<pinref part="V4" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="R9" gate="G$1" pin="2" />
<pinref part="V5" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="R10" gate="G$1" pin="2" />
<pinref part="V6" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="U4" gate="G$7" pin="VCC" />
<pinref part="V7" gate="+5V" pin="+5V" />
<pinref part="C14" gate="G$1" pin="1" />
<wire x1="274.32" y1="55.88" x2="279.4" y2="55.88" width="0.1524" layer="91" />
<junction x="274.32" y="55.88" />
</segment>
<segment>
<pinref part="U5" gate="G$5" pin="VCC" />
<pinref part="V8" gate="+5V" pin="+5V" />
<pinref part="C15" gate="G$1" pin="1" />
<wire x1="292.1" y1="55.88" x2="297.18" y2="55.88" width="0.1524" layer="91" />
<junction x="292.1" y="55.88" />
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="OUT" />
<pinref part="C11" gate="G$1" pin="+" />
<wire x1="259.08" y1="15.24" x2="264.16" y2="15.24" width="0.1524" layer="91" />
<wire x1="264.16" y1="15.24" x2="264.16" y2="12.7" width="0.1524" layer="91" />
<pinref part="V9" gate="+5V" pin="+5V" />
<junction x="264.16" y="15.24" />
</segment>
<segment>
<wire x1="167.64" y1="10.16" x2="167.64" y2="17.78" width="0.1524" layer="91" />
<pinref part="V10" gate="+5V" pin="+5V" />
<pinref part="J1" gate="G$1" pin="4" />
<wire x1="172.72" y1="10.16" x2="167.64" y2="10.16" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="R39" gate="G$1" pin="2" />
<pinref part="V11" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="R40" gate="G$1" pin="2" />
<pinref part="V12" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="R41" gate="G$1" pin="2" />
<pinref part="V13" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="R42" gate="G$1" pin="2" />
<pinref part="V14" gate="+5V" pin="+5V" />
</segment>
<segment>
<pinref part="DECAY_CV" gate="G$1" pin="4" />
<pinref part="V15" gate="+5V" pin="+5V" />
<wire x1="33.02" y1="-10.16" x2="33.02" y2="0" width="0.1524" layer="91" />
<wire x1="33.02" y1="-10.16" x2="38.1" y2="-10.16" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="ACCENT_CV" gate="G$1" pin="4" />
<wire x1="33.02" y1="40.64" x2="33.02" y2="50.8" width="0.1524" layer="91" />
<wire x1="33.02" y1="40.64" x2="38.1" y2="40.64" width="0.1524" layer="91" />
<pinref part="V16" gate="+5V" pin="+5V" />
</segment>
</net>
<net name="N$27" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="CV" />
<wire x1="48.26" y1="119.38" x2="50.8" y2="119.38" width="0.1524" layer="91" />
<wire x1="50.8" y1="119.38" x2="50.8" y2="114.3" width="0.1524" layer="91" />
<pinref part="C1" gate="G$1" pin="2" />
</segment>
</net>
<net name="V+" class="0">
<segment>
<pinref part="R1" gate="G$1" pin="2" />
<pinref part="12V" gate="1" pin="V+" />
</segment>
<segment>
<pinref part="12V2" gate="1" pin="V+" />
<wire x1="307.34" y1="55.88" x2="307.34" y2="60.96" width="0.1524" layer="91" />
<wire x1="307.34" y1="60.96" x2="307.34" y2="63.5" width="0.1524" layer="91" />
<pinref part="U1" gate="G$3" pin="VCC" />
<pinref part="C3" gate="G$1" pin="2" />
<wire x1="312.42" y1="60.96" x2="307.34" y2="60.96" width="0.1524" layer="91" />
<junction x="307.34" y="60.96" />
</segment>
<segment>
<pinref part="U6" gate="G$1" pin="IN" />
<pinref part="C10" gate="G$1" pin="+" />
<wire x1="243.84" y1="15.24" x2="233.68" y2="15.24" width="0.1524" layer="91" />
<wire x1="233.68" y1="15.24" x2="233.68" y2="12.7" width="0.1524" layer="91" />
<pinref part="12V3" gate="1" pin="V+" />
<wire x1="233.68" y1="17.78" x2="233.68" y2="15.24" width="0.1524" layer="91" />
<junction x="233.68" y="15.24" />
</segment>
<segment>
<pinref part="J0" gate="G$1" pin="9" />
<pinref part="J0" gate="G$1" pin="10" />
<wire x1="246.38" y1="48.26" x2="261.62" y2="48.26" width="0.1524" layer="91" />
<wire x1="261.62" y1="48.26" x2="266.7" y2="48.26" width="0.1524" layer="91" />
<wire x1="266.7" y1="48.26" x2="266.7" y2="53.34" width="0.1524" layer="91" />
<pinref part="12V4" gate="1" pin="V+" />
<junction x="261.62" y="48.26" />
</segment>
<segment>
<pinref part="12V1" gate="1" pin="V+" />
<wire x1="116.84" y1="172.72" x2="116.84" y2="170.18" width="0.1524" layer="91" />
<wire x1="116.84" y1="170.18" x2="116.84" y2="157.48" width="0.1524" layer="91" />
<pinref part="C13" gate="G$1" pin="+" />
<wire x1="114.3" y1="170.18" x2="116.84" y2="170.18" width="0.1524" layer="91" />
<junction x="116.84" y="170.18" />
<pinref part="C8" gate="G$1" pin="2" />
<wire x1="114.3" y1="157.48" x2="116.84" y2="157.48" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="12V5" gate="1" pin="V+" />
<wire x1="96.52" y1="132.08" x2="104.14" y2="132.08" width="0.1524" layer="91" />
<pinref part="U2" gate="A" pin="V+" />
<wire x1="104.14" y1="132.08" x2="104.14" y2="137.16" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$29" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="DISCHG" />
<wire x1="48.26" y1="124.46" x2="53.34" y2="124.46" width="0.1524" layer="91" />
<wire x1="53.34" y1="124.46" x2="53.34" y2="127" width="0.1524" layer="91" />
<pinref part="R6" gate="G$1" pin="2" />
<pinref part="R1" gate="G$1" pin="1" />
<wire x1="53.34" y1="127" x2="60.96" y2="127" width="0.1524" layer="91" />
<junction x="60.96" y="127" />
</segment>
</net>
<net name="N$28" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="TRIG" />
<wire x1="22.86" y1="124.46" x2="20.32" y2="124.46" width="0.1524" layer="91" />
<wire x1="20.32" y1="124.46" x2="20.32" y2="99.06" width="0.1524" layer="91" />
<wire x1="20.32" y1="99.06" x2="68.58" y2="99.06" width="0.1524" layer="91" />
<wire x1="68.58" y1="99.06" x2="68.58" y2="116.84" width="0.1524" layer="91" />
<pinref part="U3" gate="G$1" pin="THRESH" />
<wire x1="48.26" y1="121.92" x2="53.34" y2="121.92" width="0.1524" layer="91" />
<wire x1="53.34" y1="121.92" x2="53.34" y2="116.84" width="0.1524" layer="91" />
<pinref part="C2" gate="G$1" pin="2" />
<pinref part="R6" gate="G$1" pin="1" />
<wire x1="60.96" y1="114.3" x2="60.96" y2="116.84" width="0.1524" layer="91" />
<wire x1="53.34" y1="116.84" x2="60.96" y2="116.84" width="0.1524" layer="91" />
<wire x1="60.96" y1="116.84" x2="68.58" y2="116.84" width="0.1524" layer="91" />
<junction x="60.96" y="116.84" />
<pinref part="R2" gate="G$1" pin="2" />
<wire x1="86.36" y1="142.24" x2="83.82" y2="142.24" width="0.1524" layer="91" />
<wire x1="83.82" y1="142.24" x2="83.82" y2="119.38" width="0.1524" layer="91" />
<wire x1="83.82" y1="119.38" x2="83.82" y2="116.84" width="0.1524" layer="91" />
<wire x1="83.82" y1="116.84" x2="83.82" y2="104.14" width="0.1524" layer="91" />
<wire x1="83.82" y1="88.9" x2="83.82" y2="104.14" width="0.1524" layer="91" />
<pinref part="R5" gate="G$1" pin="2" />
<wire x1="83.82" y1="104.14" x2="86.36" y2="104.14" width="0.1524" layer="91" />
<pinref part="R4" gate="G$1" pin="2" />
<wire x1="86.36" y1="88.9" x2="83.82" y2="88.9" width="0.1524" layer="91" />
<pinref part="R3" gate="G$1" pin="2" />
<wire x1="86.36" y1="119.38" x2="83.82" y2="119.38" width="0.1524" layer="91" />
<wire x1="68.58" y1="116.84" x2="83.82" y2="116.84" width="0.1524" layer="91" />
<junction x="68.58" y="116.84" />
<junction x="83.82" y="116.84" />
<junction x="83.82" y="119.38" />
<junction x="83.82" y="104.14" />
</segment>
</net>
<net name="N$25" class="0">
<segment>
<pinref part="U2" gate="A" pin="-IN" />
<pinref part="R2" gate="G$1" pin="1" />
<wire x1="99.06" y1="142.24" x2="96.52" y2="142.24" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$26" class="0">
<segment>
<pinref part="U2" gate="D" pin="-IN" />
<pinref part="R3" gate="G$1" pin="1" />
<wire x1="99.06" y1="119.38" x2="96.52" y2="119.38" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$30" class="0">
<segment>
<pinref part="U2" gate="C" pin="-IN" />
<pinref part="R4" gate="G$1" pin="1" />
<wire x1="99.06" y1="88.9" x2="96.52" y2="88.9" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$31" class="0">
<segment>
<pinref part="U2" gate="B" pin="-IN" />
<pinref part="R5" gate="G$1" pin="1" />
<wire x1="99.06" y1="104.14" x2="96.52" y2="104.14" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$32" class="0">
<segment>
<pinref part="U2" gate="A" pin="OUT" />
<wire x1="114.3" y1="144.78" x2="129.54" y2="144.78" width="0.1524" layer="91" />
<pinref part="R7" gate="G$1" pin="1" />
<wire x1="129.54" y1="147.32" x2="129.54" y2="144.78" width="0.1524" layer="91" />
<junction x="129.54" y="144.78" />
<wire x1="129.54" y1="144.78" x2="144.78" y2="144.78" width="0.1524" layer="91" />
<wire x1="144.78" y1="144.78" x2="144.78" y2="134.62" width="0.1524" layer="91" />
<pinref part="J3" gate="G$1" pin="3" />
<wire x1="144.78" y1="134.62" x2="152.4" y2="134.62" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$34" class="0">
<segment>
<pinref part="U2" gate="C" pin="OUT" />
<pinref part="R9" gate="G$1" pin="1" />
<wire x1="114.3" y1="91.44" x2="134.62" y2="91.44" width="0.1524" layer="91" />
<wire x1="134.62" y1="91.44" x2="134.62" y2="124.46" width="0.1524" layer="91" />
<junction x="134.62" y="91.44" />
<pinref part="U5" gate="B" pin="A" />
<wire x1="134.62" y1="91.44" x2="162.56" y2="91.44" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$35" class="0">
<segment>
<pinref part="U2" gate="B" pin="OUT" />
<wire x1="114.3" y1="106.68" x2="127" y2="106.68" width="0.1524" layer="91" />
<wire x1="127" y1="106.68" x2="127" y2="124.46" width="0.1524" layer="91" />
<pinref part="R10" gate="G$1" pin="1" />
<pinref part="U5" gate="A" pin="B" />
<wire x1="127" y1="106.68" x2="142.24" y2="106.68" width="0.1524" layer="91" />
<junction x="127" y="106.68" />
</segment>
</net>
<net name="N$37" class="0">
<segment>
<pinref part="R11" gate="G$1" pin="1" />
<pinref part="R12" gate="G$1" pin="2" />
<pinref part="D1" gate="G$1" pin="C" />
<wire x1="45.72" y1="73.66" x2="45.72" y2="78.74" width="0.1524" layer="91" />
<junction x="45.72" y="78.74" />
</segment>
</net>
<net name="N$38" class="0">
<segment>
<pinref part="R13" gate="G$1" pin="1" />
<pinref part="R14" gate="G$1" pin="2" />
<pinref part="D2" gate="G$1" pin="C" />
<wire x1="45.72" y1="48.26" x2="45.72" y2="53.34" width="0.1524" layer="91" />
<junction x="45.72" y="53.34" />
</segment>
</net>
<net name="N$39" class="0">
<segment>
<pinref part="R15" gate="G$1" pin="1" />
<pinref part="R16" gate="G$1" pin="2" />
<pinref part="D3" gate="G$1" pin="C" />
<wire x1="45.72" y1="22.86" x2="45.72" y2="27.94" width="0.1524" layer="91" />
<junction x="45.72" y="27.94" />
</segment>
</net>
<net name="N$40" class="0">
<segment>
<pinref part="R17" gate="G$1" pin="1" />
<pinref part="R18" gate="G$1" pin="2" />
<pinref part="D4" gate="G$1" pin="C" />
<wire x1="45.72" y1="-2.54" x2="45.72" y2="2.54" width="0.1524" layer="91" />
<junction x="45.72" y="2.54" />
</segment>
</net>
<net name="N$41" class="0">
<segment>
<pinref part="DECAY_CV" gate="G$1" pin="5" />
<pinref part="R17" gate="G$1" pin="2" />
<wire x1="33.02" y1="2.54" x2="35.56" y2="2.54" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$42" class="0">
<segment>
<pinref part="CUTOFF_CV" gate="G$1" pin="5" />
<pinref part="R15" gate="G$1" pin="2" />
<wire x1="33.02" y1="27.94" x2="35.56" y2="27.94" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$43" class="0">
<segment>
<pinref part="ACCENT_CV" gate="G$1" pin="5" />
<pinref part="R13" gate="G$1" pin="2" />
<wire x1="33.02" y1="53.34" x2="35.56" y2="53.34" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$44" class="0">
<segment>
<pinref part="ENVMOD_CV" gate="G$1" pin="5" />
<pinref part="R11" gate="G$1" pin="2" />
<wire x1="33.02" y1="78.74" x2="35.56" y2="78.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$36" class="0">
<segment>
<pinref part="VCF_IN" gate="G$1" pin="5" />
<pinref part="R19" gate="G$1" pin="2" />
<wire x1="170.18" y1="162.56" x2="175.26" y2="162.56" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$45" class="0">
<segment>
<pinref part="R19" gate="G$1" pin="1" />
<pinref part="R21" gate="G$1" pin="1" />
<wire x1="185.42" y1="162.56" x2="190.5" y2="162.56" width="0.1524" layer="91" />
<wire x1="190.5" y1="162.56" x2="195.58" y2="162.56" width="0.1524" layer="91" />
<pinref part="R20" gate="G$1" pin="1" />
<wire x1="190.5" y1="160.02" x2="190.5" y2="162.56" width="0.1524" layer="91" />
<junction x="190.5" y="162.56" />
</segment>
</net>
<net name="N$46" class="0">
<segment>
<pinref part="R21" gate="G$1" pin="2" />
<wire x1="205.74" y1="162.56" x2="208.28" y2="162.56" width="0.1524" layer="91" />
<pinref part="C7" gate="G$1" pin="-" />
</segment>
</net>
<net name="N$47" class="0">
<segment>
<pinref part="R22" gate="G$1" pin="1" />
<wire x1="185.42" y1="182.88" x2="187.96" y2="182.88" width="0.1524" layer="91" />
<pinref part="C5" gate="G$1" pin="+" />
</segment>
</net>
<net name="N$48" class="0">
<segment>
<pinref part="R23" gate="G$1" pin="2" />
<wire x1="185.42" y1="172.72" x2="187.96" y2="172.72" width="0.1524" layer="91" />
<pinref part="C6" gate="G$1" pin="+" />
</segment>
</net>
<net name="N$49" class="0">
<segment>
<pinref part="S1" gate="G$1" pin="P$2" />
<wire x1="195.58" y1="172.72" x2="200.66" y2="172.72" width="0.1524" layer="91" />
<pinref part="C6" gate="G$1" pin="-" />
</segment>
</net>
<net name="N$50" class="0">
<segment>
<wire x1="195.58" y1="182.88" x2="198.12" y2="182.88" width="0.1524" layer="91" />
<wire x1="198.12" y1="182.88" x2="198.12" y2="180.34" width="0.1524" layer="91" />
<pinref part="S1" gate="G$1" pin="P$1" />
<wire x1="198.12" y1="180.34" x2="200.66" y2="180.34" width="0.1524" layer="91" />
<pinref part="C5" gate="G$1" pin="-" />
</segment>
</net>
<net name="N$51" class="0">
<segment>
<wire x1="172.72" y1="175.26" x2="172.72" y2="172.72" width="0.1524" layer="91" />
<pinref part="R23" gate="G$1" pin="1" />
<wire x1="172.72" y1="172.72" x2="175.26" y2="172.72" width="0.1524" layer="91" />
<pinref part="J6" gate="G$1" pin="3" />
<wire x1="165.1" y1="175.26" x2="172.72" y2="175.26" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$52" class="0">
<segment>
<wire x1="172.72" y1="180.34" x2="172.72" y2="182.88" width="0.1524" layer="91" />
<pinref part="R22" gate="G$1" pin="2" />
<wire x1="172.72" y1="182.88" x2="175.26" y2="182.88" width="0.1524" layer="91" />
<pinref part="J6" gate="G$1" pin="1" />
<wire x1="165.1" y1="180.34" x2="172.72" y2="180.34" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$54" class="0">
<segment>
<pinref part="S1" gate="G$1" pin="P$4" />
<wire x1="210.82" y1="177.8" x2="213.36" y2="177.8" width="0.1524" layer="91" />
<wire x1="213.36" y1="177.8" x2="213.36" y2="175.26" width="0.1524" layer="91" />
<pinref part="S1" gate="G$1" pin="P$5" />
<wire x1="213.36" y1="175.26" x2="210.82" y2="175.26" width="0.1524" layer="91" />
<pinref part="S2" gate="G$1" pin="P$2" />
<wire x1="213.36" y1="175.26" x2="220.98" y2="175.26" width="0.1524" layer="91" />
<junction x="213.36" y="175.26" />
</segment>
</net>
<net name="N$53" class="0">
<segment>
<wire x1="215.9" y1="162.56" x2="218.44" y2="162.56" width="0.1524" layer="91" />
<wire x1="218.44" y1="162.56" x2="218.44" y2="167.64" width="0.1524" layer="91" />
<pinref part="S2" gate="G$1" pin="P$1" />
<wire x1="218.44" y1="167.64" x2="220.98" y2="167.64" width="0.1524" layer="91" />
<pinref part="C7" gate="G$1" pin="+" />
</segment>
</net>
<net name="N$55" class="0">
<segment>
<pinref part="S2" gate="G$1" pin="P$5" />
<wire x1="231.14" y1="172.72" x2="233.68" y2="172.72" width="0.1524" layer="91" />
<wire x1="233.68" y1="172.72" x2="233.68" y2="170.18" width="0.1524" layer="91" />
<pinref part="S2" gate="G$1" pin="P$4" />
<wire x1="233.68" y1="170.18" x2="231.14" y2="170.18" width="0.1524" layer="91" />
<wire x1="233.68" y1="170.18" x2="238.76" y2="170.18" width="0.1524" layer="91" />
<junction x="233.68" y="170.18" />
<pinref part="J8" gate="G$1" pin="2" />
</segment>
</net>
<net name="V-" class="0">
<segment>
<pinref part="-12V" gate="1" pin="V-" />
<wire x1="307.34" y1="45.72" x2="307.34" y2="43.18" width="0.1524" layer="91" />
<wire x1="307.34" y1="43.18" x2="307.34" y2="40.64" width="0.1524" layer="91" />
<pinref part="C9" gate="G$1" pin="2" />
<wire x1="307.34" y1="43.18" x2="312.42" y2="43.18" width="0.1524" layer="91" />
<junction x="307.34" y="43.18" />
<pinref part="U1" gate="G$3" pin="GND" />
</segment>
<segment>
<pinref part="C12" gate="G$1" pin="-" />
<pinref part="-12V1" gate="1" pin="V-" />
<wire x1="215.9" y1="5.08" x2="215.9" y2="2.54" width="0.1524" layer="91" />
</segment>
<segment>
<pinref part="J0" gate="G$1" pin="1" />
<pinref part="J0" gate="G$1" pin="2" />
<wire x1="246.38" y1="58.42" x2="261.62" y2="58.42" width="0.1524" layer="91" />
<wire x1="246.38" y1="58.42" x2="236.22" y2="58.42" width="0.1524" layer="91" />
<wire x1="236.22" y1="58.42" x2="236.22" y2="55.88" width="0.1524" layer="91" />
<pinref part="-12V2" gate="1" pin="V-" />
<junction x="246.38" y="58.42" />
</segment>
</net>
<net name="N$59" class="0">
<segment>
<pinref part="VCF_OUT" gate="G$1" pin="5" />
<pinref part="R24" gate="G$1" pin="2" />
<wire x1="289.56" y1="142.24" x2="287.02" y2="142.24" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$61" class="0">
<segment>
<wire x1="256.54" y1="139.7" x2="254" y2="139.7" width="0.1524" layer="91" />
<pinref part="R25" gate="G$1" pin="2" />
<wire x1="254" y1="139.7" x2="254" y2="132.08" width="0.1524" layer="91" />
<wire x1="254" y1="132.08" x2="259.08" y2="132.08" width="0.1524" layer="91" />
<pinref part="R26" gate="G$1" pin="2" />
<wire x1="251.46" y1="132.08" x2="254" y2="132.08" width="0.1524" layer="91" />
<junction x="254" y="132.08" />
<pinref part="U1" gate="A" pin="-IN" />
<wire x1="254" y1="132.08" x2="254" y2="121.92" width="0.1524" layer="91" />
<pinref part="C17" gate="G$1" pin="1" />
<wire x1="254" y1="121.92" x2="261.62" y2="121.92" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$63" class="0">
<segment>
<wire x1="261.62" y1="152.4" x2="254" y2="152.4" width="0.1524" layer="91" />
<pinref part="U1" gate="A" pin="+IN" />
<wire x1="256.54" y1="144.78" x2="254" y2="144.78" width="0.1524" layer="91" />
<wire x1="254" y1="144.78" x2="254" y2="152.4" width="0.1524" layer="91" />
<pinref part="R34" gate="G$1" pin="2" />
<wire x1="261.62" y1="157.48" x2="261.62" y2="152.4" width="0.1524" layer="91" />
<pinref part="R30" gate="G$1" pin="2" />
<wire x1="254" y1="157.48" x2="254" y2="152.4" width="0.1524" layer="91" />
<junction x="254" y="152.4" />
</segment>
</net>
<net name="N$60" class="0">
<segment>
<pinref part="R27" gate="G$1" pin="2" />
<pinref part="VCA_OUT" gate="G$1" pin="5" />
<wire x1="287.02" y1="99.06" x2="289.56" y2="99.06" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$62" class="0">
<segment>
<pinref part="R28" gate="G$1" pin="1" />
<wire x1="256.54" y1="96.52" x2="256.54" y2="88.9" width="0.1524" layer="91" />
<wire x1="256.54" y1="88.9" x2="259.08" y2="88.9" width="0.1524" layer="91" />
<pinref part="R29" gate="G$1" pin="2" />
<wire x1="254" y1="88.9" x2="256.54" y2="88.9" width="0.1524" layer="91" />
<junction x="256.54" y="88.9" />
<pinref part="U1" gate="B" pin="-IN" />
<wire x1="256.54" y1="88.9" x2="256.54" y2="78.74" width="0.1524" layer="91" />
<pinref part="C16" gate="G$1" pin="1" />
<wire x1="256.54" y1="78.74" x2="261.62" y2="78.74" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$64" class="0">
<segment>
<wire x1="238.76" y1="101.6" x2="256.54" y2="101.6" width="0.1524" layer="91" />
<pinref part="J7" gate="G$1" pin="1" />
<pinref part="U1" gate="B" pin="+IN" />
</segment>
</net>
<net name="N$66" class="0">
<segment>
<pinref part="GATE_IN" gate="G$1" pin="5" />
<pinref part="R31" gate="G$1" pin="2" />
<wire x1="106.68" y1="30.48" x2="111.76" y2="30.48" width="0.1524" layer="91" />
<wire x1="111.76" y1="30.48" x2="114.3" y2="30.48" width="0.1524" layer="91" />
<pinref part="R43" gate="G$1" pin="1" />
<wire x1="111.76" y1="30.48" x2="111.76" y2="27.94" width="0.1524" layer="91" />
<junction x="111.76" y="30.48" />
</segment>
</net>
<net name="N$67" class="0">
<segment>
<pinref part="R31" gate="G$1" pin="1" />
<pinref part="U4" gate="A" pin="IN" />
<wire x1="127" y1="30.48" x2="124.46" y2="30.48" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$68" class="0">
<segment>
<pinref part="ACCENT_IN" gate="G$1" pin="5" />
<pinref part="R32" gate="G$1" pin="2" />
<wire x1="106.68" y1="76.2" x2="109.22" y2="76.2" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$69" class="0">
<segment>
<pinref part="R32" gate="G$1" pin="1" />
<pinref part="U4" gate="C" pin="IN" />
<wire x1="119.38" y1="76.2" x2="121.92" y2="76.2" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$70" class="0">
<segment>
<pinref part="SLIDE_IN" gate="G$1" pin="5" />
<pinref part="R33" gate="G$1" pin="2" />
<wire x1="106.68" y1="53.34" x2="109.22" y2="53.34" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$71" class="0">
<segment>
<pinref part="R33" gate="G$1" pin="1" />
<pinref part="U4" gate="F" pin="IN" />
<wire x1="119.38" y1="53.34" x2="121.92" y2="53.34" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$56" class="0">
<segment>
<pinref part="U4" gate="F" pin="OUT" />
<pinref part="U4" gate="E" pin="IN" />
<wire x1="137.16" y1="53.34" x2="139.7" y2="53.34" width="0.1524" layer="91" />
<wire x1="139.7" y1="53.34" x2="142.24" y2="53.34" width="0.1524" layer="91" />
<wire x1="139.7" y1="53.34" x2="139.7" y2="66.04" width="0.1524" layer="91" />
<wire x1="139.7" y1="66.04" x2="165.1" y2="66.04" width="0.1524" layer="91" />
<pinref part="J2" gate="G$1" pin="2" />
<wire x1="165.1" y1="66.04" x2="165.1" y2="76.2" width="0.1524" layer="91" />
<wire x1="165.1" y1="76.2" x2="208.28" y2="76.2" width="0.1524" layer="91" />
<junction x="139.7" y="53.34" />
</segment>
</net>
<net name="N$72" class="0">
<segment>
<pinref part="U4" gate="A" pin="OUT" />
<pinref part="U4" gate="B" pin="IN" />
<wire x1="142.24" y1="30.48" x2="144.78" y2="30.48" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$73" class="0">
<segment>
<pinref part="U4" gate="C" pin="OUT" />
<pinref part="U4" gate="D" pin="IN" />
<wire x1="137.16" y1="76.2" x2="139.7" y2="76.2" width="0.1524" layer="91" />
<wire x1="139.7" y1="76.2" x2="142.24" y2="76.2" width="0.1524" layer="91" />
<wire x1="139.7" y1="76.2" x2="139.7" y2="101.6" width="0.1524" layer="91" />
<pinref part="U5" gate="A" pin="A" />
<wire x1="139.7" y1="101.6" x2="142.24" y2="101.6" width="0.1524" layer="91" />
<junction x="139.7" y="76.2" />
</segment>
</net>
<net name="N$74" class="0">
<segment>
<pinref part="U4" gate="D" pin="OUT" />
<wire x1="157.48" y1="76.2" x2="160.02" y2="76.2" width="0.1524" layer="91" />
<wire x1="160.02" y1="76.2" x2="160.02" y2="86.36" width="0.1524" layer="91" />
<pinref part="U5" gate="B" pin="B" />
<wire x1="160.02" y1="86.36" x2="162.56" y2="86.36" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$75" class="0">
<segment>
<pinref part="U5" gate="B" pin="Y" />
<wire x1="177.8" y1="88.9" x2="180.34" y2="88.9" width="0.1524" layer="91" />
<wire x1="180.34" y1="88.9" x2="180.34" y2="91.44" width="0.1524" layer="91" />
<pinref part="U5" gate="C" pin="A" />
<wire x1="180.34" y1="91.44" x2="182.88" y2="91.44" width="0.1524" layer="91" />
<wire x1="180.34" y1="88.9" x2="180.34" y2="86.36" width="0.1524" layer="91" />
<pinref part="U5" gate="C" pin="B" />
<wire x1="180.34" y1="86.36" x2="182.88" y2="86.36" width="0.1524" layer="91" />
<junction x="180.34" y="88.9" />
</segment>
</net>
<net name="N$76" class="0">
<segment>
<pinref part="U4" gate="E" pin="OUT" />
<wire x1="157.48" y1="53.34" x2="167.64" y2="53.34" width="0.1524" layer="91" />
<wire x1="167.64" y1="53.34" x2="167.64" y2="78.74" width="0.1524" layer="91" />
<wire x1="167.64" y1="78.74" x2="208.28" y2="78.74" width="0.1524" layer="91" />
<pinref part="J2" gate="G$1" pin="1" />
</segment>
</net>
<net name="N$77" class="0">
<segment>
<pinref part="U5" gate="A" pin="Y" />
<wire x1="157.48" y1="104.14" x2="203.2" y2="104.14" width="0.1524" layer="91" />
<wire x1="203.2" y1="104.14" x2="203.2" y2="68.58" width="0.1524" layer="91" />
<pinref part="J2" gate="G$1" pin="5" />
<wire x1="203.2" y1="68.58" x2="208.28" y2="68.58" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$78" class="0">
<segment>
<pinref part="U5" gate="C" pin="Y" />
<wire x1="198.12" y1="88.9" x2="200.66" y2="88.9" width="0.1524" layer="91" />
<wire x1="200.66" y1="88.9" x2="200.66" y2="66.04" width="0.1524" layer="91" />
<pinref part="J2" gate="G$1" pin="6" />
<wire x1="200.66" y1="66.04" x2="208.28" y2="66.04" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$33" class="0">
<segment>
<pinref part="J3" gate="G$1" pin="2" />
<wire x1="152.4" y1="132.08" x2="144.78" y2="132.08" width="0.1524" layer="91" />
<wire x1="144.78" y1="132.08" x2="144.78" y2="121.92" width="0.1524" layer="91" />
<pinref part="U2" gate="D" pin="OUT" />
<pinref part="R8" gate="G$1" pin="1" />
<wire x1="114.3" y1="121.92" x2="119.38" y2="121.92" width="0.1524" layer="91" />
<wire x1="119.38" y1="121.92" x2="119.38" y2="124.46" width="0.1524" layer="91" />
<junction x="119.38" y="121.92" />
<wire x1="119.38" y1="121.92" x2="144.78" y2="121.92" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$84" class="0">
<segment>
<pinref part="CV_IN" gate="G$1" pin="5" />
<pinref part="J1" gate="G$1" pin="5" />
<wire x1="106.68" y1="7.62" x2="172.72" y2="7.62" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$85" class="0">
<segment>
<pinref part="U4" gate="B" pin="OUT" />
<wire x1="160.02" y1="30.48" x2="162.56" y2="30.48" width="0.1524" layer="91" />
<wire x1="162.56" y1="30.48" x2="162.56" y2="5.08" width="0.1524" layer="91" />
<pinref part="J1" gate="G$1" pin="6" />
<wire x1="162.56" y1="5.08" x2="172.72" y2="5.08" width="0.1524" layer="91" />
</segment>
</net>
<net name="N$79" class="0">
<segment>
<pinref part="U2" gate="C" pin="+IN" />
<wire x1="99.06" y1="93.98" x2="81.28" y2="93.98" width="0.1524" layer="91" />
<pinref part="R40" gate="G$1" pin="1" />
<pinref part="R14" gate="G$1" pin="1" />
<wire x1="55.88" y1="53.34" x2="58.42" y2="53.34" width="0.1524" layer="91" />
<wire x1="58.42" y1="53.34" x2="66.04" y2="53.34" width="0.1524" layer="91" />
<junction x="58.42" y="53.34" />
<wire x1="58.42" y1="53.34" x2="58.42" y2="50.8" width="0.1524" layer="91" />
<pinref part="R36" gate="G$1" pin="1" />
<wire x1="81.28" y1="53.34" x2="81.28" y2="93.98" width="0.1524" layer="91" />
<wire x1="81.28" y1="53.34" x2="66.04" y2="53.34" width="0.1524" layer="91" />
<junction x="66.04" y="53.34" />
</segment>
</net>
<net name="N$81" class="0">
<segment>
<pinref part="R16" gate="G$1" pin="1" />
<pinref part="R37" gate="G$1" pin="1" />
<wire x1="55.88" y1="27.94" x2="58.42" y2="27.94" width="0.1524" layer="91" />
<wire x1="58.42" y1="27.94" x2="58.42" y2="25.4" width="0.1524" layer="91" />
<wire x1="58.42" y1="27.94" x2="66.04" y2="27.94" width="0.1524" layer="91" />
<wire x1="66.04" y1="27.94" x2="76.2" y2="27.94" width="0.1524" layer="91" />
<wire x1="76.2" y1="27.94" x2="76.2" y2="124.46" width="0.1524" layer="91" />
<pinref part="U2" gate="D" pin="+IN" />
<wire x1="76.2" y1="124.46" x2="99.06" y2="124.46" width="0.1524" layer="91" />
<pinref part="R41" gate="G$1" pin="1" />
<junction x="66.04" y="27.94" />
<junction x="58.42" y="27.94" />
</segment>
</net>
<net name="N$82" class="0">
<segment>
<pinref part="R18" gate="G$1" pin="1" />
<pinref part="R38" gate="G$1" pin="1" />
<wire x1="55.88" y1="2.54" x2="58.42" y2="2.54" width="0.1524" layer="91" />
<wire x1="58.42" y1="2.54" x2="58.42" y2="0" width="0.1524" layer="91" />
<wire x1="58.42" y1="2.54" x2="66.04" y2="2.54" width="0.1524" layer="91" />
<wire x1="66.04" y1="2.54" x2="78.74" y2="2.54" width="0.1524" layer="91" />
<wire x1="78.74" y1="2.54" x2="78.74" y2="109.22" width="0.1524" layer="91" />
<pinref part="U2" gate="B" pin="+IN" />
<wire x1="78.74" y1="109.22" x2="99.06" y2="109.22" width="0.1524" layer="91" />
<pinref part="R42" gate="G$1" pin="1" />
<junction x="66.04" y="2.54" />
<junction x="58.42" y="2.54" />
</segment>
</net>
<net name="N$65" class="0">
<segment>
<pinref part="R39" gate="G$1" pin="1" />
<pinref part="R12" gate="G$1" pin="1" />
<wire x1="55.88" y1="78.74" x2="58.42" y2="78.74" width="0.1524" layer="91" />
<wire x1="58.42" y1="78.74" x2="66.04" y2="78.74" width="0.1524" layer="91" />
<junction x="58.42" y="78.74" />
<wire x1="58.42" y1="78.74" x2="58.42" y2="76.2" width="0.1524" layer="91" />
<pinref part="R35" gate="G$1" pin="1" />
<wire x1="73.66" y1="78.74" x2="73.66" y2="147.32" width="0.1524" layer="91" />
<wire x1="73.66" y1="147.32" x2="99.06" y2="147.32" width="0.1524" layer="91" />
<pinref part="U2" gate="A" pin="+IN" />
<wire x1="66.04" y1="78.74" x2="73.66" y2="78.74" width="0.1524" layer="91" />
<junction x="66.04" y="78.74" />
</segment>
</net>
<net name="N$57" class="0">
<segment>
<pinref part="C16" gate="G$1" pin="2" />
<wire x1="269.24" y1="78.74" x2="274.32" y2="78.74" width="0.1524" layer="91" />
<pinref part="R27" gate="G$1" pin="1" />
<wire x1="271.78" y1="99.06" x2="274.32" y2="99.06" width="0.1524" layer="91" />
<wire x1="274.32" y1="99.06" x2="276.86" y2="99.06" width="0.1524" layer="91" />
<wire x1="274.32" y1="99.06" x2="274.32" y2="88.9" width="0.1524" layer="91" />
<wire x1="274.32" y1="88.9" x2="269.24" y2="88.9" width="0.1524" layer="91" />
<pinref part="R28" gate="G$1" pin="2" />
<junction x="274.32" y="99.06" />
<pinref part="U1" gate="B" pin="OUT" />
<wire x1="274.32" y1="78.74" x2="274.32" y2="88.9" width="0.1524" layer="91" />
<junction x="274.32" y="88.9" />
</segment>
</net>
<net name="N$58" class="0">
<segment>
<pinref part="C17" gate="G$1" pin="2" />
<wire x1="269.24" y1="121.92" x2="274.32" y2="121.92" width="0.1524" layer="91" />
<wire x1="274.32" y1="142.24" x2="276.86" y2="142.24" width="0.1524" layer="91" />
<pinref part="R24" gate="G$1" pin="1" />
<pinref part="R25" gate="G$1" pin="1" />
<wire x1="274.32" y1="142.24" x2="274.32" y2="132.08" width="0.1524" layer="91" />
<wire x1="274.32" y1="132.08" x2="269.24" y2="132.08" width="0.1524" layer="91" />
<pinref part="U1" gate="A" pin="OUT" />
<wire x1="271.78" y1="142.24" x2="274.32" y2="142.24" width="0.1524" layer="91" />
<junction x="274.32" y="142.24" />
<wire x1="274.32" y1="121.92" x2="274.32" y2="132.08" width="0.1524" layer="91" />
<junction x="274.32" y="132.08" />
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
</eagle>
