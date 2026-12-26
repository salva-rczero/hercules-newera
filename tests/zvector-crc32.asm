         title 'zvector-crc32: CRC-32 (bit reflected) with vector instructions'
*- zvector-crc32 -----------------------------------------------------
*
*   CRC-32 (bit reflected) with vector instructions
*
*   Polynomial X'EDB88320' (reflected X'04C11DB7').
*   The CRC-32 of zip, gzip and java.util.zip.CRC32.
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
initv    dc    xl16'0F0E0D0C0B0A09080706050403020100'
         dc    xl16'00000001C6E415960000000154442BD4'
         dc    xl16'00000000CCAA009E00000001751997D0'
         dc    xl16'00000000000000000000000163CD6124'
         dc    xl16'000000000000000000000001F7011641'
         dc    xl16'000000000000000000000001DB710641'
*- Test cases ---------------------------------------------------------
*              initial     length  data       expected CRC
cases    ds    0f
         dc    x'FFFFFFFF',f'64',a(zeros),x'8A729CC9'
         dc    x'FFFFFFFF',f'512',a(zeros),x'4D558A87'
         dc    x'00000000',f'64',a(zeros),x'00000000'
         dc    x'FFFFFFFF',f'64',a(pattern),x'EFF13173'
         dc    x'00000000',f'64',a(pattern),x'6583ADBA'
         dc    x'FFFFFFFF',f'80',a(pattern),x'35D93C1E'
         dc    x'00000000',f'80',a(pattern),x'4405DB07'
         dc    x'FFFFFFFF',f'112',a(pattern),x'C62F936B'
         dc    x'00000000',f'112',a(pattern),x'226EC129'
         dc    x'FFFFFFFF',f'128',a(pattern),x'DB9AF2A8'
         dc    x'00000000',f'128',a(pattern),x'E6CDF7CA'
         dc    x'FFFFFFFF',f'192',a(pattern),x'7789491F'
         dc    x'00000000',f'192',a(pattern),x'0389BE12'
         dc    x'FFFFFFFF',f'208',a(pattern),x'FD0E7090'
         dc    x'00000000',f'208',a(pattern),x'5DD301D6'
         dc    x'FFFFFFFF',f'512',a(pattern),x'E39ECA89'
         dc    x'00000000',f'512',a(pattern),x'AECB400E'
         dc    x'12345678',f'512',a(pattern),x'474C1C00'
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
         vlm   v9,v14,initv
         vgbm  v0,0
         vlvg  v0,r2,3,2
         vlm   v1,v4,0(r3)
         vperm v1,v1,v1,v9
         vperm v2,v2,v2,v9
         vperm v3,v3,v3,v9
         vperm v4,v4,v4,v9
         vx    v1,v0,v1
         ahi   r3,64
         ahi   r4,-64
         chi   r4,64
         jl    continue
more     vlm   v5,v8,0(r3)
         vperm v5,v5,v5,v9
         vperm v6,v6,v6,v9
         vperm v7,v7,v7,v9
         vperm v8,v8,v8,v9
         vgfma v1,v10,v1,v5,3
         vgfma v2,v10,v2,v6,3
         vgfma v3,v10,v3,v7,3
         vgfma v4,v10,v4,v8,3
         ahi   r3,64
         ahi   r4,-64
         chi   r4,64
         jnl   more
continue vgfma v1,v11,v1,v2,3
         vgfma v1,v11,v1,v3,3
         vgfma v1,v11,v1,v4,3
         chi   r4,16
         jl    finalize
next     vl    v2,0(r3)
         vperm v2,v2,v2,v9
         vgfma v1,v11,v1,v2,3
         ahi   r3,16
         ahi   r4,-16
         chi   r4,16
         jnl   next
finalize vleib v9,64,7
         vsrlb v0,v11,v9
         vleig v0,1,0
         vgfm  v1,v0,v1,3
         vleib v9,32,7
         vsrlb v2,v1,v9
         vupll v1,v1,2
         vgfma v1,v12,v1,v2,3
         vupll v2,v1,2
         vgfm  v2,v13,v2,3
         vupll v2,v2,2
         vgfma v2,v14,v2,v1,3
         vlgv  r2,v2,2,2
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
