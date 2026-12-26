*Testcase TXF: no program interrupt from a transaction with a conflict
# CPU 0 keeps on adding one to fullword A and then storing the result into
# fullword B, in another cache line: at any moment, A is equal to B or B+1.
# CPU 1 fetches A and then B in a constrained transaction, and uses A-B
# (shifted) as an address.  B can only appear to be greater than A if A was
# changed after it was fetched, i.e. if there's a conflict: the transaction
# must then be aborted and retried, without any addressing exception.
numcpu 2
mainsize 2
sysclear
archlvl z/Arch
facility enable 073_TRANSACT_EXEC
facility enable 050_CONSTR_TRANSACT

r 1A0=00000001800000000000000000000440 # Restart new PSW
r 1D0=0002000180000000000000000000DEAD # Program new PSW
r 300=00020001800000000000000000000000 # Success PSW

r 440=EB000500002F  # LCTLG 0,0,X'500'    enable TXF
r 446=A7C81000      # LHI   12,X'1000'
r 44A=B2120510      # STAP  X'510'
r 44E=48100510      # LH    1,X'510'
r 452=1211          # LTR   1,1
r 454=A77400D6      # JNZ   READER
r 458=A7380001      # LHI   3,1
r 45C=AE030006      # SIGP  0,3,6         restart CPU 1
r 460=5890051C      # L     9,WCOUNT
r 464=5820C000      # L     2,A
r 468=A72A0001      # AHI   2,1
r 46C=5020C000      # ST    2,A
r 470=5020C200      # ST    2,B
r 474=A796FFF8      # JCT   9,*-16
r 478=B2B20300      # LPSWE

r 600=58900518      # READER: L 9,RCOUNT
r 604=E5610000FF00  # TBEGINC
r 60A=5820C000      # L     2,A
r 60E=16661666166616661666166616661666
r 61E=16661666166616661666166616661666 # 16 OR 6,6 to give CPU 0 some time
r 62E=5840C200      # L     4,B
r 632=1B24          # SR    2,4           zero or one, unless conflict
r 634=88200008      # SRL   2,8           zero, or 16M-1
r 638=58502000      # L     5,0(2)        the exception, if B > A
r 63C=B2F80000      # TEND
r 640=A796FFE2      # JCT   9,*-60
r 644=92010520      # MVI   X'520',1      reader finished
r 648=B2B20300      # LPSWE

r 500=00800000000000E0
r 518=00000064      # 100
r 51C=02000000      # 33,554,432

runtest 10

*Compare
r 520.1
*Want "Reader finished" 01
r 8C.4
*Want "No program interrupt" 00000000
*Done
