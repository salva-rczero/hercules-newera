*Testcase feat84
*
*   Miscellaneous-instruction-extensions facility 4: CLZG, CTZG, LXAF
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

loadcore    "$(testpath)/feat84.core"

runtest     1

*Done
