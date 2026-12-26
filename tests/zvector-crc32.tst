*Testcase zvector-crc32
*
*   CRC-32 (bit reflected) with vector instructions
*
*   # ------------------------------------------------------------
*   #  Complete CRC computation, using VGFM, VGFMA, VSRLB, VUPLL,
*   #  VLEI, VLVG and VLGV among others. A failing test ends in
*   #  disabled wait state BAD.
*   # ------------------------------------------------------------
*
mainsize    2
numcpu      1
sysclear
archlvl     z/Arch

loadcore    "$(testpath)/zvector-crc32.core"

runtest     1

*Done
