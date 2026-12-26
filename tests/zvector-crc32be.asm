         title 'zvector-crc32be: CRC-32 (big endian) with vector instructions'
*- zvector-crc32be ---------------------------------------------------
*
*   CRC-32 (big endian) with vector instructions
*
*   Polynomial X'04C11DB7'.
*   The bit order used by bzip2 and AAL5.
*
*   Each entry of table 'cases' is run and the result compared with
*   its expected value. On error the CPU stops in disabled wait
*   state BAD, with R2 = CRC computed and R9 -> failing entry.
*
*   No pre or post inversion is done: the CRC-32 usually reported
*   is the complement of the result with an initial value of -1.
*
*   Assembled with SATK's asma.py. 'yregs' is in yregs.mac.
*---------------------------------------------------------------------
         print off
         copy  'satk.mac'
         yregs
         archlvl mnote=NO
page0    asaload region=CODE
prevorg  equ   *
         org   page0+x'1a0'
         pswz  0,0,0,0,x'200',64  <sys>,<key>,<mwp>,<prg>,<addr>[,amode]
         org   prevorg
         asaipl ia=crctest
         print on

*- Housekeeping -------------------------------------------------------
         using crctest,r12
         using crctest+4096,r13
crctest  balr  r12,0                Get base addr+2
         lay   r12,-2(,r12)         Load base addr
         lay   r13,4096(,r12)       Load base addr++4096
         j     runtests
success  dwaitend load=YES          Normal completion
failure  dwait load=YES,code=BAD    Abnormal termination

*- Constant data ------------------------------------------------------
         ltorg
cr0vop   dc    0d'0',xl8'0000000000060000'    cr0afp+vop bits
initv    dc    xl8'000000008833794c',xl8'00000000e6228b11' # R1, R2
         dc    xl8'00000000c5b9cd4c',xl8'00000000e8a45605' # R3, R4
         dc    xl8'00000000f200aa66',xl8'0000000100000000' # R5, 1 << 32 x32
         dc    xl8'00000000490d678d',xl8'0000000000000001' # R6, 1
         dc    xl8'0000000104d101df',xl8'0000000000000000' # u
         dc    xl8'0000000104C11DB7',xl8'0000000000000000' # P(x)
*- Test cases ---------------------------------------------------------
*              initial     length  data       expected CRC
cases    ds    0f
         dc    x'FFFFFFFF',f'64',a(zeros),x'93394E51'
         dc    x'FFFFFFFF',f'512',a(zeros),x'E151AAB2'
         dc    x'00000000',f'64',a(zeros),x'00000000'
         dc    x'FFFFFFFF',f'64',a(pattern),x'BCBD08F5'
         dc    x'00000000',f'64',a(pattern),x'2F8446A4'
         dc    x'FFFFFFFF',f'80',a(pattern),x'BB116A4B'
         dc    x'00000000',f'80',a(pattern),x'23F651C5'
         dc    x'FFFFFFFF',f'112',a(pattern),x'4CE4784A'
         dc    x'00000000',f'112',a(pattern),x'0EAEFA6D'
         dc    x'FFFFFFFF',f'128',a(pattern),x'2F18B043'
         dc    x'00000000',f'128',a(pattern),x'69B85AFF'
         dc    x'FFFFFFFF',f'192',a(pattern),x'FAE132A3'
         dc    x'00000000',f'192',a(pattern),x'4A0E328D'
         dc    x'FFFFFFFF',f'208',a(pattern),x'2B9E6A02'
         dc    x'00000000',f'208',a(pattern),x'4910D107'
         dc    x'FFFFFFFF',f'512',a(pattern),x'D08D7AD9'
         dc    x'00000000',f'512',a(pattern),x'31DCD06B'
         dc    x'12345678',f'512',a(pattern),x'C6B610B3'
casesend equ   *
caselen  equ   16
zeros    dc    512x'00'
pattern  dc    x'000102030405060708090A0B0C0D0E0F'
         dc    x'101112131415161718191A1B1C1D1E1F'
         dc    x'202122232425262728292A2B2C2D2E2F'
         dc    x'303132333435363738393A3B3C3D3E3F'
         dc    x'404142434445464748494A4B4C4D4E4F'
         dc    x'505152535455565758595A5B5C5D5E5F'
         dc    x'606162636465666768696A6B6C6D6E6F'
         dc    x'707172737475767778797A7B7C7D7E7F'
         dc    x'808182838485868788898A8B8C8D8E8F'
         dc    x'909192939495969798999A9B9C9D9E9F'
         dc    x'A0A1A2A3A4A5A6A7A8A9AAABACADAEAF'
         dc    x'B0B1B2B3B4B5B6B7B8B9BABBBCBDBEBF'
         dc    x'C0C1C2C3C4C5C6C7C8C9CACBCCCDCECF'
         dc    x'D0D1D2D3D4D5D6D7D8D9DADBDCDDDEDF'
         dc    x'E0E1E2E3E4E5E6E7E8E9EAEBECEDEEEF'
         dc    x'F0F1F2F3F4F5F6F7F8F9FAFBFCFDFEFF'
         dc    x'000102030405060708090A0B0C0D0E0F'
         dc    x'101112131415161718191A1B1C1D1E1F'
         dc    x'202122232425262728292A2B2C2D2E2F'
         dc    x'303132333435363738393A3B3C3D3E3F'
         dc    x'404142434445464748494A4B4C4D4E4F'
         dc    x'505152535455565758595A5B5C5D5E5F'
         dc    x'606162636465666768696A6B6C6D6E6F'
         dc    x'707172737475767778797A7B7C7D7E7F'
         dc    x'808182838485868788898A8B8C8D8E8F'
         dc    x'909192939495969798999A9B9C9D9E9F'
         dc    x'A0A1A2A3A4A5A6A7A8A9AAABACADAEAF'
         dc    x'B0B1B2B3B4B5B6B7B8B9BABBBCBDBEBF'
         dc    x'C0C1C2C3C4C5C6C7C8C9CACBCCCDCECF'
         dc    x'D0D1D2D3D4D5D6D7D8D9DADBDCDDDEDF'
         dc    x'E0E1E2E3E4E5E6E7E8E9EAEBECEDEEEF'
         dc    x'F0F1F2F3F4F5F6F7F8F9FAFBFCFDFEFF'
*- Run the tests ------------------------------------------------------
runtests ds    0h
         lctlg cr0,cr0,cr0vop       Enable vector+afp
         larl  r9,cases             R9 -> first test case
nextcase ds    0h
         l     r2,0(,r9)            Initial CRC
         l     r4,4(,r9)            Length
         llgf  r3,8(,r9)            R3 -> data
* Load CRC-32 constants into multiple vector registers.
         vlm   v9,v14,initv
* Load the initial CRC value into the leftmost word of V0.
         VZERO v0
         VLVGF v0,r2,0
* Load a 64-byte data chunk and XOR with CRC
         VLM   v1,v4,0(r3)    /* 64-bytes into V1..V4 */
         VX    v1,v0,v1       /* V1 ^= CRC */
         AGHI  r3,64          /* BUF = BUF + 64 */
         AGHI  r4,-64         /* LEN = LEN - 64 */
* Check remaining buffer size and jump to proper folding method. */
         cghi  r4,64
         jl    less
* Load the next 64-byte data chunk into V5 to V8 */
loop     VLM    v5,v8,0(r3)
         VGFMAG v1,v9,v1,v5
         VGFMAG v2,v9,v2,v6
         VGFMAG v3,v9,v3,v7
         VGFMAG v4,v9,v4,v8
         AGHI   r3,64          /* BUF = BUF + 64 */
         AGHI   r4,-64         /* LEN = LEN - 64 */
         cghi   r4,64
         jnl    loop
* Fold V1 to V4 into a single 128-bit value in V1. */
less     VGFMAG v1,v10,v1,v2
         VGFMAG v1,v10,v1,v3
         VGFMAG v1,v10,v1,v4
* Check whether to continue with 64-bit folding. */
         cghi  r4,16
         jl    final
loop16   VL    v2,0(r3)            /* Load next data chunk */
         VGFMAG v1,v10,v1,v2       /* Fold next data chunk */
         AGHI   r3,16          /* BUF = BUF + 16 */
         AGHI   r4,-16         /* LEN = LEN - 16 */
         cghi   r4,16
         jnl    loop16
final    VGFMG  v1,v11,v1
         VGFMG  v1,v12,v1
         VUPLLF v2,v1
         VGFMG  v2,v13,v2
         VUPLLF v2,v2
         VGFMAG v2,v14,v2,v1
         VLGVF  r2,v2,3
*- Check the result ---------------------------------------------------
         cl    r2,12(,r9)           CRC as expected?
         jne   failure              No, error
         aghi  r9,caselen           R9 -> next test case
         larl  r10,casesend
         cgr   r9,r10               All done?
         jl    nextcase             No, continue
         j     success
*---------------------------------------------------------------------
         end
