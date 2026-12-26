*Testcase zvector-basic
*
*   Basic tests of the vector facility instructions most used by
*   compilers and Java, each checked against a known result:
*
*   VA VACC VAC VACCC VCEQ VL VLR VST VLM VSTM VLGV VLL VN VGBM VFAE
*   VGM VREP VREPI VML VSUMQ VGFM VGFMA VUPLL VSTRC VFEE VSTL VSEL
*   VPKLS VSTRL VMSL VSLDB VSLD VSRD VSTRS VLEIB VLEIH VLEIF VLEIG
*
*   # ------------------------------------------------------------
*   #  This tests only the basic function of the instructions.
*   #  Exceptions are NOT tested. A failing test ends in disabled
*   #  wait state BAD.
*   # ------------------------------------------------------------
*
mainsize    2
numcpu      1
sysclear
archlvl     z/Arch

loadcore    "$(testpath)/zvector-basic.core"

runtest     1

*Done
