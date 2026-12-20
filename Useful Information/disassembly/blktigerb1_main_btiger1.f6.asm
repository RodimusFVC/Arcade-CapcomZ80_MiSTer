0000: f3           di
0001: ed 56        im   1
0003: c3 4c 01     jp   $014C
0006: ff           rst  $38
0007: ff           rst  $38
0008: ff           rst  $38
0009: ff           rst  $38
000a: ff           rst  $38
000b: ff           rst  $38
000c: ff           rst  $38
000d: ff           rst  $38
000e: ff           rst  $38
000f: ff           rst  $38
0010: ff           rst  $38
0011: ff           rst  $38
0012: ff           rst  $38
0013: ff           rst  $38
0014: ff           rst  $38
0015: ff           rst  $38
0016: ff           rst  $38
0017: ff           rst  $38
0018: ff           rst  $38
0019: ff           rst  $38
001a: ff           rst  $38
001b: ff           rst  $38
001c: ff           rst  $38
001d: ff           rst  $38
001e: ff           rst  $38
001f: ff           rst  $38
0020: ff           rst  $38
0021: ff           rst  $38
0022: ff           rst  $38
0023: ff           rst  $38
0024: ff           rst  $38
0025: ff           rst  $38
0026: ff           rst  $38
0027: ff           rst  $38
0028: ff           rst  $38
0029: ff           rst  $38
002a: ff           rst  $38
002b: ff           rst  $38
002c: ff           rst  $38
002d: ff           rst  $38
002e: ff           rst  $38
002f: ff           rst  $38
0030: ff           rst  $38
0031: ff           rst  $38
0032: ff           rst  $38
0033: ff           rst  $38
0034: ff           rst  $38
0035: ff           rst  $38
0036: ff           rst  $38
0037: ff           rst  $38
0038: d9           exx
0039: 08           ex   af,af'
003a: dd e5        push ix
003c: dd 21 a0 e0  ld   ix,$E0A0
0040: 1e 40        ld   e,$40
0042: cd d0 01     call $01D0
0045: dd 21 a8 e0  ld   ix,$E0A8
0049: 1e 80        ld   e,$80
004b: cd d0 01     call $01D0
004e: dd e1        pop  ix
0050: db 00        in   a,($00)
0052: e6 08        and  $08
0054: ca af 00     jp   z,$00AF
0057: db 05        in   a,($05)
0059: e6 01        and  $01
005b: 28 fa        jr   z,$0057
005d: d3 06        out  ($06),a
005f: 00           nop
0060: 00           nop
0061: 00           nop
0062: 3a 31 e0     ld   a,($E031)
0065: d3 08        out  ($08),a
0067: 3a 30 e0     ld   a,($E030)
006a: d3 09        out  ($09),a
006c: 3a 33 e0     ld   a,($E033)
006f: d3 0a        out  ($0A),a
0071: 3a 32 e0     ld   a,($E032)
0074: d3 0b        out  ($0B),a
0076: 2a 62 e1     ld   hl,($E162)
0079: 7e           ld   a,(hl)
007a: d3 00        out  ($00),a
007c: fe ff        cp   $FF
007e: 28 0c        jr   z,$008C
0080: 36 ff        ld   (hl),$FF
0082: 2c           inc  l
0083: 7d           ld   a,l
0084: e6 0f        and  $0F
0086: f6 50        or   $50
0088: 6f           ld   l,a
0089: 22 62 e1     ld   ($E162),hl
008c: 21 03 e0     ld   hl,$E003
008f: 34           inc  (hl)
0090: af           xor  a
0091: 32 04 e0     ld   ($E004),a
0094: 3e 88        ld   a,$88
0096: 32 86 e8     ld   ($E886),a
0099: 21 80 e8     ld   hl,$E880
009c: 11 08 00     ld   de,$0008
009f: 06 10        ld   b,$10
00a1: cb 46        bit  0,(hl)
00a3: 28 07        jr   z,$00AC
00a5: 23           inc  hl
00a6: 35           dec  (hl)
00a7: 2b           dec  hl
00a8: 20 02        jr   nz,$00AC
00aa: 36 04        ld   (hl),$04
00ac: 19           add  hl,de
00ad: 10 f2        djnz $00A1
00af: 08           ex   af,af'
00b0: d9           exx
00b1: fb           ei
00b2: c9           ret
00b3: 31 80 e8     ld   sp,$E880
00b6: af           xor  a
00b7: 32 86 e8     ld   ($E886),a
00ba: 21 80 e8     ld   hl,$E880
00bd: 11 08 00     ld   de,$0008
00c0: 01 00 10     ld   bc,$1000
00c3: f3           di
00c4: 3a 86 e8     ld   a,($E886)
00c7: a7           and  a
00c8: 20 ec        jr   nz,$00B6
00ca: 7e           ld   a,(hl)
00cb: fe 04        cp   $04
00cd: 30 07        jr   nc,$00D6
00cf: fb           ei
00d0: 19           add  hl,de
00d1: 0c           inc  c
00d2: 10 ef        djnz $00C3
00d4: 18 e0        jr   $00B6
00d6: f3           di
00d7: 79           ld   a,c
00d8: 32 87 e8     ld   ($E887),a
00db: 7e           ld   a,(hl)
00dc: 36 02        ld   (hl),$02
00de: 23           inc  hl
00df: 36 00        ld   (hl),$00
00e1: 23           inc  hl
00e2: 5e           ld   e,(hl)
00e3: 23           inc  hl
00e4: 56           ld   d,(hl)
00e5: eb           ex   de,hl
00e6: fe 08        cp   $08
00e8: 20 01        jr   nz,$00EB
00ea: e9           jp   (hl)
00eb: f9           ld   sp,hl
00ec: f1           pop  af
00ed: c1           pop  bc
00ee: d1           pop  de
00ef: e1           pop  hl
00f0: fd e1        pop  iy
00f2: dd e1        pop  ix
00f4: fb           ei
00f5: c9           ret
00f6: f3           di
00f7: c5           push bc
00f8: d9           exx
00f9: cd 41 01     call $0141
00fc: 36 08        ld   (hl),$08
00fe: 23           inc  hl
00ff: 36 00        ld   (hl),$00
0101: 23           inc  hl
0102: c1           pop  bc
0103: 71           ld   (hl),c
0104: 23           inc  hl
0105: 70           ld   (hl),b
0106: c3 b0 00     jp   $00B0
0109: f3           di
010a: d9           exx
010b: cd 41 01     call $0141
010e: 36 00        ld   (hl),$00
0110: 23           inc  hl
0111: 36 00        ld   (hl),$00
0113: c3 b0 00     jp   $00B0
0116: f3           di
0117: dd e5        push ix
0119: fd e5        push iy
011b: e5           push hl
011c: d5           push de
011d: c5           push bc
011e: f5           push af
011f: f5           push af
0120: cd 3e 01     call $013E
0123: 36 01        ld   (hl),$01
0125: 23           inc  hl
0126: f1           pop  af
0127: 77           ld   (hl),a
0128: 23           inc  hl
0129: eb           ex   de,hl
012a: 21 00 00     ld   hl,$0000
012d: 39           add  hl,sp
012e: eb           ex   de,hl
012f: 73           ld   (hl),e
0130: 23           inc  hl
0131: 72           ld   (hl),d
0132: c3 b3 00     jp   $00B3
0135: f3           di
0136: cd 3e 01     call $013E
0139: 36 00        ld   (hl),$00
013b: c3 b3 00     jp   $00B3
013e: 3a 87 e8     ld   a,($E887)
0141: 21 80 e8     ld   hl,$E880
0144: 07           rlca
0145: 07           rlca
0146: 07           rlca
0147: 5f           ld   e,a
0148: 16 00        ld   d,$00
014a: 19           add  hl,de
014b: c9           ret
014c: 31 40 e7     ld   sp,$E740
014f: f3           di
0150: 21 00 e0     ld   hl,$E000
0153: 34           inc  (hl)
0154: 23           inc  hl
0155: 36 00        ld   (hl),$00
0157: 11 02 e0     ld   de,$E002
015a: 01 fe 1f     ld   bc,$1FFE
015d: ed b0        ldir
015f: dd 21 a0 e0  ld   ix,$E0A0
0163: db 03        in   a,($03)
0165: 2f           cpl
0166: e6 07        and  $07
0168: 07           rlca
0169: cd bf 01     call $01BF
016c: dd 21 a8 e0  ld   ix,$E0A8
0170: db 03        in   a,($03)
0172: 2f           cpl
0173: e6 38        and  $38
0175: 0f           rrca
0176: 0f           rrca
0177: cd bf 01     call $01BF
017a: 21 00 e1     ld   hl,$E100
017d: 22 40 e1     ld   ($E140),hl
0180: 22 42 e1     ld   ($E142),hl
0183: 11 01 e1     ld   de,$E101
0186: 01 3f 00     ld   bc,$003F
0189: 36 ff        ld   (hl),$FF
018b: ed b0        ldir
018d: 21 50 e1     ld   hl,$E150
0190: 22 62 e1     ld   ($E162),hl
0193: 22 60 e1     ld   ($E160),hl
0196: 11 51 e1     ld   de,$E151
0199: 01 0f 00     ld   bc,$000F
019c: 36 ff        ld   (hl),$FF
019e: ed b0        ldir
01a0: 21 c3 01     ld   hl,$01C3
01a3: 22 08 e0     ld   ($E008),hl
01a6: db 03        in   a,($03)
01a8: e6 80        and  $80
01aa: 20 08        jr   nz,$01B4
01ac: 3e 06        ld   a,$06
01ae: cd 4b 03     call $034B
01b1: c3 75 a8     jp   $A875
01b4: 3e 00        ld   a,$00
01b6: 01 45 08     ld   bc,$0845
01b9: cd f6 00     call $00F6
01bc: c3 b3 00     jp   $00B3
01bf: 4f           ld   c,a
01c0: 06 00        ld   b,$00
01c2: 21 f4 01     ld   hl,$01F4
01c5: 09           add  hl,bc
01c6: 7e           ld   a,(hl)
01c7: dd 77 04     ld   (ix+$04),a
01ca: 23           inc  hl
01cb: 7e           ld   a,(hl)
01cc: dd 77 05     ld   (ix+$05),a
01cf: c9           ret
01d0: db 00        in   a,($00)
01d2: a3           and  e
01d3: 28 15        jr   z,$01EA
01d5: dd 7e 00     ld   a,(ix+$00)
01d8: a7           and  a
01d9: c8           ret  z
01da: fe 64        cp   $64
01dc: 28 07        jr   z,$01E5
01de: fe 02        cp   $02
01e0: 38 03        jr   c,$01E5
01e2: dd 34 01     inc  (ix+$01)
01e5: dd 36 00 00  ld   (ix+$00),$00
01e9: c9           ret
01ea: dd 7e 00     ld   a,(ix+$00)
01ed: fe 64        cp   $64
01ef: c8           ret  z
01f0: dd 34 00     inc  (ix+$00)
01f3: c9           ret
01f4: 01 01 02     ld   bc,$0201
01f7: 01 03 01     ld   bc,$0103
01fa: 04           inc  b
01fb: 01 05 01     ld   bc,$0105
01fe: 01 02 01     ld   bc,$0102
0201: 03           inc  bc
0202: 01 04 ff     ld   bc,$FF04
0205: ff           rst  $38
0206: ff           rst  $38
0207: ff           rst  $38
0208: ff           rst  $38
0209: ff           rst  $38
020a: ff           rst  $38
020b: ff           rst  $38
020c: ff           rst  $38
020d: ff           rst  $38
020e: ff           rst  $38
020f: ff           rst  $38
0210: ff           rst  $38
0211: ff           rst  $38
0212: ff           rst  $38
0213: ff           rst  $38
0214: ff           rst  $38
0215: ff           rst  $38
0216: ff           rst  $38
0217: ff           rst  $38
0218: ff           rst  $38
0219: ff           rst  $38
021a: ff           rst  $38
021b: ff           rst  $38
021c: ff           rst  $38
021d: ff           rst  $38
021e: ff           rst  $38
021f: ff           rst  $38
0220: ff           rst  $38
0221: ff           rst  $38
0222: ff           rst  $38
0223: ff           rst  $38
0224: ff           rst  $38
0225: ff           rst  $38
0226: ff           rst  $38
0227: ff           rst  $38
0228: ff           rst  $38
0229: ff           rst  $38
022a: ff           rst  $38
022b: ff           rst  $38
022c: ff           rst  $38
022d: ff           rst  $38
022e: ff           rst  $38
022f: ff           rst  $38
0230: ff           rst  $38
0231: ff           rst  $38
0232: ff           rst  $38
0233: ff           rst  $38
0234: ff           rst  $38
0235: ff           rst  $38
0236: ff           rst  $38
0237: ff           rst  $38
0238: ff           rst  $38
0239: ff           rst  $38
023a: ff           rst  $38
023b: ff           rst  $38
023c: ff           rst  $38
023d: ff           rst  $38
023e: ff           rst  $38
023f: ff           rst  $38
0240: ff           rst  $38
0241: ff           rst  $38
0242: ff           rst  $38
0243: ff           rst  $38
0244: ff           rst  $38
0245: ff           rst  $38
0246: ff           rst  $38
0247: ff           rst  $38
0248: ff           rst  $38
0249: ff           rst  $38
024a: ff           rst  $38
024b: ff           rst  $38
024c: ff           rst  $38
024d: ff           rst  $38
024e: ff           rst  $38
024f: ff           rst  $38
0250: ff           rst  $38
0251: ff           rst  $38
0252: ff           rst  $38
0253: ff           rst  $38
0254: ff           rst  $38
0255: ff           rst  $38
0256: ff           rst  $38
0257: ff           rst  $38
0258: ff           rst  $38
0259: ff           rst  $38
025a: ff           rst  $38
025b: ff           rst  $38
025c: ff           rst  $38
025d: ff           rst  $38
025e: ff           rst  $38
025f: ff           rst  $38
0260: ff           rst  $38
0261: ff           rst  $38
0262: ff           rst  $38
0263: ff           rst  $38
0264: ff           rst  $38
0265: ff           rst  $38
0266: ff           rst  $38
0267: ff           rst  $38
0268: ff           rst  $38
0269: ff           rst  $38
026a: ff           rst  $38
026b: ff           rst  $38
026c: ff           rst  $38
026d: ff           rst  $38
026e: ff           rst  $38
026f: ff           rst  $38
0270: ff           rst  $38
0271: ff           rst  $38
0272: ff           rst  $38
0273: ff           rst  $38
0274: ff           rst  $38
0275: ff           rst  $38
0276: ff           rst  $38
0277: ff           rst  $38
0278: ff           rst  $38
0279: ff           rst  $38
027a: ff           rst  $38
027b: ff           rst  $38
027c: ff           rst  $38
027d: ff           rst  $38
027e: ff           rst  $38
027f: ff           rst  $38
0280: ff           rst  $38
0281: ff           rst  $38
0282: ff           rst  $38
0283: ff           rst  $38
0284: ff           rst  $38
0285: ff           rst  $38
0286: ff           rst  $38
0287: ff           rst  $38
0288: ff           rst  $38
0289: ff           rst  $38
028a: ff           rst  $38
028b: ff           rst  $38
028c: ff           rst  $38
028d: ff           rst  $38
028e: ff           rst  $38
028f: ff           rst  $38
0290: ff           rst  $38
0291: ff           rst  $38
0292: ff           rst  $38
0293: ff           rst  $38
0294: ff           rst  $38
0295: ff           rst  $38
0296: ff           rst  $38
0297: ff           rst  $38
0298: ff           rst  $38
0299: ff           rst  $38
029a: ff           rst  $38
029b: ff           rst  $38
029c: ff           rst  $38
029d: ff           rst  $38
029e: ff           rst  $38
029f: ff           rst  $38
02a0: ff           rst  $38
02a1: ff           rst  $38
02a2: ff           rst  $38
02a3: ff           rst  $38
02a4: ff           rst  $38
02a5: ff           rst  $38
02a6: ff           rst  $38
02a7: ff           rst  $38
02a8: ff           rst  $38
02a9: ff           rst  $38
02aa: ff           rst  $38
02ab: ff           rst  $38
02ac: ff           rst  $38
02ad: ff           rst  $38
02ae: ff           rst  $38
02af: ff           rst  $38
02b0: ff           rst  $38
02b1: ff           rst  $38
02b2: ff           rst  $38
02b3: ff           rst  $38
02b4: ff           rst  $38
02b5: ff           rst  $38
02b6: ff           rst  $38
02b7: ff           rst  $38
02b8: ff           rst  $38
02b9: ff           rst  $38
02ba: ff           rst  $38
02bb: ff           rst  $38
02bc: ff           rst  $38
02bd: ff           rst  $38
02be: ff           rst  $38
02bf: ff           rst  $38
02c0: ff           rst  $38
02c1: ff           rst  $38
02c2: ff           rst  $38
02c3: ff           rst  $38
02c4: ff           rst  $38
02c5: ff           rst  $38
02c6: ff           rst  $38
02c7: ff           rst  $38
02c8: ff           rst  $38
02c9: ff           rst  $38
02ca: ff           rst  $38
02cb: ff           rst  $38
02cc: ff           rst  $38
02cd: ff           rst  $38
02ce: ff           rst  $38
02cf: ff           rst  $38
02d0: ff           rst  $38
02d1: ff           rst  $38
02d2: ff           rst  $38
02d3: ff           rst  $38
02d4: ff           rst  $38
02d5: ff           rst  $38
02d6: ff           rst  $38
02d7: ff           rst  $38
02d8: ff           rst  $38
02d9: ff           rst  $38
02da: ff           rst  $38
02db: ff           rst  $38
02dc: ff           rst  $38
02dd: ff           rst  $38
02de: ff           rst  $38
02df: ff           rst  $38
02e0: ff           rst  $38
02e1: ff           rst  $38
02e2: ff           rst  $38
02e3: ff           rst  $38
02e4: ff           rst  $38
02e5: ff           rst  $38
02e6: ff           rst  $38
02e7: ff           rst  $38
02e8: ff           rst  $38
02e9: ff           rst  $38
02ea: ff           rst  $38
02eb: ff           rst  $38
02ec: ff           rst  $38
02ed: ff           rst  $38
02ee: ff           rst  $38
02ef: ff           rst  $38
02f0: ff           rst  $38
02f1: ff           rst  $38
02f2: ff           rst  $38
02f3: ff           rst  $38
02f4: ff           rst  $38
02f5: ff           rst  $38
02f6: ff           rst  $38
02f7: ff           rst  $38
02f8: ff           rst  $38
02f9: ff           rst  $38
02fa: ff           rst  $38
02fb: ff           rst  $38
02fc: ff           rst  $38
02fd: ff           rst  $38
02fe: ff           rst  $38
02ff: ff           rst  $38
0300: 3e 01        ld   a,$01
0302: 18 43        jr   $0347
0304: 3e 02        ld   a,$02
0306: 18 3f        jr   $0347
0308: 3e 03        ld   a,$03
030a: 18 3b        jr   $0347
030c: 3e 06        ld   a,$06
030e: 18 37        jr   $0347
0310: 3e 0c        ld   a,$0C
0312: 18 33        jr   $0347
0314: 3e 12        ld   a,$12
0316: 18 2f        jr   $0347
0318: 3e 18        ld   a,$18
031a: 18 2b        jr   $0347
031c: 3e 1e        ld   a,$1E
031e: 18 27        jr   $0347
0320: 3e 3c        ld   a,$3C
0322: 18 23        jr   $0347
0324: 3e 78        ld   a,$78
0326: 18 1f        jr   $0347
0328: 3e b4        ld   a,$B4
032a: 18 1b        jr   $0347
032c: 3e f0        ld   a,$F0
032e: 18 17        jr   $0347
0330: cd 2c 03     call $032C
0333: 18 eb        jr   $0320
0335: f5           push af
0336: cd 0c 03     call $030C
0339: f1           pop  af
033a: 3d           dec  a
033b: 20 f8        jr   nz,$0335
033d: c9           ret
033e: f5           push af
033f: cd 20 03     call $0320
0342: f1           pop  af
0343: 3d           dec  a
0344: 20 f8        jr   nz,$033E
0346: c9           ret
0347: cd 16 01     call $0116
034a: c9           ret
034b: 32 e3 e0     ld   ($E0E3),a
034e: d3 01        out  ($01),a
0350: c9           ret
0351: e5           push hl
0352: 21 e9 e0     ld   hl,$E0E9
0355: b6           or   (hl)
0356: 77           ld   (hl),a
0357: d3 03        out  ($03),a
0359: e1           pop  hl
035a: c9           ret
035b: e5           push hl
035c: 21 e4 e0     ld   hl,$E0E4
035f: b6           or   (hl)
0360: 77           ld   (hl),a
0361: d3 04        out  ($04),a
0363: e1           pop  hl
0364: c9           ret
0365: e5           push hl
0366: 21 e5 e0     ld   hl,$E0E5
0369: b6           or   (hl)
036a: 77           ld   (hl),a
036b: d3 0c        out  ($0C),a
036d: e1           pop  hl
036e: c9           ret
036f: 32 e6 e0     ld   ($E0E6),a
0372: d3 0d        out  ($0D),a
0374: c9           ret
0375: 32 e7 e0     ld   ($E0E7),a
0378: d3 0e        out  ($0E),a
037a: c9           ret
037b: e5           push hl
037c: 21 e9 e0     ld   hl,$E0E9
037f: 2f           cpl
0380: a6           and  (hl)
0381: 77           ld   (hl),a
0382: d3 03        out  ($03),a
0384: e1           pop  hl
0385: c9           ret
0386: e5           push hl
0387: 21 e4 e0     ld   hl,$E0E4
038a: 2f           cpl
038b: a6           and  (hl)
038c: 77           ld   (hl),a
038d: d3 04        out  ($04),a
038f: e1           pop  hl
0390: c9           ret
0391: e5           push hl
0392: 21 e5 e0     ld   hl,$E0E5
0395: 2f           cpl
0396: a6           and  (hl)
0397: 77           ld   (hl),a
0398: d3 0c        out  ($0C),a
039a: e1           pop  hl
039b: c9           ret
039c: 7e           ld   a,(hl)
039d: 23           inc  hl
039e: b6           or   (hl)
039f: 23           inc  hl
03a0: b6           or   (hl)
03a1: 23           inc  hl
03a2: b6           or   (hl)
03a3: 23           inc  hl
03a4: b6           or   (hl)
03a5: 18 01        jr   $03A8
03a7: 7e           ld   a,(hl)
03a8: 23           inc  hl
03a9: b6           or   (hl)
03aa: 23           inc  hl
03ab: b6           or   (hl)
03ac: 23           inc  hl
03ad: b6           or   (hl)
03ae: c8           ret  z
03af: c3 c1 03     jp   $03C1
03b2: 06 08        ld   b,$08
03b4: 18 02        jr   $03B8
03b6: 06 04        ld   b,$04
03b8: 1a           ld   a,(de)
03b9: be           cp   (hl)
03ba: d8           ret  c
03bb: 20 0d        jr   nz,$03CA
03bd: 23           inc  hl
03be: 13           inc  de
03bf: 10 f7        djnz $03B8
03c1: e1           pop  hl
03c2: 23           inc  hl
03c3: 23           inc  hl
03c4: e9           jp   (hl)
03c5: e1           pop  hl
03c6: 23           inc  hl
03c7: 23           inc  hl
03c8: 23           inc  hl
03c9: e9           jp   (hl)
03ca: e1           pop  hl
03cb: 23           inc  hl
03cc: 23           inc  hl
03cd: 23           inc  hl
03ce: 23           inc  hl
03cf: e9           jp   (hl)
03d0: 2a 40 e1     ld   hl,($E140)
03d3: 72           ld   (hl),d
03d4: 2c           inc  l
03d5: 73           ld   (hl),e
03d6: 2c           inc  l
03d7: 7d           ld   a,l
03d8: fe 40        cp   $40
03da: 38 02        jr   c,$03DE
03dc: 2e 00        ld   l,$00
03de: 22 40 e1     ld   ($E140),hl
03e1: c9           ret
03e2: 4f           ld   c,a
03e3: 3a 10 e0     ld   a,($E010)
03e6: a7           and  a
03e7: 20 05        jr   nz,$03EE
03e9: db 04        in   a,($04)
03eb: e6 20        and  $20
03ed: c8           ret  z
03ee: 2a 60 e1     ld   hl,($E160)
03f1: 71           ld   (hl),c
03f2: 2c           inc  l
03f3: 7d           ld   a,l
03f4: e6 0f        and  $0F
03f6: f6 50        or   $50
03f8: 6f           ld   l,a
03f9: 22 60 e1     ld   ($E160),hl
03fc: c9           ret
03fd: 3e 00        ld   a,$00
03ff: cd e2 03     call $03E2
0402: 3e 38        ld   a,$38
0404: cd e2 03     call $03E2
0407: c9           ret
0408: 87           add  a,a
0409: 5f           ld   e,a
040a: 16 00        ld   d,$00
040c: 19           add  hl,de
040d: 5e           ld   e,(hl)
040e: 23           inc  hl
040f: 56           ld   d,(hl)
0410: eb           ex   de,hl
0411: e9           jp   (hl)
0412: dd 21 00 f5  ld   ix,$F500
0416: 11 20 00     ld   de,$0020
0419: 06 21        ld   b,$21
041b: dd 19        add  ix,de
041d: dd 7e 00     ld   a,(ix+$00)
0420: a7           and  a
0421: 28 03        jr   z,$0426
0423: 10 f6        djnz $041B
0425: c9           ret
0426: 3e 21        ld   a,$21
0428: 90           sub  b
0429: 87           add  a,a
042a: 87           add  a,a
042b: 5f           ld   e,a
042c: 16 00        ld   d,$00
042e: 21 28 fe     ld   hl,$FE28
0431: 19           add  hl,de
0432: e5           push hl
0433: fd e1        pop  iy
0435: dd e5        push ix
0437: d1           pop  de
0438: c3 c5 03     jp   $03C5
043b: dd 21 10 f9  ld   ix,$F910
043f: 11 30 00     ld   de,$0030
0442: 06 0f        ld   b,$0F
0444: dd 19        add  ix,de
0446: dd 7e 00     ld   a,(ix+$00)
0449: a7           and  a
044a: 28 03        jr   z,$044F
044c: 10 f6        djnz $0444
044e: c9           ret
044f: 3e 0f        ld   a,$0F
0451: 90           sub  b
0452: 6f           ld   l,a
0453: 26 00        ld   h,$00
0455: 29           add  hl,hl
0456: 29           add  hl,hl
0457: 29           add  hl,hl
0458: 29           add  hl,hl
0459: 11 ac fe     ld   de,$FEAC
045c: 19           add  hl,de
045d: e5           push hl
045e: fd e1        pop  iy
0460: dd e5        push ix
0462: d1           pop  de
0463: c3 c5 03     jp   $03C5
0466: dd 21 10 f9  ld   ix,$F910
046a: 11 30 00     ld   de,$0030
046d: 06 0b        ld   b,$0B
046f: dd 19        add  ix,de
0471: dd 7e 00     ld   a,(ix+$00)
0474: a7           and  a
0475: 28 03        jr   z,$047A
0477: 10 f6        djnz $046F
0479: c9           ret
047a: 05           dec  b
047b: 68           ld   l,b
047c: 26 00        ld   h,$00
047e: 29           add  hl,hl
047f: 29           add  hl,hl
0480: 29           add  hl,hl
0481: 29           add  hl,hl
0482: 11 ac fe     ld   de,$FEAC
0485: 19           add  hl,de
0486: e5           push hl
0487: fd e1        pop  iy
0489: dd e5        push ix
048b: d1           pop  de
048c: c3 c5 03     jp   $03C5
048f: dd 21 10 f9  ld   ix,$F910
0493: 11 30 00     ld   de,$0030
0496: 06 07        ld   b,$07
0498: dd 19        add  ix,de
049a: dd 7e 00     ld   a,(ix+$00)
049d: a7           and  a
049e: 28 03        jr   z,$04A3
04a0: 10 f6        djnz $0498
04a2: c9           ret
04a3: 05           dec  b
04a4: 68           ld   l,b
04a5: 26 00        ld   h,$00
04a7: 29           add  hl,hl
04a8: 29           add  hl,hl
04a9: 29           add  hl,hl
04aa: 29           add  hl,hl
04ab: 11 ac fe     ld   de,$FEAC
04ae: 19           add  hl,de
04af: e5           push hl
04b0: fd e1        pop  iy
04b2: dd e5        push ix
04b4: d1           pop  de
04b5: c3 c5 03     jp   $03C5
04b8: 21 10 fc     ld   hl,$FC10
04bb: 11 30 00     ld   de,$0030
04be: 06 0f        ld   b,$0F
04c0: a7           and  a
04c1: ed 52        sbc  hl,de
04c3: 7e           ld   a,(hl)
04c4: a7           and  a
04c5: 28 03        jr   z,$04CA
04c7: 10 f7        djnz $04C0
04c9: c9           ret
04ca: e5           push hl
04cb: e5           push hl
04cc: dd e1        pop  ix
04ce: 05           dec  b
04cf: 68           ld   l,b
04d0: 26 00        ld   h,$00
04d2: 29           add  hl,hl
04d3: 29           add  hl,hl
04d4: 29           add  hl,hl
04d5: 29           add  hl,hl
04d6: 11 ac fe     ld   de,$FEAC
04d9: 19           add  hl,de
04da: e5           push hl
04db: fd e1        pop  iy
04dd: d1           pop  de
04de: c3 c5 03     jp   $03C5
04e1: 01 00 08     ld   bc,$0800
04e4: 1a           ld   a,(de)
04e5: 81           add  a,c
04e6: 0e 00        ld   c,$00
04e8: 86           add  a,(hl)
04e9: fe 0a        cp   $0A
04eb: 38 03        jr   c,$04F0
04ed: 0c           inc  c
04ee: d6 0a        sub  $0A
04f0: 77           ld   (hl),a
04f1: 2b           dec  hl
04f2: 1b           dec  de
04f3: 10 ef        djnz $04E4
04f5: c9           ret
04f6: 01 00 08     ld   bc,$0800
04f9: 1a           ld   a,(de)
04fa: 81           add  a,c
04fb: 4f           ld   c,a
04fc: 7e           ld   a,(hl)
04fd: 91           sub  c
04fe: 0e 00        ld   c,$00
0500: 30 03        jr   nc,$0505
0502: 0c           inc  c
0503: c6 0a        add  a,$0A
0505: 77           ld   (hl),a
0506: 1b           dec  de
0507: 2b           dec  hl
0508: 10 ef        djnz $04F9
050a: c9           ret
050b: e5           push hl
050c: cd 1b 05     call $051B
050f: e1           pop  hl
0510: 10 f9        djnz $050B
0512: c9           ret
0513: e5           push hl
0514: cd 28 05     call $0528
0517: e1           pop  hl
0518: 10 f9        djnz $0513
051a: c9           ret
051b: f3           di
051c: 34           inc  (hl)
051d: 7e           ld   a,(hl)
051e: fe 0a        cp   $0A
0520: 20 13        jr   nz,$0535
0522: 36 00        ld   (hl),$00
0524: 2b           dec  hl
0525: c3 1c 05     jp   $051C
0528: f3           di
0529: 35           dec  (hl)
052a: 7e           ld   a,(hl)
052b: fe ff        cp   $FF
052d: 20 06        jr   nz,$0535
052f: 36 09        ld   (hl),$09
0531: 2b           dec  hl
0532: c3 29 05     jp   $0529
0535: fb           ei
0536: c9           ret
0537: 21 6b d0     ld   hl,$D06B
053a: 11 e0 e1     ld   de,$E1E0
053d: 18 10        jr   $054F
053f: 21 60 d0     ld   hl,$D060
0542: 11 e8 e1     ld   de,$E1E8
0545: 18 08        jr   $054F
0547: 21 75 d0     ld   hl,$D075
054a: 11 f0 e1     ld   de,$E1F0
054d: 18 00        jr   $054F
054f: 0e 07        ld   c,$07
0551: 06 08        ld   b,$08
0553: 1a           ld   a,(de)
0554: a7           and  a
0555: 20 06        jr   nz,$055D
0557: 23           inc  hl
0558: 13           inc  de
0559: 10 f8        djnz $0553
055b: 18 0b        jr   $0568
055d: 1a           ld   a,(de)
055e: 77           ld   (hl),a
055f: cb d4        set  2,h
0561: 71           ld   (hl),c
0562: cb 94        res  2,h
0564: 23           inc  hl
0565: 13           inc  de
0566: 10 f5        djnz $055D
0568: 36 00        ld   (hl),$00
056a: cb d4        set  2,h
056c: 71           ld   (hl),c
056d: cb 94        res  2,h
056f: c9           ret
0570: e5           push hl
0571: d5           push de
0572: 11 e0 ff     ld   de,$FFE0
0575: 19           add  hl,de
0576: d1           pop  de
0577: 0e 00        ld   c,$00
0579: 06 04        ld   b,$04
057b: 1a           ld   a,(de)
057c: 77           ld   (hl),a
057d: cb d4        set  2,h
057f: 71           ld   (hl),c
0580: cb 94        res  2,h
0582: 23           inc  hl
0583: 13           inc  de
0584: 10 f5        djnz $057B
0586: e1           pop  hl
0587: 0e 00        ld   c,$00
0589: 06 04        ld   b,$04
058b: 1a           ld   a,(de)
058c: 77           ld   (hl),a
058d: cb d4        set  2,h
058f: 71           ld   (hl),c
0590: cb 94        res  2,h
0592: 23           inc  hl
0593: 13           inc  de
0594: 10 f5        djnz $058B
0596: c9           ret
0597: 0e 02        ld   c,$02
0599: 06 02        ld   b,$02
059b: 1a           ld   a,(de)
059c: 77           ld   (hl),a
059d: 13           inc  de
059e: cb d4        set  2,h
05a0: 1a           ld   a,(de)
05a1: 77           ld   (hl),a
05a2: cb 94        res  2,h
05a4: 23           inc  hl
05a5: 13           inc  de
05a6: 10 f3        djnz $059B
05a8: d5           push de
05a9: 11 1e 00     ld   de,$001E
05ac: 19           add  hl,de
05ad: d1           pop  de
05ae: 0d           dec  c
05af: 20 e8        jr   nz,$0599
05b1: c9           ret
05b2: 0e 00        ld   c,$00
05b4: 3a 02 f4     ld   a,($F402)
05b7: dd 96 02     sub  (ix+$02)
05ba: 30 04        jr   nc,$05C0
05bc: ed 44        neg
05be: 0e 04        ld   c,$04
05c0: 5f           ld   e,a
05c1: 3a 04 f4     ld   a,($F404)
05c4: dd 96 04     sub  (ix+$04)
05c7: 30 04        jr   nc,$05CD
05c9: ed 44        neg
05cb: 0c           inc  c
05cc: 0c           inc  c
05cd: 57           ld   d,a
05ce: bb           cp   e
05cf: 30 0f        jr   nc,$05E0
05d1: 7a           ld   a,d
05d2: 53           ld   d,e
05d3: 5f           ld   e,a
05d4: 79           ld   a,c
05d5: a7           and  a
05d6: 28 04        jr   z,$05DC
05d8: fe 04        cp   $04
05da: 20 0e        jr   nz,$05EA
05dc: 0c           inc  c
05dd: c3 ea 05     jp   $05EA
05e0: 79           ld   a,c
05e1: fe 02        cp   $02
05e3: 28 04        jr   z,$05E9
05e5: fe 06        cp   $06
05e7: 20 01        jr   nz,$05EA
05e9: 0c           inc  c
05ea: 2e 00        ld   l,$00
05ec: 7a           ld   a,d
05ed: 0f           rrca
05ee: 0f           rrca
05ef: 0f           rrca
05f0: e6 1f        and  $1F
05f2: 47           ld   b,a
05f3: bb           cp   e
05f4: 30 13        jr   nc,$0609
05f6: 2c           inc  l
05f7: 80           add  a,b
05f8: 80           add  a,b
05f9: bb           cp   e
05fa: 30 0d        jr   nc,$0609
05fc: 2c           inc  l
05fd: 80           add  a,b
05fe: 80           add  a,b
05ff: bb           cp   e
0600: 30 07        jr   nc,$0609
0602: 2c           inc  l
0603: 80           add  a,b
0604: 80           add  a,b
0605: bb           cp   e
0606: 30 01        jr   nc,$0609
0608: 2c           inc  l
0609: cb 01        rlc  c
060b: cb 01        rlc  c
060d: cb 01        rlc  c
060f: 79           ld   a,c
0610: b5           or   l
0611: 4f           ld   c,a
0612: 06 00        ld   b,$00
0614: 21 88 06     ld   hl,$0688
0617: 09           add  hl,bc
0618: 7e           ld   a,(hl)
0619: dd 77 16     ld   (ix+$16),a
061c: c9           ret
061d: 0e 00        ld   c,$00
061f: fd 7e 02     ld   a,(iy+$02)
0622: dd 96 02     sub  (ix+$02)
0625: 30 04        jr   nc,$062B
0627: ed 44        neg
0629: 0e 04        ld   c,$04
062b: 5f           ld   e,a
062c: fd 7e 04     ld   a,(iy+$04)
062f: dd 96 04     sub  (ix+$04)
0632: 30 04        jr   nc,$0638
0634: ed 44        neg
0636: 0c           inc  c
0637: 0c           inc  c
0638: 57           ld   d,a
0639: bb           cp   e
063a: 30 0f        jr   nc,$064B
063c: 7a           ld   a,d
063d: 53           ld   d,e
063e: 5f           ld   e,a
063f: 79           ld   a,c
0640: a7           and  a
0641: 28 04        jr   z,$0647
0643: fe 04        cp   $04
0645: 20 0e        jr   nz,$0655
0647: 0c           inc  c
0648: c3 55 06     jp   $0655
064b: 79           ld   a,c
064c: fe 02        cp   $02
064e: 28 04        jr   z,$0654
0650: fe 06        cp   $06
0652: 20 01        jr   nz,$0655
0654: 0c           inc  c
0655: 2e 00        ld   l,$00
0657: 7a           ld   a,d
0658: 0f           rrca
0659: 0f           rrca
065a: 0f           rrca
065b: e6 1f        and  $1F
065d: 47           ld   b,a
065e: bb           cp   e
065f: 30 13        jr   nc,$0674
0661: 2c           inc  l
0662: 80           add  a,b
0663: 80           add  a,b
0664: bb           cp   e
0665: 30 0d        jr   nc,$0674
0667: 2c           inc  l
0668: 80           add  a,b
0669: 80           add  a,b
066a: bb           cp   e
066b: 30 07        jr   nc,$0674
066d: 2c           inc  l
066e: 80           add  a,b
066f: 80           add  a,b
0670: bb           cp   e
0671: 30 01        jr   nc,$0674
0673: 2c           inc  l
0674: cb 01        rlc  c
0676: cb 01        rlc  c
0678: cb 01        rlc  c
067a: 79           ld   a,c
067b: b5           or   l
067c: 4f           ld   c,a
067d: 06 00        ld   b,$00
067f: 21 88 06     ld   hl,$0688
0682: 09           add  hl,bc
0683: 7e           ld   a,(hl)
0684: dd 77 16     ld   (ix+$16),a
0687: c9           ret
0688: 08           ex   af,af'
0689: 07           rlca
068a: 06 05        ld   b,$05
068c: 04           inc  b
068d: 00           nop
068e: 00           nop
068f: 00           nop
0690: 00           nop
0691: 01 02 03     ld   bc,$0302
0694: 04           inc  b
0695: 00           nop
0696: 00           nop
0697: 00           nop
0698: 00           nop
0699: 1f           rra
069a: 1e 1d        ld   e,$1D
069c: 1c           inc  e
069d: 00           nop
069e: 00           nop
069f: 00           nop
06a0: 18 19        jr   $06BB
06a2: 1a           ld   a,(de)
06a3: 1b           dec  de
06a4: 1c           inc  e
06a5: 00           nop
06a6: 00           nop
06a7: 00           nop
06a8: 08           ex   af,af'
06a9: 09           add  hl,bc
06aa: 0a           ld   a,(bc)
06ab: 0b           dec  bc
06ac: 0c           inc  c
06ad: 00           nop
06ae: 00           nop
06af: 00           nop
06b0: 10 0f        djnz $06C1
06b2: 0e 0d        ld   c,$0D
06b4: 0c           inc  c
06b5: 00           nop
06b6: 00           nop
06b7: 00           nop
06b8: 10 11        djnz $06CB
06ba: 12           ld   (de),a
06bb: 13           inc  de
06bc: 14           inc  d
06bd: 00           nop
06be: 00           nop
06bf: 00           nop
06c0: 18 17        jr   $06D9
06c2: 16 15        ld   d,$15
06c4: 14           inc  d
06c5: 00           nop
06c6: 00           nop
06c7: 00           nop
06c8: af           xor  a
06c9: 32 11 e9     ld   ($E911),a
06cc: 32 12 e9     ld   ($E912),a
06cf: 3e 04        ld   a,$04
06d1: d3 01        out  ($01),a
06d3: 3a e7 e0     ld   a,($E0E7)
06d6: a7           and  a
06d7: c2 5c 07     jp   nz,$075C
06da: 2a 32 e0     ld   hl,($E032)
06dd: 7c           ld   a,h
06de: 65           ld   h,l
06df: 6f           ld   l,a
06e0: dd 56 03     ld   d,(ix+$03)
06e3: dd 5e 04     ld   e,(ix+$04)
06e6: 19           add  hl,de
06e7: 16 00        ld   d,$00
06e9: 3e 80        ld   a,$80
06eb: dd a6 09     and  (ix+$09)
06ee: 28 01        jr   z,$06F1
06f0: 15           dec  d
06f1: dd 5e 09     ld   e,(ix+$09)
06f4: 19           add  hl,de
06f5: 7c           ld   a,h
06f6: 0f           rrca
06f7: e6 03        and  $03
06f9: cd 6f 03     call $036F
06fc: 2a 30 e0     ld   hl,($E030)
06ff: 7c           ld   a,h
0700: 65           ld   h,l
0701: 6f           ld   l,a
0702: dd 56 01     ld   d,(ix+$01)
0705: dd 5e 02     ld   e,(ix+$02)
0708: 19           add  hl,de
0709: 16 00        ld   d,$00
070b: 3e 80        ld   a,$80
070d: dd a6 08     and  (ix+$08)
0710: 28 01        jr   z,$0713
0712: 15           dec  d
0713: dd 5e 08     ld   e,(ix+$08)
0716: 19           add  hl,de
0717: 7c           ld   a,h
0718: e6 03        and  $03
071a: 87           add  a,a
071b: f6 c0        or   $C0
071d: 57           ld   d,a
071e: 1e 00        ld   e,$00
0720: 7d           ld   a,l
0721: e6 f0        and  $F0
0723: 0f           rrca
0724: 0f           rrca
0725: 0f           rrca
0726: 6f           ld   l,a
0727: 26 00        ld   h,$00
0729: 19           add  hl,de
072a: e5           push hl
072b: 2a 32 e0     ld   hl,($E032)
072e: 7c           ld   a,h
072f: 65           ld   h,l
0730: 6f           ld   l,a
0731: dd 56 03     ld   d,(ix+$03)
0734: dd 5e 04     ld   e,(ix+$04)
0737: 19           add  hl,de
0738: 16 00        ld   d,$00
073a: 3e 80        ld   a,$80
073c: dd a6 09     and  (ix+$09)
073f: 28 01        jr   z,$0742
0741: 15           dec  d
0742: dd 5e 09     ld   e,(ix+$09)
0745: 19           add  hl,de
0746: 7c           ld   a,h
0747: e6 01        and  $01
0749: 87           add  a,a
074a: 87           add  a,a
074b: 87           add  a,a
074c: 57           ld   d,a
074d: 1e 00        ld   e,$00
074f: 7d           ld   a,l
0750: e6 f0        and  $F0
0752: 6f           ld   l,a
0753: 26 00        ld   h,$00
0755: 29           add  hl,hl
0756: 19           add  hl,de
0757: d1           pop  de
0758: 19           add  hl,de
0759: c3 d0 07     jp   $07D0
075c: 2a 32 e0     ld   hl,($E032)
075f: 7c           ld   a,h
0760: 65           ld   h,l
0761: 6f           ld   l,a
0762: dd 56 03     ld   d,(ix+$03)
0765: dd 5e 04     ld   e,(ix+$04)
0768: 19           add  hl,de
0769: 16 00        ld   d,$00
076b: 3e 80        ld   a,$80
076d: dd a6 09     and  (ix+$09)
0770: 28 01        jr   z,$0773
0772: 15           dec  d
0773: dd 5e 09     ld   e,(ix+$09)
0776: 19           add  hl,de
0777: 7c           ld   a,h
0778: e6 03        and  $03
077a: cd 6f 03     call $036F
077d: 2a 30 e0     ld   hl,($E030)
0780: 7c           ld   a,h
0781: 65           ld   h,l
0782: 6f           ld   l,a
0783: dd 56 01     ld   d,(ix+$01)
0786: dd 5e 02     ld   e,(ix+$02)
0789: 19           add  hl,de
078a: 16 00        ld   d,$00
078c: 3e 80        ld   a,$80
078e: dd a6 08     and  (ix+$08)
0791: 28 01        jr   z,$0794
0793: 15           dec  d
0794: dd 5e 08     ld   e,(ix+$08)
0797: 19           add  hl,de
0798: 7c           ld   a,h
0799: e6 07        and  $07
079b: 87           add  a,a
079c: f6 c0        or   $C0
079e: 57           ld   d,a
079f: 1e 00        ld   e,$00
07a1: 7d           ld   a,l
07a2: e6 f0        and  $F0
07a4: 0f           rrca
07a5: 0f           rrca
07a6: 0f           rrca
07a7: 6f           ld   l,a
07a8: 26 00        ld   h,$00
07aa: 19           add  hl,de
07ab: e5           push hl
07ac: 2a 32 e0     ld   hl,($E032)
07af: 7c           ld   a,h
07b0: 65           ld   h,l
07b1: 6f           ld   l,a
07b2: dd 56 03     ld   d,(ix+$03)
07b5: dd 5e 04     ld   e,(ix+$04)
07b8: 19           add  hl,de
07b9: 16 00        ld   d,$00
07bb: 3e 80        ld   a,$80
07bd: dd a6 09     and  (ix+$09)
07c0: 28 01        jr   z,$07C3
07c2: 15           dec  d
07c3: dd 5e 09     ld   e,(ix+$09)
07c6: 19           add  hl,de
07c7: 7d           ld   a,l
07c8: e6 f0        and  $F0
07ca: 6f           ld   l,a
07cb: 26 00        ld   h,$00
07cd: 29           add  hl,hl
07ce: d1           pop  de
07cf: 19           add  hl,de
07d0: e5           push hl
07d1: 23           inc  hl
07d2: 7e           ld   a,(hl)
07d3: e6 07        and  $07
07d5: 87           add  a,a
07d6: 5f           ld   e,a
07d7: 16 00        ld   d,$00
07d9: 21 2a b6     ld   hl,$B62A
07dc: 19           add  hl,de
07dd: 5e           ld   e,(hl)
07de: 23           inc  hl
07df: 56           ld   d,(hl)
07e0: e1           pop  hl
07e1: 7e           ld   a,(hl)
07e2: 6f           ld   l,a
07e3: 26 00        ld   h,$00
07e5: 19           add  hl,de
07e6: 7e           ld   a,(hl)
07e7: 47           ld   b,a
07e8: fe 00        cp   $00
07ea: 20 06        jr   nz,$07F2
07ec: af           xor  a
07ed: 32 11 e9     ld   ($E911),a
07f0: 18 12        jr   $0804
07f2: fe 01        cp   $01
07f4: 20 06        jr   nz,$07FC
07f6: 32 11 e9     ld   ($E911),a
07f9: af           xor  a
07fa: 18 08        jr   $0804
07fc: fe 02        cp   $02
07fe: 20 04        jr   nz,$0804
0800: 32 12 e9     ld   ($E912),a
0803: a7           and  a
0804: 3a e3 e0     ld   a,($E0E3)
0807: d3 01        out  ($01),a
0809: c9           ret
080a: fd e5        push iy
080c: fd 21 30 e0  ld   iy,$E030
0810: 2a 50 e0     ld   hl,($E050)
0813: fd 56 00     ld   d,(iy+$00)
0816: fd 5e 01     ld   e,(iy+$01)
0819: a7           and  a
081a: ed 52        sbc  hl,de
081c: dd 56 01     ld   d,(ix+$01)
081f: dd 5e 02     ld   e,(ix+$02)
0822: 19           add  hl,de
0823: dd 74 01     ld   (ix+$01),h
0826: dd 75 02     ld   (ix+$02),l
0829: 2a 52 e0     ld   hl,($E052)
082c: fd 56 02     ld   d,(iy+$02)
082f: fd 5e 03     ld   e,(iy+$03)
0832: a7           and  a
0833: ed 52        sbc  hl,de
0835: dd 56 03     ld   d,(ix+$03)
0838: dd 5e 04     ld   e,(ix+$04)
083b: 19           add  hl,de
083c: dd 74 03     ld   (ix+$03),h
083f: dd 75 04     ld   (ix+$04),l
0842: fd e1        pop  iy
0844: c9           ret
0845: 31 40 e3     ld   sp,$E340
0848: fb           ei
0849: 3a 14 e0     ld   a,($E014)
084c: e6 02        and  $02
084e: c2 76 08     jp   nz,$0876
0851: 3e 06        ld   a,$06
0853: cd 4b 03     call $034B
0856: cd 00 80     call $8000
0859: db 00        in   a,($00)
085b: e6 04        and  $04
085d: 20 0c        jr   nz,$086B
085f: d3 02        out  ($02),a
0861: 2a 12 e0     ld   hl,($E012)
0864: 11 fa ff     ld   de,$FFFA
0867: 19           add  hl,de
0868: 22 12 e0     ld   ($E012),hl
086b: 3e 00        ld   a,$00
086d: cd 4b 03     call $034B
0870: cd 00 03     call $0300
0873: c3 49 08     jp   $0849
0876: af           xor  a
0877: 32 14 e0     ld   ($E014),a
087a: 3a 14 e0     ld   a,($E014)
087d: e6 02        and  $02
087f: c2 a7 08     jp   nz,$08A7
0882: 3e 06        ld   a,$06
0884: cd 4b 03     call $034B
0887: cd 58 80     call $8058
088a: db 00        in   a,($00)
088c: e6 04        and  $04
088e: 20 0c        jr   nz,$089C
0890: d3 02        out  ($02),a
0892: 2a 12 e0     ld   hl,($E012)
0895: 11 fa ff     ld   de,$FFFA
0898: 19           add  hl,de
0899: 22 12 e0     ld   ($E012),hl
089c: 3e 00        ld   a,$00
089e: cd 4b 03     call $034B
08a1: cd 00 03     call $0300
08a4: c3 7a 08     jp   $087A
08a7: af           xor  a
08a8: 32 14 e0     ld   ($E014),a
08ab: d3 08        out  ($08),a
08ad: d3 09        out  ($09),a
08af: d3 0a        out  ($0A),a
08b1: d3 0b        out  ($0B),a
08b3: d3 01        out  ($01),a
08b5: d3 04        out  ($04),a
08b7: d3 0c        out  ($0C),a
08b9: d3 0d        out  ($0D),a
08bb: d3 0e        out  ($0E),a
08bd: 3e 20        ld   a,$20
08bf: cd 5b 03     call $035B
08c2: cd 08 03     call $0308
08c5: 3e 20        ld   a,$20
08c7: cd 86 03     call $0386
08ca: 3e 03        ld   a,$03
08cc: cd 51 03     call $0351
08cf: 21 65 09     ld   hl,$0965
08d2: 11 e0 e1     ld   de,$E1E0
08d5: 01 08 00     ld   bc,$0008
08d8: ed b0        ldir
08da: 21 65 09     ld   hl,$0965
08dd: 11 00 e2     ld   de,$E200
08e0: 01 50 00     ld   bc,$0050
08e3: ed b0        ldir
08e5: 21 00 d0     ld   hl,$D000
08e8: 11 01 d0     ld   de,$D001
08eb: 01 ff 03     ld   bc,$03FF
08ee: 36 20        ld   (hl),$20
08f0: ed b0        ldir
08f2: 21 00 d4     ld   hl,$D400
08f5: 11 01 d4     ld   de,$D401
08f8: 01 ff 03     ld   bc,$03FF
08fb: 36 00        ld   (hl),$00
08fd: ed b0        ldir
08ff: 3e 03        ld   a,$03
0901: cd 6f 03     call $036F
0904: 21 00 c0     ld   hl,$C000
0907: 11 01 c0     ld   de,$C001
090a: 01 ff 0f     ld   bc,$0FFF
090d: 36 00        ld   (hl),$00
090f: ed b0        ldir
0911: 3e 02        ld   a,$02
0913: cd 6f 03     call $036F
0916: 21 00 c0     ld   hl,$C000
0919: 11 01 c0     ld   de,$C001
091c: 01 ff 0f     ld   bc,$0FFF
091f: 36 00        ld   (hl),$00
0921: ed b0        ldir
0923: 3e 01        ld   a,$01
0925: cd 6f 03     call $036F
0928: 21 00 c0     ld   hl,$C000
092b: 11 01 c0     ld   de,$C001
092e: 01 ff 0f     ld   bc,$0FFF
0931: 36 00        ld   (hl),$00
0933: ed b0        ldir
0935: 3e 00        ld   a,$00
0937: cd 6f 03     call $036F
093a: 21 00 c0     ld   hl,$C000
093d: 11 01 c0     ld   de,$C001
0940: 01 ff 0f     ld   bc,$0FFF
0943: 36 00        ld   (hl),$00
0945: ed b0        ldir
0947: db 03        in   a,($03)
0949: 2f           cpl
094a: e6 40        and  $40
094c: 32 0a e0     ld   ($E00A),a
094f: cd 5b 03     call $035B
0952: 3e 06        ld   a,$06
0954: 01 b5 09     ld   bc,$09B5
0957: cd f6 00     call $00F6
095a: 3e 05        ld   a,$05
095c: 01 e6 13     ld   bc,$13E6
095f: cd f6 00     call $00F6
0962: c3 87 0a     jp   $0A87
0965: 00           nop
0966: 00           nop
0967: 00           nop
0968: 00           nop
0969: 02           ld   (bc),a
096a: 00           nop
096b: 00           nop
096c: 00           nop
096d: 20 20        jr   nz,$098F
096f: 20 20        jr   nz,$0991
0971: 49           ld   c,c
0972: 4d           ld   c,l
0973: 4f           ld   c,a
0974: 20 00        jr   nz,$0976
0976: 00           nop
0977: 00           nop
0978: 00           nop
0979: 01 08 00     ld   bc,$0008
097c: 00           nop
097d: 20 20        jr   nz,$099F
097f: 20 20        jr   nz,$09A1
0981: 4d           ld   c,l
0982: 4b           ld   c,e
0983: 50           ld   d,b
0984: 20 00        jr   nz,$0986
0986: 00           nop
0987: 00           nop
0988: 00           nop
0989: 01 06 00     ld   bc,$0006
098c: 00           nop
098d: 20 20        jr   nz,$09AF
098f: 20 20        jr   nz,$09B1
0991: 4d           ld   c,l
0992: 2e 48        ld   l,$48
0994: 20 00        jr   nz,$0996
0996: 00           nop
0997: 00           nop
0998: 00           nop
0999: 01 04 00     ld   bc,$0004
099c: 00           nop
099d: 20 20        jr   nz,$09BF
099f: 20 20        jr   nz,$09C1
09a1: 59           ld   e,c
09a2: 2e 4b        ld   l,$4B
09a4: 20 00        jr   nz,$09A6
09a6: 00           nop
09a7: 00           nop
09a8: 00           nop
09a9: 01 02 00     ld   bc,$0002
09ac: 00           nop
09ad: 20 20        jr   nz,$09CF
09af: 20 20        jr   nz,$09D1
09b1: 59           ld   e,c
09b2: 2e 46        ld   l,$46
09b4: 20 31        jr   nz,$09E7
09b6: c0           ret  nz
09b7: e4 fb 2a     call po,$2AFB
09ba: 08           ex   af,af'
09bb: e0           ret  po
09bc: 54           ld   d,h
09bd: 5d           ld   e,l
09be: 29           add  hl,hl
09bf: 19           add  hl,de
09c0: 7c           ld   a,h
09c1: 83           add  a,e
09c2: 67           ld   h,a
09c3: 22 08 e0     ld   ($E008),hl
09c6: dd 21 a0 e0  ld   ix,$E0A0
09ca: cd 1d 0a     call $0A1D
09cd: dd 21 a8 e0  ld   ix,$E0A8
09d1: cd 1d 0a     call $0A1D
09d4: db 00        in   a,($00)
09d6: 2f           cpl
09d7: e6 20        and  $20
09d9: 28 15        jr   z,$09F0
09db: 3a ff e1     ld   a,($E1FF)
09de: fe 09        cp   $09
09e0: 28 0e        jr   z,$09F0
09e2: 21 ff e1     ld   hl,$E1FF
09e5: cd 1b 05     call $051B
09e8: 3e 20        ld   a,$20
09ea: cd e2 03     call $03E2
09ed: cd 1c 03     call $031C
09f0: 3a 10 e0     ld   a,($E010)
09f3: a7           and  a
09f4: 20 0e        jr   nz,$0A04
09f6: 3a ff e1     ld   a,($E1FF)
09f9: a7           and  a
09fa: 28 08        jr   z,$0A04
09fc: 3e 00        ld   a,$00
09fe: 01 58 11     ld   bc,$1158
0a01: cd f6 00     call $00F6
0a04: cd 00 03     call $0300
0a07: 21 a7 e0     ld   hl,$E0A7
0a0a: 1e 01        ld   e,$01
0a0c: cd 74 0a     call $0A74
0a0f: 21 af e0     ld   hl,$E0AF
0a12: 1e 02        ld   e,$02
0a14: cd 74 0a     call $0A74
0a17: cd 00 03     call $0300
0a1a: c3 b5 09     jp   $09B5
0a1d: dd 7e 01     ld   a,(ix+$01)
0a20: a7           and  a
0a21: c8           ret  z
0a22: 3a ff e1     ld   a,($E1FF)
0a25: fe 09        cp   $09
0a27: 38 04        jr   c,$0A2D
0a29: dd 35 01     dec  (ix+$01)
0a2c: c9           ret
0a2d: 3a 10 e0     ld   a,($E010)
0a30: a7           and  a
0a31: 20 07        jr   nz,$0A3A
0a33: 3a ff e1     ld   a,($E1FF)
0a36: a7           and  a
0a37: cc fd 03     call z,$03FD
0a3a: 3e 20        ld   a,$20
0a3c: cd e2 03     call $03E2
0a3f: dd 35 01     dec  (ix+$01)
0a42: dd 34 07     inc  (ix+$07)
0a45: dd 34 06     inc  (ix+$06)
0a48: dd 7e 06     ld   a,(ix+$06)
0a4b: dd be 05     cp   (ix+$05)
0a4e: c0           ret  nz
0a4f: af           xor  a
0a50: dd 77 06     ld   (ix+$06),a
0a53: 21 ff e1     ld   hl,$E1FF
0a56: dd 46 04     ld   b,(ix+$04)
0a59: cd 0b 05     call $050B
0a5c: 3a fe e1     ld   a,($E1FE)
0a5f: a7           and  a
0a60: 20 06        jr   nz,$0A68
0a62: 3a ff e1     ld   a,($E1FF)
0a65: fe 09        cp   $09
0a67: d8           ret  c
0a68: 21 00 09     ld   hl,$0900
0a6b: 22 fe e1     ld   ($E1FE),hl
0a6e: 3e 03        ld   a,$03
0a70: cd 7b 03     call $037B
0a73: c9           ret
0a74: 7e           ld   a,(hl)
0a75: a7           and  a
0a76: c8           ret  z
0a77: 35           dec  (hl)
0a78: 7b           ld   a,e
0a79: cd 5b 03     call $035B
0a7c: cd 0c 03     call $030C
0a7f: 7b           ld   a,e
0a80: cd 86 03     call $0386
0a83: cd 0c 03     call $030C
0a86: c9           ret
0a87: 31 40 e3     ld   sp,$E340
0a8a: fb           ei
0a8b: af           xor  a
0a8c: 32 10 e0     ld   ($E010),a
0a8f: 32 80 e0     ld   ($E080),a
0a92: 16 03        ld   d,$03
0a94: cd d0 03     call $03D0
0a97: 16 02        ld   d,$02
0a99: cd d0 03     call $03D0
0a9c: cd 04 03     call $0304
0a9f: 3e 06        ld   a,$06
0aa1: cd 65 03     call $0365
0aa4: 00           nop
0aa5: 00           nop
0aa6: 00           nop
0aa7: 3a 09 e0     ld   a,($E009)
0aaa: e6 0f        and  $0F
0aac: 32 70 e0     ld   ($E070),a
0aaf: d3 07        out  ($07),a
0ab1: cd 24 03     call $0324
0ab4: e5           push hl
0ab5: 21 b8 0a     ld   hl,$0AB8
0ab8: d5           push de
0ab9: 3a 70 e0     ld   a,($E070)
0abc: 5f           ld   e,a
0abd: 16 00        ld   d,$00
0abf: 19           add  hl,de
0ac0: 56           ld   d,(hl)
0ac1: db 07        in   a,($07)
0ac3: ba           cp   d
0ac4: 00           nop
0ac5: 00           nop
0ac6: d1           pop  de
0ac7: e1           pop  hl
0ac8: 31 40 e3     ld   sp,$E340
0acb: fb           ei
0acc: 3e 40        ld   a,$40
0ace: cd 86 03     call $0386
0ad1: 3a 0a e0     ld   a,($E00A)
0ad4: a7           and  a
0ad5: 28 05        jr   z,$0ADC
0ad7: 3e 40        ld   a,$40
0ad9: cd 5b 03     call $035B
0adc: 3e 06        ld   a,$06
0ade: cd 65 03     call $0365
0ae1: 16 03        ld   d,$03
0ae3: cd d0 03     call $03D0
0ae6: 16 02        ld   d,$02
0ae8: cd d0 03     call $03D0
0aeb: cd 04 03     call $0304
0aee: cd 25 0c     call $0C25
0af1: af           xor  a
0af2: 32 14 e0     ld   ($E014),a
0af5: cd e9 0b     call $0BE9
0af8: 16 00        ld   d,$00
0afa: 1e 00        ld   e,$00
0afc: cd d0 03     call $03D0
0aff: 1e 01        ld   e,$01
0b01: cd d0 03     call $03D0
0b04: 1e 02        ld   e,$02
0b06: cd d0 03     call $03D0
0b09: 1e 03        ld   e,$03
0b0b: cd d0 03     call $03D0
0b0e: 1e 09        ld   e,$09
0b10: cd d0 03     call $03D0
0b13: cd 37 05     call $0537
0b16: cd 3f 05     call $053F
0b19: cd 47 05     call $0547
0b1c: 3e 06        ld   a,$06
0b1e: cd 91 03     call $0391
0b21: af           xor  a
0b22: 32 10 e0     ld   ($E010),a
0b25: 21 80 e0     ld   hl,$E080
0b28: 34           inc  (hl)
0b29: 16 00        ld   d,$00
0b2b: 1e 0a        ld   e,$0A
0b2d: cd d0 03     call $03D0
0b30: 1c           inc  e
0b31: cd d0 03     call $03D0
0b34: 1c           inc  e
0b35: cd d0 03     call $03D0
0b38: 1c           inc  e
0b39: cd d0 03     call $03D0
0b3c: 1c           inc  e
0b3d: cd d0 03     call $03D0
0b40: 1c           inc  e
0b41: cd d0 03     call $03D0
0b44: 16 04        ld   d,$04
0b46: cd d0 03     call $03D0
0b49: 3e 07        ld   a,$07
0b4b: cd 3e 03     call $033E
0b4e: e5           push hl
0b4f: c5           push bc
0b50: 21 f7 5c     ld   hl,$5CF7
0b53: 06 21        ld   b,$21
0b55: af           xor  a
0b56: 86           add  a,(hl)
0b57: 23           inc  hl
0b58: 10 fc        djnz $0B56
0b5a: fe a4        cp   $A4
0b5c: 00           nop
0b5d: 00           nop
0b5e: c1           pop  bc
0b5f: e1           pop  hl
0b60: 3a e3 e0     ld   a,($E0E3)
0b63: d3 01        out  ($01),a
0b65: 21 00 d2     ld   hl,$D200
0b68: 11 01 d2     ld   de,$D201
0b6b: 01 7f 01     ld   bc,$017F
0b6e: 36 20        ld   (hl),$20
0b70: ed b0        ldir
0b72: 21 00 d6     ld   hl,$D600
0b75: 11 01 d6     ld   de,$D601
0b78: 01 7f 01     ld   bc,$017F
0b7b: 36 00        ld   (hl),$00
0b7d: ed b0        ldir
0b7f: 11 08 00     ld   de,$0008
0b82: cd d0 03     call $03D0
0b85: 3e 07        ld   a,$07
0b87: 01 3d 11     ld   bc,$113D
0b8a: cd f6 00     call $00F6
0b8d: 3a 80 e0     ld   a,($E080)
0b90: e6 01        and  $01
0b92: ca b1 0b     jp   z,$0BB1
0b95: 3e 07        ld   a,$07
0b97: cd 3e 03     call $033E
0b9a: 3e 07        ld   a,$07
0b9c: cd 09 01     call $0109
0b9f: 11 04 01     ld   de,$0104
0ba2: cd d0 03     call $03D0
0ba5: 11 08 01     ld   de,$0108
0ba8: cd d0 03     call $03D0
0bab: cd 04 03     call $0304
0bae: c3 21 0b     jp   $0B21
0bb1: 16 01        ld   d,$01
0bb3: 1e 09        ld   e,$09
0bb5: cd d0 03     call $03D0
0bb8: 21 00 b0     ld   hl,$B000
0bbb: 22 16 e0     ld   ($E016),hl
0bbe: 3e 01        ld   a,$01
0bc0: 32 18 e0     ld   ($E018),a
0bc3: c3 24 13     jp   $1324
0bc6: 21 a0 d0     ld   hl,$D0A0
0bc9: 11 70 0c     ld   de,$0C70
0bcc: 0e 0e        ld   c,$0E
0bce: 06 20        ld   b,$20
0bd0: e5           push hl
0bd1: 1a           ld   a,(de)
0bd2: 77           ld   (hl),a
0bd3: cb d4        set  2,h
0bd5: 13           inc  de
0bd6: 1a           ld   a,(de)
0bd7: 77           ld   (hl),a
0bd8: cb 94        res  2,h
0bda: 13           inc  de
0bdb: 23           inc  hl
0bdc: 10 f3        djnz $0BD1
0bde: e1           pop  hl
0bdf: d5           push de
0be0: 11 20 00     ld   de,$0020
0be3: 19           add  hl,de
0be4: d1           pop  de
0be5: 0d           dec  c
0be6: 20 e6        jr   nz,$0BCE
0be8: c9           ret
0be9: 3e 06        ld   a,$06
0beb: cd 65 03     call $0365
0bee: 3a 14 e0     ld   a,($E014)
0bf1: e6 02        and  $02
0bf3: c2 1b 0c     jp   nz,$0C1B
0bf6: 3e 06        ld   a,$06
0bf8: cd 4b 03     call $034B
0bfb: cd 16 80     call $8016
0bfe: db 00        in   a,($00)
0c00: e6 04        and  $04
0c02: 20 0c        jr   nz,$0C10
0c04: d3 02        out  ($02),a
0c06: 2a 12 e0     ld   hl,($E012)
0c09: 11 fa ff     ld   de,$FFFA
0c0c: 19           add  hl,de
0c0d: 22 12 e0     ld   ($E012),hl
0c10: 3e 00        ld   a,$00
0c12: cd 4b 03     call $034B
0c15: cd 00 03     call $0300
0c18: c3 ee 0b     jp   $0BEE
0c1b: 3e 06        ld   a,$06
0c1d: cd 91 03     call $0391
0c20: af           xor  a
0c21: 32 14 e0     ld   ($E014),a
0c24: c9           ret
0c25: 21 00 00     ld   hl,$0000
0c28: 22 30 e0     ld   ($E030),hl
0c2b: 21 ff f8     ld   hl,$F8FF
0c2e: 22 32 e0     ld   ($E032),hl
0c31: 3e 06        ld   a,$06
0c33: cd 4b 03     call $034B
0c36: 3e 00        ld   a,$00
0c38: cd 6f 03     call $036F
0c3b: 21 75 a4     ld   hl,$A475
0c3e: 11 00 c0     ld   de,$C000
0c41: 01 00 02     ld   bc,$0200
0c44: ed b0        ldir
0c46: c9           ret
0c47: 21 f0 0f     ld   hl,$0FF0
0c4a: 5e           ld   e,(hl)
0c4b: 23           inc  hl
0c4c: 56           ld   d,(hl)
0c4d: 42           ld   b,d
0c4e: 4b           ld   c,e
0c4f: eb           ex   de,hl
0c50: 13           inc  de
0c51: 1a           ld   a,(de)
0c52: fe 40        cp   $40
0c54: c8           ret  z
0c55: fe 2f        cp   $2F
0c57: ca 66 0c     jp   z,$0C66
0c5a: 77           ld   (hl),a
0c5b: cb d4        set  2,h
0c5d: 36 00        ld   (hl),$00
0c5f: cb 94        res  2,h
0c61: 23           inc  hl
0c62: 13           inc  de
0c63: c3 51 0c     jp   $0C51
0c66: 21 20 00     ld   hl,$0020
0c69: 09           add  hl,bc
0c6a: 44           ld   b,h
0c6b: 4d           ld   c,l
0c6c: 13           inc  de
0c6d: c3 51 0c     jp   $0C51
0c70: 00           nop
0c71: d6 01        sub  $01
0c73: d6 02        sub  $02
0c75: d6 03        sub  $03
0c77: d6 04        sub  $04
0c79: d6 05        sub  $05
0c7b: d6 06        sub  $06
0c7d: d6 07        sub  $07
0c7f: d6 08        sub  $08
0c81: d6 09        sub  $09
0c83: d7           rst  $10
0c84: 0a           ld   a,(bc)
0c85: d7           rst  $10
0c86: 0b           dec  bc
0c87: d7           rst  $10
0c88: 0c           inc  c
0c89: d7           rst  $10
0c8a: 0d           dec  c
0c8b: d7           rst  $10
0c8c: 0e d7        ld   c,$D7
0c8e: 0f           rrca
0c8f: d7           rst  $10
0c90: 00           nop
0c91: f7           rst  $30
0c92: 01 f7 02     ld   bc,$02F7
0c95: f7           rst  $30
0c96: 03           inc  bc
0c97: f7           rst  $30
0c98: 04           inc  b
0c99: f7           rst  $30
0c9a: 05           dec  b
0c9b: f7           rst  $30
0c9c: 06 f7        ld   b,$F7
0c9e: 07           rlca
0c9f: f7           rst  $30
0ca0: 08           ex   af,af'
0ca1: f7           rst  $30
0ca2: 09           add  hl,bc
0ca3: f7           rst  $30
0ca4: 0a           ld   a,(bc)
0ca5: f7           rst  $30
0ca6: 0b           dec  bc
0ca7: f7           rst  $30
0ca8: 0c           inc  c
0ca9: f7           rst  $30
0caa: 0d           dec  c
0cab: f7           rst  $30
0cac: 0e f7        ld   c,$F7
0cae: 0f           rrca
0caf: f7           rst  $30
0cb0: 10 d6        djnz $0C88
0cb2: 11 d6 12     ld   de,$12D6
0cb5: d6 13        sub  $13
0cb7: d6 14        sub  $14
0cb9: d6 15        sub  $15
0cbb: d6 16        sub  $16
0cbd: d6 17        sub  $17
0cbf: d6 18        sub  $18
0cc1: d6 19        sub  $19
0cc3: d7           rst  $10
0cc4: 1a           ld   a,(de)
0cc5: d7           rst  $10
0cc6: 1b           dec  de
0cc7: d7           rst  $10
0cc8: 1c           inc  e
0cc9: d7           rst  $10
0cca: 1d           dec  e
0ccb: d7           rst  $10
0ccc: 1e d7        ld   e,$D7
0cce: 1f           rra
0ccf: d7           rst  $10
0cd0: 10 f7        djnz $0CC9
0cd2: 11 f7 12     ld   de,$12F7
0cd5: f7           rst  $30
0cd6: 13           inc  de
0cd7: f7           rst  $30
0cd8: 14           inc  d
0cd9: f7           rst  $30
0cda: 15           dec  d
0cdb: f7           rst  $30
0cdc: 16 f7        ld   d,$F7
0cde: 17           rla
0cdf: f7           rst  $30
0ce0: 18 f7        jr   $0CD9
0ce2: 19           add  hl,de
0ce3: f7           rst  $30
0ce4: 1a           ld   a,(de)
0ce5: f7           rst  $30
0ce6: 1b           dec  de
0ce7: f7           rst  $30
0ce8: 1c           inc  e
0ce9: f7           rst  $30
0cea: 1d           dec  e
0ceb: f7           rst  $30
0cec: 1e f7        ld   e,$F7
0cee: 1f           rra
0cef: f7           rst  $30
0cf0: 20 d6        jr   nz,$0CC8
0cf2: 21 d6 22     ld   hl,$22D6
0cf5: d6 23        sub  $23
0cf7: d6 24        sub  $24
0cf9: d6 25        sub  $25
0cfb: d6 26        sub  $26
0cfd: d6 27        sub  $27
0cff: d6 28        sub  $28
0d01: d6 29        sub  $29
0d03: d7           rst  $10
0d04: 2a d7 2b     ld   hl,($2BD7)
0d07: d7           rst  $10
0d08: 2c           inc  l
0d09: d7           rst  $10
0d0a: 2d           dec  l
0d0b: d7           rst  $10
0d0c: 2e d7        ld   l,$D7
0d0e: 2f           cpl
0d0f: d7           rst  $10
0d10: 20 f7        jr   nz,$0D09
0d12: 21 f7 22     ld   hl,$22F7
0d15: f7           rst  $30
0d16: 23           inc  hl
0d17: f7           rst  $30
0d18: 24           inc  h
0d19: f7           rst  $30
0d1a: 25           dec  h
0d1b: f7           rst  $30
0d1c: 26 f7        ld   h,$F7
0d1e: 27           daa
0d1f: f7           rst  $30
0d20: 28 f7        jr   z,$0D19
0d22: 29           add  hl,hl
0d23: f7           rst  $30
0d24: 2a f7 2b     ld   hl,($2BF7)
0d27: f7           rst  $30
0d28: 2c           inc  l
0d29: f7           rst  $30
0d2a: 2d           dec  l
0d2b: f7           rst  $30
0d2c: 2e f7        ld   l,$F7
0d2e: 2f           cpl
0d2f: f7           rst  $30
0d30: 30 d6        jr   nc,$0D08
0d32: 31 d6 32     ld   sp,$32D6
0d35: d6 33        sub  $33
0d37: d6 34        sub  $34
0d39: d6 35        sub  $35
0d3b: d6 36        sub  $36
0d3d: d6 37        sub  $37
0d3f: d6 38        sub  $38
0d41: d6 39        sub  $39
0d43: d7           rst  $10
0d44: 3a d7 3b     ld   a,($3BD7)
0d47: d7           rst  $10
0d48: 3c           inc  a
0d49: d7           rst  $10
0d4a: 3d           dec  a
0d4b: d7           rst  $10
0d4c: 3e d7        ld   a,$D7
0d4e: 3f           ccf
0d4f: d7           rst  $10
0d50: 30 f7        jr   nc,$0D49
0d52: 31 f7 32     ld   sp,$32F7
0d55: f7           rst  $30
0d56: 33           inc  sp
0d57: f7           rst  $30
0d58: 34           inc  (hl)
0d59: f7           rst  $30
0d5a: 35           dec  (hl)
0d5b: f7           rst  $30
0d5c: 36 f7        ld   (hl),$F7
0d5e: 37           scf
0d5f: f7           rst  $30
0d60: 38 f7        jr   c,$0D59
0d62: 39           add  hl,sp
0d63: f7           rst  $30
0d64: 3a f7 3b     ld   a,($3BF7)
0d67: f7           rst  $30
0d68: 3c           inc  a
0d69: f7           rst  $30
0d6a: 3d           dec  a
0d6b: f7           rst  $30
0d6c: 3e f7        ld   a,$F7
0d6e: 3f           ccf
0d6f: f7           rst  $30
0d70: 40           ld   b,b
0d71: d6 41        sub  $41
0d73: d6 42        sub  $42
0d75: d6 43        sub  $43
0d77: d6 44        sub  $44
0d79: d6 45        sub  $45
0d7b: d6 46        sub  $46
0d7d: d6 47        sub  $47
0d7f: d6 48        sub  $48
0d81: d6 49        sub  $49
0d83: d7           rst  $10
0d84: 4a           ld   c,d
0d85: d7           rst  $10
0d86: 4b           ld   c,e
0d87: d7           rst  $10
0d88: 4c           ld   c,h
0d89: d7           rst  $10
0d8a: 4d           ld   c,l
0d8b: d7           rst  $10
0d8c: 4e           ld   c,(hl)
0d8d: d7           rst  $10
0d8e: 4f           ld   c,a
0d8f: d7           rst  $10
0d90: 40           ld   b,b
0d91: f7           rst  $30
0d92: 41           ld   b,c
0d93: f7           rst  $30
0d94: 42           ld   b,d
0d95: f7           rst  $30
0d96: 43           ld   b,e
0d97: f7           rst  $30
0d98: 44           ld   b,h
0d99: f7           rst  $30
0d9a: 45           ld   b,l
0d9b: f7           rst  $30
0d9c: 46           ld   b,(hl)
0d9d: f7           rst  $30
0d9e: 47           ld   b,a
0d9f: f7           rst  $30
0da0: 48           ld   c,b
0da1: f7           rst  $30
0da2: 49           ld   c,c
0da3: f7           rst  $30
0da4: 4a           ld   c,d
0da5: f7           rst  $30
0da6: 4b           ld   c,e
0da7: f7           rst  $30
0da8: 4c           ld   c,h
0da9: f7           rst  $30
0daa: 4d           ld   c,l
0dab: f7           rst  $30
0dac: 4e           ld   c,(hl)
0dad: f7           rst  $30
0dae: 4f           ld   c,a
0daf: f7           rst  $30
0db0: 50           ld   d,b
0db1: d6 51        sub  $51
0db3: d6 52        sub  $52
0db5: d6 53        sub  $53
0db7: d6 54        sub  $54
0db9: d6 55        sub  $55
0dbb: d6 56        sub  $56
0dbd: d6 57        sub  $57
0dbf: d6 58        sub  $58
0dc1: d6 59        sub  $59
0dc3: d7           rst  $10
0dc4: 5a           ld   e,d
0dc5: d7           rst  $10
0dc6: 5b           ld   e,e
0dc7: d7           rst  $10
0dc8: 5c           ld   e,h
0dc9: d7           rst  $10
0dca: 5d           ld   e,l
0dcb: d7           rst  $10
0dcc: 5e           ld   e,(hl)
0dcd: d7           rst  $10
0dce: 5f           ld   e,a
0dcf: d7           rst  $10
0dd0: 50           ld   d,b
0dd1: f7           rst  $30
0dd2: 51           ld   d,c
0dd3: f7           rst  $30
0dd4: 52           ld   d,d
0dd5: f7           rst  $30
0dd6: 53           ld   d,e
0dd7: f7           rst  $30
0dd8: 54           ld   d,h
0dd9: f7           rst  $30
0dda: 55           ld   d,l
0ddb: f7           rst  $30
0ddc: 56           ld   d,(hl)
0ddd: f7           rst  $30
0dde: 57           ld   d,a
0ddf: f7           rst  $30
0de0: 58           ld   e,b
0de1: f7           rst  $30
0de2: 59           ld   e,c
0de3: f7           rst  $30
0de4: 5a           ld   e,d
0de5: f7           rst  $30
0de6: 5b           ld   e,e
0de7: f7           rst  $30
0de8: 5c           ld   e,h
0de9: f7           rst  $30
0dea: 5d           ld   e,l
0deb: f7           rst  $30
0dec: 5e           ld   e,(hl)
0ded: f7           rst  $30
0dee: 5f           ld   e,a
0def: f7           rst  $30
0df0: 60           ld   h,b
0df1: d6 61        sub  $61
0df3: d6 62        sub  $62
0df5: d6 63        sub  $63
0df7: d6 64        sub  $64
0df9: d6 65        sub  $65
0dfb: d6 66        sub  $66
0dfd: d6 67        sub  $67
0dff: d6 68        sub  $68
0e01: d6 69        sub  $69
0e03: d7           rst  $10
0e04: 6a           ld   l,d
0e05: d7           rst  $10
0e06: 6b           ld   l,e
0e07: d7           rst  $10
0e08: 6c           ld   l,h
0e09: d7           rst  $10
0e0a: 6d           ld   l,l
0e0b: d7           rst  $10
0e0c: 6e           ld   l,(hl)
0e0d: d7           rst  $10
0e0e: 6f           ld   l,a
0e0f: d7           rst  $10
0e10: 60           ld   h,b
0e11: f7           rst  $30
0e12: 61           ld   h,c
0e13: f7           rst  $30
0e14: 62           ld   h,d
0e15: f7           rst  $30
0e16: 63           ld   h,e
0e17: f7           rst  $30
0e18: 64           ld   h,h
0e19: f7           rst  $30
0e1a: 65           ld   h,l
0e1b: f7           rst  $30
0e1c: 66           ld   h,(hl)
0e1d: f7           rst  $30
0e1e: 67           ld   h,a
0e1f: f7           rst  $30
0e20: 68           ld   l,b
0e21: f7           rst  $30
0e22: 69           ld   l,c
0e23: f7           rst  $30
0e24: 6a           ld   l,d
0e25: f7           rst  $30
0e26: 6b           ld   l,e
0e27: f7           rst  $30
0e28: 6c           ld   l,h
0e29: f7           rst  $30
0e2a: 6d           ld   l,l
0e2b: f7           rst  $30
0e2c: 6e           ld   l,(hl)
0e2d: f7           rst  $30
0e2e: 6f           ld   l,a
0e2f: f7           rst  $30
0e30: 70           ld   (hl),b
0e31: d6 71        sub  $71
0e33: d6 72        sub  $72
0e35: d6 73        sub  $73
0e37: d6 74        sub  $74
0e39: d6 75        sub  $75
0e3b: d6 76        sub  $76
0e3d: d6 77        sub  $77
0e3f: d6 78        sub  $78
0e41: d6 79        sub  $79
0e43: d7           rst  $10
0e44: 7a           ld   a,d
0e45: d7           rst  $10
0e46: 7b           ld   a,e
0e47: d7           rst  $10
0e48: 7c           ld   a,h
0e49: d7           rst  $10
0e4a: 7d           ld   a,l
0e4b: d7           rst  $10
0e4c: 7e           ld   a,(hl)
0e4d: d7           rst  $10
0e4e: 7f           ld   a,a
0e4f: d7           rst  $10
0e50: 70           ld   (hl),b
0e51: f7           rst  $30
0e52: 71           ld   (hl),c
0e53: f7           rst  $30
0e54: 72           ld   (hl),d
0e55: f7           rst  $30
0e56: 73           ld   (hl),e
0e57: f7           rst  $30
0e58: 74           ld   (hl),h
0e59: f7           rst  $30
0e5a: 75           ld   (hl),l
0e5b: f7           rst  $30
0e5c: 76           halt
0e5d: f7           rst  $30
0e5e: 77           ld   (hl),a
0e5f: f7           rst  $30
0e60: 78           ld   a,b
0e61: f7           rst  $30
0e62: 79           ld   a,c
0e63: f7           rst  $30
0e64: 7a           ld   a,d
0e65: f7           rst  $30
0e66: 7b           ld   a,e
0e67: f7           rst  $30
0e68: 7c           ld   a,h
0e69: f7           rst  $30
0e6a: 7d           ld   a,l
0e6b: f7           rst  $30
0e6c: 7e           ld   a,(hl)
0e6d: f7           rst  $30
0e6e: 7f           ld   a,a
0e6f: f7           rst  $30
0e70: 80           add  a,b
0e71: d6 81        sub  $81
0e73: d6 82        sub  $82
0e75: d6 83        sub  $83
0e77: d6 84        sub  $84
0e79: d6 85        sub  $85
0e7b: d6 86        sub  $86
0e7d: d6 87        sub  $87
0e7f: d6 88        sub  $88
0e81: d7           rst  $10
0e82: 89           adc  a,c
0e83: d7           rst  $10
0e84: 8a           adc  a,d
0e85: d7           rst  $10
0e86: 8b           adc  a,e
0e87: d7           rst  $10
0e88: 8c           adc  a,h
0e89: d7           rst  $10
0e8a: 8d           adc  a,l
0e8b: d7           rst  $10
0e8c: 8e           adc  a,(hl)
0e8d: d7           rst  $10
0e8e: 8f           adc  a,a
0e8f: d7           rst  $10
0e90: 80           add  a,b
0e91: f7           rst  $30
0e92: 81           add  a,c
0e93: f7           rst  $30
0e94: 82           add  a,d
0e95: f7           rst  $30
0e96: 83           add  a,e
0e97: f7           rst  $30
0e98: 84           add  a,h
0e99: f7           rst  $30
0e9a: 85           add  a,l
0e9b: f7           rst  $30
0e9c: 86           add  a,(hl)
0e9d: f7           rst  $30
0e9e: 87           add  a,a
0e9f: f7           rst  $30
0ea0: 88           adc  a,b
0ea1: f7           rst  $30
0ea2: 89           adc  a,c
0ea3: f7           rst  $30
0ea4: 8a           adc  a,d
0ea5: f7           rst  $30
0ea6: 8b           adc  a,e
0ea7: f7           rst  $30
0ea8: 8c           adc  a,h
0ea9: f7           rst  $30
0eaa: 8d           adc  a,l
0eab: f7           rst  $30
0eac: 8e           adc  a,(hl)
0ead: f7           rst  $30
0eae: 8f           adc  a,a
0eaf: f7           rst  $30
0eb0: 90           sub  b
0eb1: d6 91        sub  $91
0eb3: d6 92        sub  $92
0eb5: d6 93        sub  $93
0eb7: d6 94        sub  $94
0eb9: d6 95        sub  $95
0ebb: d6 96        sub  $96
0ebd: d6 97        sub  $97
0ebf: d7           rst  $10
0ec0: 98           sbc  a,b
0ec1: d7           rst  $10
0ec2: 99           sbc  a,c
0ec3: d7           rst  $10
0ec4: 9a           sbc  a,d
0ec5: d7           rst  $10
0ec6: 9b           sbc  a,e
0ec7: d7           rst  $10
0ec8: 9c           sbc  a,h
0ec9: d7           rst  $10
0eca: 9d           sbc  a,l
0ecb: d7           rst  $10
0ecc: 9e           sbc  a,(hl)
0ecd: d7           rst  $10
0ece: 9f           sbc  a,a
0ecf: d7           rst  $10
0ed0: 90           sub  b
0ed1: f7           rst  $30
0ed2: 91           sub  c
0ed3: f7           rst  $30
0ed4: 92           sub  d
0ed5: f7           rst  $30
0ed6: 93           sub  e
0ed7: f7           rst  $30
0ed8: 94           sub  h
0ed9: f7           rst  $30
0eda: 95           sub  l
0edb: f7           rst  $30
0edc: 96           sub  (hl)
0edd: f7           rst  $30
0ede: 97           sub  a
0edf: f7           rst  $30
0ee0: 98           sbc  a,b
0ee1: f7           rst  $30
0ee2: 99           sbc  a,c
0ee3: f7           rst  $30
0ee4: 9a           sbc  a,d
0ee5: f7           rst  $30
0ee6: 9b           sbc  a,e
0ee7: f7           rst  $30
0ee8: 9c           sbc  a,h
0ee9: f7           rst  $30
0eea: 9d           sbc  a,l
0eeb: f7           rst  $30
0eec: 9e           sbc  a,(hl)
0eed: f7           rst  $30
0eee: 9f           sbc  a,a
0eef: f7           rst  $30
0ef0: a0           and  b
0ef1: d6 a1        sub  $A1
0ef3: d6 a2        sub  $A2
0ef5: d6 a3        sub  $A3
0ef7: d6 a4        sub  $A4
0ef9: d6 a5        sub  $A5
0efb: d6 a6        sub  $A6
0efd: d7           rst  $10
0efe: a7           and  a
0eff: d7           rst  $10
0f00: a8           xor  b
0f01: d7           rst  $10
0f02: a9           xor  c
0f03: d7           rst  $10
0f04: aa           xor  d
0f05: d7           rst  $10
0f06: ab           xor  e
0f07: d7           rst  $10
0f08: ac           xor  h
0f09: d7           rst  $10
0f0a: ad           xor  l
0f0b: d7           rst  $10
0f0c: ae           xor  (hl)
0f0d: d7           rst  $10
0f0e: af           xor  a
0f0f: d7           rst  $10
0f10: a0           and  b
0f11: f7           rst  $30
0f12: a1           and  c
0f13: f7           rst  $30
0f14: a2           and  d
0f15: f7           rst  $30
0f16: a3           and  e
0f17: f7           rst  $30
0f18: a4           and  h
0f19: f7           rst  $30
0f1a: a5           and  l
0f1b: f7           rst  $30
0f1c: a6           and  (hl)
0f1d: f7           rst  $30
0f1e: a7           and  a
0f1f: f7           rst  $30
0f20: a8           xor  b
0f21: f7           rst  $30
0f22: a9           xor  c
0f23: f7           rst  $30
0f24: aa           xor  d
0f25: f7           rst  $30
0f26: ab           xor  e
0f27: f7           rst  $30
0f28: ac           xor  h
0f29: f7           rst  $30
0f2a: ad           xor  l
0f2b: f7           rst  $30
0f2c: ae           xor  (hl)
0f2d: f7           rst  $30
0f2e: af           xor  a
0f2f: f7           rst  $30
0f30: b0           or   b
0f31: d6 b1        sub  $B1
0f33: d6 b2        sub  $B2
0f35: d6 b3        sub  $B3
0f37: d6 b4        sub  $B4
0f39: d6 b5        sub  $B5
0f3b: d6 b6        sub  $B6
0f3d: d7           rst  $10
0f3e: b7           or   a
0f3f: d7           rst  $10
0f40: b8           cp   b
0f41: d7           rst  $10
0f42: b9           cp   c
0f43: d7           rst  $10
0f44: ba           cp   d
0f45: d7           rst  $10
0f46: bb           cp   e
0f47: d7           rst  $10
0f48: bc           cp   h
0f49: d7           rst  $10
0f4a: bd           cp   l
0f4b: d7           rst  $10
0f4c: be           cp   (hl)
0f4d: d7           rst  $10
0f4e: bf           cp   a
0f4f: d7           rst  $10
0f50: b0           or   b
0f51: f7           rst  $30
0f52: b1           or   c
0f53: f7           rst  $30
0f54: b2           or   d
0f55: f7           rst  $30
0f56: b3           or   e
0f57: f7           rst  $30
0f58: b4           or   h
0f59: f7           rst  $30
0f5a: b5           or   l
0f5b: f7           rst  $30
0f5c: b6           or   (hl)
0f5d: f7           rst  $30
0f5e: b7           or   a
0f5f: f7           rst  $30
0f60: b8           cp   b
0f61: f7           rst  $30
0f62: b9           cp   c
0f63: f7           rst  $30
0f64: ba           cp   d
0f65: f7           rst  $30
0f66: bb           cp   e
0f67: f7           rst  $30
0f68: bc           cp   h
0f69: f7           rst  $30
0f6a: bd           cp   l
0f6b: f7           rst  $30
0f6c: be           cp   (hl)
0f6d: f7           rst  $30
0f6e: bf           cp   a
0f6f: f7           rst  $30
0f70: c0           ret  nz
0f71: d7           rst  $10
0f72: c1           pop  bc
0f73: d7           rst  $10
0f74: c2 d7 c3     jp   nz,$C3D7
0f77: d7           rst  $10
0f78: c4 d7 c5     call nz,$C5D7
0f7b: d7           rst  $10
0f7c: c6 d7        add  a,$D7
0f7e: c7           rst  $00
0f7f: d7           rst  $10
0f80: c8           ret  z
0f81: d7           rst  $10
0f82: c9           ret
0f83: d7           rst  $10
0f84: ca d7 cb     jp   z,$CBD7
0f87: d7           rst  $10
0f88: cc d7 cd     call z,$CDD7
0f8b: d7           rst  $10
0f8c: ce d7        adc  a,$D7
0f8e: cf           rst  $08
0f8f: d7           rst  $10
0f90: c0           ret  nz
0f91: f7           rst  $30
0f92: c1           pop  bc
0f93: f7           rst  $30
0f94: c2 f7 c3     jp   nz,$C3F7
0f97: f7           rst  $30
0f98: c4 f7 c5     call nz,$C5F7
0f9b: f7           rst  $30
0f9c: c6 f7        add  a,$F7
0f9e: c7           rst  $00
0f9f: f7           rst  $30
0fa0: c8           ret  z
0fa1: f7           rst  $30
0fa2: c9           ret
0fa3: f7           rst  $30
0fa4: ca f7 cb     jp   z,$CBF7
0fa7: f7           rst  $30
0fa8: cc f7 cd     call z,$CDF7
0fab: f7           rst  $30
0fac: ce f7        adc  a,$F7
0fae: cf           rst  $08
0faf: f7           rst  $30
0fb0: d0           ret  nc
0fb1: d7           rst  $10
0fb2: d1           pop  de
0fb3: d7           rst  $10
0fb4: d2 d7 d3     jp   nc,$D3D7
0fb7: d7           rst  $10
0fb8: d4 d7 d5     call nc,$D5D7
0fbb: d7           rst  $10
0fbc: d6 d7        sub  $D7
0fbe: d7           rst  $10
0fbf: d7           rst  $10
0fc0: d8           ret  c
0fc1: d7           rst  $10
0fc2: d9           exx
0fc3: d7           rst  $10
0fc4: da d7 db     jp   c,$DBD7
0fc7: d7           rst  $10
0fc8: dc d7 dd     call c,$DDD7
0fcb: d7           rst  $10
0fcc: de d7        sbc  a,$D7
0fce: df           rst  $18
0fcf: d7           rst  $10
0fd0: d0           ret  nc
0fd1: f7           rst  $30
0fd2: d1           pop  de
0fd3: f7           rst  $30
0fd4: d2 f7 d3     jp   nc,$D3F7
0fd7: f7           rst  $30
0fd8: d4 f7 d5     call nc,$D5F7
0fdb: f7           rst  $30
0fdc: d6 f7        sub  $F7
0fde: d7           rst  $10
0fdf: f7           rst  $30
0fe0: d8           ret  c
0fe1: f7           rst  $30
0fe2: d9           exx
0fe3: f7           rst  $30
0fe4: da f7 db     jp   c,$DBF7
0fe7: f7           rst  $30
0fe8: dc f7 dd     call c,$DDF7
0feb: f7           rst  $30
0fec: de f7        sbc  a,$F7
0fee: df           rst  $18
0fef: f7           rst  $30
0ff0: c2 d0 20     jp   nz,$20D0
0ff3: 20 20        jr   nz,$1015
0ff5: 20 20        jr   nz,$1017
0ff7: 20 20        jr   nz,$1019
0ff9: 20 20        jr   nz,$101B
0ffb: 20 57        jr   nz,$1054
0ffd: 41           ld   b,c
0ffe: 52           ld   d,d
0fff: 4e           ld   c,(hl)
1000: 49           ld   c,c
1001: 4e           ld   c,(hl)
1002: 47           ld   b,a
1003: 2f           cpl
1004: 2f           cpl
1005: 49           ld   c,c
1006: 46           ld   b,(hl)
1007: 20 59        jr   nz,$1062
1009: 4f           ld   c,a
100a: 55           ld   d,l
100b: 20 41        jr   nz,$104E
100d: 52           ld   d,d
100e: 45           ld   b,l
100f: 20 50        jr   nz,$1061
1011: 4c           ld   c,h
1012: 41           ld   b,c
1013: 59           ld   e,c
1014: 49           ld   c,c
1015: 4e           ld   c,(hl)
1016: 47           ld   b,a
1017: 20 54        jr   nz,$106D
1019: 48           ld   c,b
101a: 49           ld   c,c
101b: 53           ld   d,e
101c: 20 56        jr   nz,$1074
101e: 49           ld   c,c
101f: 44           ld   b,h
1020: 45           ld   b,l
1021: 4f           ld   c,a
1022: 2f           cpl
1023: 47           ld   b,a
1024: 41           ld   b,c
1025: 4d           ld   c,l
1026: 45           ld   b,l
1027: 20 4f        jr   nz,$1078
1029: 55           ld   d,l
102a: 54           ld   d,h
102b: 53           ld   d,e
102c: 49           ld   c,c
102d: 44           ld   b,h
102e: 45           ld   b,l
102f: 20 54        jr   nz,$1085
1031: 48           ld   c,b
1032: 45           ld   b,l
1033: 20 43        jr   nz,$1078
1035: 4f           ld   c,a
1036: 55           ld   d,l
1037: 4e           ld   c,(hl)
1038: 54           ld   d,h
1039: 52           ld   d,d
103a: 59           ld   e,c
103b: 20 4f        jr   nz,$108C
103d: 46           ld   b,(hl)
103e: 2f           cpl
103f: 54           ld   d,h
1040: 48           ld   c,b
1041: 45           ld   b,l
1042: 20 55        jr   nz,$1099
1044: 4e           ld   c,(hl)
1045: 49           ld   c,c
1046: 54           ld   d,h
1047: 45           ld   b,l
1048: 44           ld   b,h
1049: 20 53        jr   nz,$109E
104b: 54           ld   d,h
104c: 41           ld   b,c
104d: 54           ld   d,h
104e: 45           ld   b,l
104f: 53           ld   d,e
1050: 20 4f        jr   nz,$10A1
1052: 46           ld   b,(hl)
1053: 20 41        jr   nz,$1096
1055: 4d           ld   c,l
1056: 45           ld   b,l
1057: 52           ld   d,d
1058: 49           ld   c,c
1059: 43           ld   b,e
105a: 41           ld   b,c
105b: 2f           cpl
105c: 41           ld   b,c
105d: 4e           ld   c,(hl)
105e: 44           ld   b,h
105f: 20 43        jr   nz,$10A4
1061: 41           ld   b,c
1062: 4e           ld   c,(hl)
1063: 41           ld   b,c
1064: 44           ld   b,h
1065: 41           ld   b,c
1066: 2c           inc  l
1067: 20 59        jr   nz,$10C2
1069: 4f           ld   c,a
106a: 55           ld   d,l
106b: 20 41        jr   nz,$10AE
106d: 52           ld   d,d
106e: 45           ld   b,l
106f: 20 49        jr   nz,$10BA
1071: 4e           ld   c,(hl)
1072: 56           ld   d,(hl)
1073: 4f           ld   c,a
1074: 4c           ld   c,h
1075: 56           ld   d,(hl)
1076: 45           ld   b,l
1077: 44           ld   b,h
1078: 2f           cpl
1079: 49           ld   c,c
107a: 4e           ld   c,(hl)
107b: 20 41        jr   nz,$10BE
107d: 20 43        jr   nz,$10C2
107f: 52           ld   d,d
1080: 49           ld   c,c
1081: 4d           ld   c,l
1082: 45           ld   b,l
1083: 2e 2f        ld   l,$2F
1085: 2f           cpl
1086: 2f           cpl
1087: 2f           cpl
1088: 20 20        jr   nz,$10AA
108a: 20 20        jr   nz,$10AC
108c: 20 20        jr   nz,$10AE
108e: 20 20        jr   nz,$10B0
1090: 20 20        jr   nz,$10B2
1092: 20 53        jr   nz,$10E7
1094: 54           ld   d,h
1095: 4f           ld   c,a
1096: 50           ld   d,b
1097: 2f           cpl
1098: 2f           cpl
1099: 55           ld   d,l
109a: 53           ld   d,e
109b: 45           ld   b,l
109c: 20 41        jr   nz,$10DF
109e: 4e           ld   c,(hl)
109f: 44           ld   b,h
10a0: 20 45        jr   nz,$10E7
10a2: 58           ld   e,b
10a3: 50           ld   d,b
10a4: 4f           ld   c,a
10a5: 52           ld   d,d
10a6: 54           ld   d,h
10a7: 20 4f        jr   nz,$10F8
10a9: 46           ld   b,(hl)
10aa: 20 54        jr   nz,$1100
10ac: 48           ld   c,b
10ad: 49           ld   c,c
10ae: 53           ld   d,e
10af: 20 56        jr   nz,$1107
10b1: 49           ld   c,c
10b2: 44           ld   b,h
10b3: 45           ld   b,l
10b4: 4f           ld   c,a
10b5: 2f           cpl
10b6: 47           ld   b,a
10b7: 41           ld   b,c
10b8: 4d           ld   c,l
10b9: 45           ld   b,l
10ba: 20 4f        jr   nz,$110B
10bc: 55           ld   d,l
10bd: 54           ld   d,h
10be: 53           ld   d,e
10bf: 49           ld   c,c
10c0: 44           ld   b,h
10c1: 45           ld   b,l
10c2: 20 54        jr   nz,$1118
10c4: 48           ld   c,b
10c5: 45           ld   b,l
10c6: 20 43        jr   nz,$110B
10c8: 4f           ld   c,a
10c9: 55           ld   d,l
10ca: 4e           ld   c,(hl)
10cb: 54           ld   d,h
10cc: 52           ld   d,d
10cd: 59           ld   e,c
10ce: 20 4f        jr   nz,$111F
10d0: 46           ld   b,(hl)
10d1: 2f           cpl
10d2: 54           ld   d,h
10d3: 48           ld   c,b
10d4: 45           ld   b,l
10d5: 20 55        jr   nz,$112C
10d7: 4e           ld   c,(hl)
10d8: 49           ld   c,c
10d9: 54           ld   d,h
10da: 45           ld   b,l
10db: 44           ld   b,h
10dc: 20 53        jr   nz,$1131
10de: 54           ld   d,h
10df: 41           ld   b,c
10e0: 54           ld   d,h
10e1: 45           ld   b,l
10e2: 53           ld   d,e
10e3: 20 4f        jr   nz,$1134
10e5: 46           ld   b,(hl)
10e6: 20 41        jr   nz,$1129
10e8: 4d           ld   c,l
10e9: 45           ld   b,l
10ea: 52           ld   d,d
10eb: 49           ld   c,c
10ec: 43           ld   b,e
10ed: 41           ld   b,c
10ee: 2f           cpl
10ef: 41           ld   b,c
10f0: 4e           ld   c,(hl)
10f1: 44           ld   b,h
10f2: 20 43        jr   nz,$1137
10f4: 41           ld   b,c
10f5: 4e           ld   c,(hl)
10f6: 41           ld   b,c
10f7: 44           ld   b,h
10f8: 41           ld   b,c
10f9: 20 49        jr   nz,$1144
10fb: 53           ld   d,e
10fc: 20 49        jr   nz,$1147
10fe: 4e           ld   c,(hl)
10ff: 20 56        jr   nz,$1157
1101: 49           ld   c,c
1102: 4f           ld   c,a
1103: 4c           ld   c,h
1104: 41           ld   b,c
1105: 54           ld   d,h
1106: 49           ld   c,c
1107: 4f           ld   c,a
1108: 4e           ld   c,(hl)
1109: 2f           cpl
110a: 4f           ld   c,a
110b: 46           ld   b,(hl)
110c: 20 43        jr   nz,$1151
110e: 4f           ld   c,a
110f: 50           ld   d,b
1110: 59           ld   e,c
1111: 52           ld   d,d
1112: 49           ld   c,c
1113: 47           ld   b,a
1114: 48           ld   c,b
1115: 54           ld   d,h
1116: 20 4c        jr   nz,$1164
1118: 41           ld   b,c
1119: 57           ld   d,a
111a: 53           ld   d,e
111b: 20 41        jr   nz,$115E
111d: 4e           ld   c,(hl)
111e: 44           ld   b,h
111f: 2f           cpl
1120: 43           ld   b,e
1121: 4f           ld   c,a
1122: 4e           ld   c,(hl)
1123: 53           ld   d,e
1124: 54           ld   d,h
1125: 49           ld   c,c
1126: 54           ld   d,h
1127: 55           ld   d,l
1128: 54           ld   d,h
1129: 45           ld   b,l
112a: 53           ld   d,e
112b: 20 41        jr   nz,$116E
112d: 20 43        jr   nz,$1172
112f: 52           ld   d,d
1130: 49           ld   c,c
1131: 4d           ld   c,l
1132: 49           ld   c,c
1133: 4e           ld   c,(hl)
1134: 41           ld   b,c
1135: 4c           ld   c,h
1136: 20 41        jr   nz,$1179
1138: 43           ld   b,e
1139: 54           ld   d,h
113a: 2e 40        ld   l,$40
113c: 2f           cpl
113d: 31 00 e5     ld   sp,$E500
1140: fb           ei
1141: 11 04 00     ld   de,$0004
1144: cd d0 03     call $03D0
1147: 3e 07        ld   a,$07
1149: cd 35 03     call $0335
114c: 11 04 01     ld   de,$0104
114f: cd d0 03     call $03D0
1152: cd 1c 03     call $031C
1155: c3 41 11     jp   $1141
1158: 31 40 e3     ld   sp,$E340
115b: fb           ei
115c: 3e 02        ld   a,$02
115e: cd 09 01     call $0109
1161: 3e 04        ld   a,$04
1163: cd 09 01     call $0109
1166: 3e 07        ld   a,$07
1168: cd 09 01     call $0109
116b: 3e 01        ld   a,$01
116d: cd 09 01     call $0109
1170: 21 80 d0     ld   hl,$D080
1173: 11 81 d0     ld   de,$D081
1176: 01 7f 03     ld   bc,$037F
1179: 36 20        ld   (hl),$20
117b: ed b0        ldir
117d: 21 80 d4     ld   hl,$D480
1180: 11 81 d4     ld   de,$D481
1183: 01 7f 03     ld   bc,$037F
1186: 36 00        ld   (hl),$00
1188: ed b0        ldir
118a: 16 00        ld   d,$00
118c: 1e 00        ld   e,$00
118e: cd d0 03     call $03D0
1191: 1e 01        ld   e,$01
1193: cd d0 03     call $03D0
1196: 1e 02        ld   e,$02
1198: cd d0 03     call $03D0
119b: 1e 03        ld   e,$03
119d: cd d0 03     call $03D0
11a0: 1e 09        ld   e,$09
11a2: cd d0 03     call $03D0
11a5: 21 e8 e1     ld   hl,$E1E8
11a8: 11 e9 e1     ld   de,$E1E9
11ab: 01 08 00     ld   bc,$0008
11ae: 36 00        ld   (hl),$00
11b0: ed b0        ldir
11b2: 21 f0 e1     ld   hl,$E1F0
11b5: 11 f1 e1     ld   de,$E1F1
11b8: 01 08 00     ld   bc,$0008
11bb: 36 00        ld   (hl),$00
11bd: ed b0        ldir
11bf: 16 00        ld   d,$00
11c1: 1e 1a        ld   e,$1A
11c3: cd d0 03     call $03D0
11c6: 1c           inc  e
11c7: cd d0 03     call $03D0
11ca: 16 03        ld   d,$03
11cc: cd d0 03     call $03D0
11cf: cd 37 05     call $0537
11d2: cd 3f 05     call $053F
11d5: cd 47 05     call $0547
11d8: 21 10 e0     ld   hl,$E010
11db: 11 11 e0     ld   de,$E011
11de: 01 4f 00     ld   bc,$004F
11e1: 36 00        ld   (hl),$00
11e3: ed b0        ldir
11e5: 21 80 e1     ld   hl,$E180
11e8: 11 81 e1     ld   de,$E181
11eb: 01 1f 00     ld   bc,$001F
11ee: 36 00        ld   (hl),$00
11f0: ed b0        ldir
11f2: 21 40 e9     ld   hl,$E940
11f5: 11 41 e9     ld   de,$E941
11f8: 01 bf 14     ld   bc,$14BF
11fb: 36 00        ld   (hl),$00
11fd: ed b0        ldir
11ff: 21 00 00     ld   hl,$0000
1202: 22 30 e0     ld   ($E030),hl
1205: 22 32 e0     ld   ($E032),hl
1208: 21 be 13     ld   hl,$13BE
120b: 22 1b e9     ld   ($E91B),hl
120e: 22 d4 f3     ld   ($F3D4),hl
1211: 22 f4 f3     ld   ($F3F4),hl
1214: 3e 01        ld   a,$01
1216: 32 d6 f3     ld   ($F3D6),a
1219: 32 f6 f3     ld   ($F3F6),a
121c: 3e 80        ld   a,$80
121e: 32 10 e0     ld   ($E010),a
1221: 3e 06        ld   a,$06
1223: cd 65 03     call $0365
1226: 3e 06        ld   a,$06
1228: cd 4b 03     call $034B
122b: 3e 00        ld   a,$00
122d: cd 6f 03     call $036F
1230: 21 75 a6     ld   hl,$A675
1233: 11 00 c0     ld   de,$C000
1236: 01 00 02     ld   bc,$0200
1239: ed b0        ldir
123b: af           xor  a
123c: 32 14 e0     ld   ($E014),a
123f: cd 52 13     call $1352
1242: cd c6 0b     call $0BC6
1245: 3e 06        ld   a,$06
1247: cd 91 03     call $0391
124a: 3e 80        ld   a,$80
124c: cd 86 03     call $0386
124f: 11 05 00     ld   de,$0005
1252: cd d0 03     call $03D0
1255: 11 06 00     ld   de,$0006
1258: cd d0 03     call $03D0
125b: cd 04 03     call $0304
125e: cd 89 13     call $1389
1261: 21 f8 e1     ld   hl,$E1F8
1264: 11 b2 13     ld   de,$13B2
1267: cd b2 03     call $03B2
126a: 18 0e        jr   $127A
126c: 18 00        jr   $126E
126e: cd 00 03     call $0300
1271: db 00        in   a,($00)
1273: 2f           cpl
1274: e6 01        and  $01
1276: 28 e9        jr   z,$1261
1278: 18 1e        jr   $1298
127a: 11 07 00     ld   de,$0007
127d: cd d0 03     call $03D0
1280: cd 08 03     call $0308
1283: cd 89 13     call $1389
1286: cd 00 03     call $0300
1289: db 00        in   a,($00)
128b: 2f           cpl
128c: 47           ld   b,a
128d: e6 01        and  $01
128f: 20 07        jr   nz,$1298
1291: 78           ld   a,b
1292: e6 02        and  $02
1294: 20 22        jr   nz,$12B8
1296: 18 eb        jr   $1283
1298: 3e 01        ld   a,$01
129a: 32 11 e0     ld   ($E011),a
129d: 11 02 01     ld   de,$0102
12a0: cd d0 03     call $03D0
12a3: 21 75 d0     ld   hl,$D075
12a6: 11 76 d0     ld   de,$D076
12a9: 01 08 00     ld   bc,$0008
12ac: 36 20        ld   (hl),$20
12ae: ed b0        ldir
12b0: 21 ff e1     ld   hl,$E1FF
12b3: cd 28 05     call $0528
12b6: 18 11        jr   $12C9
12b8: 3e 02        ld   a,$02
12ba: 32 11 e0     ld   ($E011),a
12bd: 21 ff e1     ld   hl,$E1FF
12c0: cd 28 05     call $0528
12c3: 21 ff e1     ld   hl,$E1FF
12c6: cd 28 05     call $0528
12c9: 3e 03        ld   a,$03
12cb: cd 7b 03     call $037B
12ce: 21 80 d0     ld   hl,$D080
12d1: 11 81 d0     ld   de,$D081
12d4: 01 7f 03     ld   bc,$037F
12d7: 36 20        ld   (hl),$20
12d9: ed b0        ldir
12db: 21 80 d4     ld   hl,$D480
12de: 11 81 d4     ld   de,$D481
12e1: 01 7f 03     ld   bc,$037F
12e4: 36 00        ld   (hl),$00
12e6: ed b0        ldir
12e8: db 04        in   a,($04)
12ea: 2f           cpl
12eb: e6 1c        and  $1C
12ed: 0f           rrca
12ee: 0f           rrca
12ef: 32 22 e0     ld   ($E022),a
12f2: db 04        in   a,($04)
12f4: 2f           cpl
12f5: e6 03        and  $03
12f7: 5f           ld   e,a
12f8: 16 00        ld   d,$00
12fa: 21 ba 13     ld   hl,$13BA
12fd: 19           add  hl,de
12fe: 3a 11 e0     ld   a,($E011)
1301: fe 02        cp   $02
1303: 20 04        jr   nz,$1309
1305: 7e           ld   a,(hl)
1306: 32 e0 f3     ld   ($F3E0),a
1309: 7e           ld   a,(hl)
130a: 32 c0 f3     ld   ($F3C0),a
130d: 32 25 e0     ld   ($E025),a
1310: af           xor  a
1311: 32 00 e9     ld   ($E900),a
1314: af           xor  a
1315: 32 05 e9     ld   ($E905),a
1318: 32 15 e9     ld   ($E915),a
131b: 32 18 e9     ld   ($E918),a
131e: 32 07 e9     ld   ($E907),a
1321: c3 2f 1e     jp   $1E2F
1324: 21 40 e9     ld   hl,$E940
1327: 11 41 e9     ld   de,$E941
132a: 01 bf 14     ld   bc,$14BF
132d: 36 00        ld   (hl),$00
132f: ed b0        ldir
1331: 3e 01        ld   a,$01
1333: 32 c0 f3     ld   ($F3C0),a
1336: 32 d6 f3     ld   ($F3D6),a
1339: af           xor  a
133a: 32 00 e9     ld   ($E900),a
133d: 3e 02        ld   a,$02
133f: 32 cd f3     ld   ($F3CD),a
1342: 3e 06        ld   a,$06
1344: cd 65 03     call $0365
1347: 3e 80        ld   a,$80
1349: cd 5b 03     call $035B
134c: cd c6 0b     call $0BC6
134f: c3 2f 1e     jp   $1E2F
1352: 3e 06        ld   a,$06
1354: cd 65 03     call $0365
1357: 3a 14 e0     ld   a,($E014)
135a: e6 02        and  $02
135c: c2 7f 13     jp   nz,$137F
135f: 3e 06        ld   a,$06
1361: cd 4b 03     call $034B
1364: cd 2c 80     call $802C
1367: db 00        in   a,($00)
1369: e6 04        and  $04
136b: 20 0c        jr   nz,$1379
136d: d3 02        out  ($02),a
136f: 2a 12 e0     ld   hl,($E012)
1372: 11 fa ff     ld   de,$FFFA
1375: 19           add  hl,de
1376: 22 12 e0     ld   ($E012),hl
1379: cd 00 03     call $0300
137c: c3 57 13     jp   $1357
137f: 3e 06        ld   a,$06
1381: cd 91 03     call $0391
1384: af           xor  a
1385: 32 14 e0     ld   ($E014),a
1388: c9           ret
1389: dd e5        push ix
138b: dd 21 bd d3  ld   ix,$D3BD
138f: 21 fd e1     ld   hl,$E1FD
1392: 7e           ld   a,(hl)
1393: a7           and  a
1394: 20 07        jr   nz,$139D
1396: 23           inc  hl
1397: 7e           ld   a,(hl)
1398: a7           and  a
1399: 20 08        jr   nz,$13A3
139b: 18 0c        jr   $13A9
139d: 3a fd e1     ld   a,($E1FD)
13a0: dd 77 00     ld   (ix+$00),a
13a3: 3a fe e1     ld   a,($E1FE)
13a6: dd 77 01     ld   (ix+$01),a
13a9: 3a ff e1     ld   a,($E1FF)
13ac: dd 77 02     ld   (ix+$02),a
13af: dd e1        pop  ix
13b1: c9           ret
13b2: 00           nop
13b3: 00           nop
13b4: 00           nop
13b5: 00           nop
13b6: 00           nop
13b7: 00           nop
13b8: 00           nop
13b9: 01 03 02     ld   bc,$0203
13bc: 05           dec  b
13bd: 07           rlca
13be: 00           nop
13bf: 00           nop
13c0: 00           nop
13c1: 00           nop
13c2: 02           ld   (bc),a
13c3: 00           nop
13c4: 00           nop
13c5: 00           nop
13c6: 00           nop
13c7: 00           nop
13c8: 00           nop
13c9: 01 02 00     ld   bc,$0002
13cc: 00           nop
13cd: 00           nop
13ce: 00           nop
13cf: 00           nop
13d0: 00           nop
13d1: 02           ld   (bc),a
13d2: 02           ld   (bc),a
13d3: 00           nop
13d4: 00           nop
13d5: 00           nop
13d6: 00           nop
13d7: 00           nop
13d8: 00           nop
13d9: 03           inc  bc
13da: 02           ld   (bc),a
13db: 00           nop
13dc: 00           nop
13dd: 00           nop
13de: 09           add  hl,bc
13df: 09           add  hl,bc
13e0: 09           add  hl,bc
13e1: 09           add  hl,bc
13e2: 09           add  hl,bc
13e3: 09           add  hl,bc
13e4: 09           add  hl,bc
13e5: 09           add  hl,bc
13e6: 31 80 e4     ld   sp,$E480
13e9: fb           ei
13ea: 2a 42 e1     ld   hl,($E142)
13ed: 7e           ld   a,(hl)
13ee: 3c           inc  a
13ef: 28 24        jr   z,$1415
13f1: 3d           dec  a
13f2: 32 45 e1     ld   ($E145),a
13f5: 36 ff        ld   (hl),$FF
13f7: 23           inc  hl
13f8: 7e           ld   a,(hl)
13f9: 32 44 e1     ld   ($E144),a
13fc: 36 ff        ld   (hl),$FF
13fe: 23           inc  hl
13ff: 7d           ld   a,l
1400: fe 40        cp   $40
1402: 38 03        jr   c,$1407
1404: 21 00 e1     ld   hl,$E100
1407: 22 42 e1     ld   ($E142),hl
140a: 3a 45 e1     ld   a,($E145)
140d: 21 1b 14     ld   hl,$141B
1410: cd 08 04     call $0408
1413: 18 d5        jr   $13EA
1415: cd 00 03     call $0300
1418: c3 e6 13     jp   $13E6
141b: 29           add  hl,hl
141c: 14           inc  d
141d: 4d           ld   c,l
141e: 14           inc  d
141f: 6c           ld   l,h
1420: 14           inc  d
1421: a2           and  d
1422: 14           inc  d
1423: b0           or   b
1424: 14           inc  d
1425: f7           rst  $30
1426: 14           inc  d
1427: 87           add  a,a
1428: 14           inc  d
1429: 21 ad 16     ld   hl,$16AD
142c: 3a 44 e1     ld   a,($E144)
142f: 87           add  a,a
1430: 5f           ld   e,a
1431: 16 00        ld   d,$00
1433: 19           add  hl,de
1434: 5e           ld   e,(hl)
1435: 23           inc  hl
1436: 56           ld   d,(hl)
1437: eb           ex   de,hl
1438: 5e           ld   e,(hl)
1439: 23           inc  hl
143a: 56           ld   d,(hl)
143b: 23           inc  hl
143c: 4e           ld   c,(hl)
143d: 23           inc  hl
143e: eb           ex   de,hl
143f: 1a           ld   a,(de)
1440: fe 40        cp   $40
1442: c8           ret  z
1443: 77           ld   (hl),a
1444: cb d4        set  2,h
1446: 71           ld   (hl),c
1447: cb 94        res  2,h
1449: 23           inc  hl
144a: 13           inc  de
144b: 18 f2        jr   $143F
144d: 21 ad 16     ld   hl,$16AD
1450: 3a 44 e1     ld   a,($E144)
1453: 87           add  a,a
1454: 5f           ld   e,a
1455: 16 00        ld   d,$00
1457: 19           add  hl,de
1458: 5e           ld   e,(hl)
1459: 23           inc  hl
145a: 56           ld   d,(hl)
145b: eb           ex   de,hl
145c: 5e           ld   e,(hl)
145d: 23           inc  hl
145e: 56           ld   d,(hl)
145f: 23           inc  hl
1460: 23           inc  hl
1461: eb           ex   de,hl
1462: 1a           ld   a,(de)
1463: fe 40        cp   $40
1465: c8           ret  z
1466: 36 20        ld   (hl),$20
1468: 23           inc  hl
1469: 13           inc  de
146a: 18 f6        jr   $1462
146c: 21 80 d0     ld   hl,$D080
146f: 11 81 d0     ld   de,$D081
1472: 01 3f 03     ld   bc,$033F
1475: 36 20        ld   (hl),$20
1477: ed b0        ldir
1479: 21 80 d4     ld   hl,$D480
147c: 11 81 d4     ld   de,$D481
147f: 01 3f 03     ld   bc,$033F
1482: 36 00        ld   (hl),$00
1484: ed b0        ldir
1486: c9           ret
1487: 21 40 d0     ld   hl,$D040
148a: 11 41 d0     ld   de,$D041
148d: 01 80 03     ld   bc,$0380
1490: 36 20        ld   (hl),$20
1492: ed b0        ldir
1494: 21 40 d4     ld   hl,$D440
1497: 11 41 d4     ld   de,$D441
149a: 01 7f 03     ld   bc,$037F
149d: 36 00        ld   (hl),$00
149f: ed b0        ldir
14a1: c9           ret
14a2: 21 02 fe     ld   hl,$FE02
14a5: 11 04 00     ld   de,$0004
14a8: 06 80        ld   b,$80
14aa: af           xor  a
14ab: 77           ld   (hl),a
14ac: 19           add  hl,de
14ad: 10 fc        djnz $14AB
14af: c9           ret
14b0: 21 4b d2     ld   hl,$D24B
14b3: 11 00 e2     ld   de,$E200
14b6: cd 4f 05     call $054F
14b9: 23           inc  hl
14ba: 23           inc  hl
14bb: cd 70 05     call $0570
14be: 21 8b d2     ld   hl,$D28B
14c1: 11 10 e2     ld   de,$E210
14c4: cd 4f 05     call $054F
14c7: 23           inc  hl
14c8: 23           inc  hl
14c9: cd 70 05     call $0570
14cc: 21 cb d2     ld   hl,$D2CB
14cf: 11 20 e2     ld   de,$E220
14d2: cd 4f 05     call $054F
14d5: 23           inc  hl
14d6: 23           inc  hl
14d7: cd 70 05     call $0570
14da: 21 0b d3     ld   hl,$D30B
14dd: 11 30 e2     ld   de,$E230
14e0: cd 4f 05     call $054F
14e3: 23           inc  hl
14e4: 23           inc  hl
14e5: cd 70 05     call $0570
14e8: 21 4b d3     ld   hl,$D34B
14eb: 11 40 e2     ld   de,$E240
14ee: cd 4f 05     call $054F
14f1: 23           inc  hl
14f2: 23           inc  hl
14f3: cd 70 05     call $0570
14f6: c9           ret
14f7: 3a 10 e0     ld   a,($E010)
14fa: a7           and  a
14fb: c8           ret  z
14fc: 3a 00 e9     ld   a,($E900)
14ff: e6 01        and  $01
1501: 28 02        jr   z,$1505
1503: 18 41        jr   $1546
1505: 3a 44 e1     ld   a,($E144)
1508: 5f           ld   e,a
1509: 16 00        ld   d,$00
150b: 21 bc 15     ld   hl,$15BC
150e: 19           add  hl,de
150f: eb           ex   de,hl
1510: 21 ef e1     ld   hl,$E1EF
1513: cd e1 04     call $04E1
1516: cd 3f 05     call $053F
1519: 21 e0 e1     ld   hl,$E1E0
151c: 11 e8 e1     ld   de,$E1E8
151f: cd b2 03     call $03B2
1522: 18 10        jr   $1534
1524: 18 00        jr   $1526
1526: 21 e8 e1     ld   hl,$E1E8
1529: 11 e0 e1     ld   de,$E1E0
152c: 01 08 00     ld   bc,$0008
152f: ed b0        ldir
1531: cd 37 05     call $0537
1534: 2a b4 f3     ld   hl,($F3B4)
1537: 11 e8 e1     ld   de,$E1E8
153a: cd b2 03     call $03B2
153d: c9           ret
153e: 00           nop
153f: 18 02        jr   $1543
1541: 18 00        jr   $1543
1543: c3 87 15     jp   $1587
1546: 3a 44 e1     ld   a,($E144)
1549: 5f           ld   e,a
154a: 16 00        ld   d,$00
154c: 21 bc 15     ld   hl,$15BC
154f: 19           add  hl,de
1550: eb           ex   de,hl
1551: 21 f7 e1     ld   hl,$E1F7
1554: cd e1 04     call $04E1
1557: cd 47 05     call $0547
155a: 21 e0 e1     ld   hl,$E1E0
155d: 11 f0 e1     ld   de,$E1F0
1560: cd b2 03     call $03B2
1563: 18 10        jr   $1575
1565: 18 00        jr   $1567
1567: 21 f0 e1     ld   hl,$E1F0
156a: 11 e0 e1     ld   de,$E1E0
156d: 01 08 00     ld   bc,$0008
1570: ed b0        ldir
1572: cd 37 05     call $0537
1575: 2a b4 f3     ld   hl,($F3B4)
1578: 11 f0 e1     ld   de,$E1F0
157b: cd b2 03     call $03B2
157e: c9           ret
157f: 00           nop
1580: 18 02        jr   $1584
1582: 18 00        jr   $1584
1584: c3 87 15     jp   $1587
1587: 3a b6 f3     ld   a,($F3B6)
158a: 3c           inc  a
158b: 32 b6 f3     ld   ($F3B6),a
158e: 3e 06        ld   a,$06
1590: cd 4b 03     call $034B
1593: 21 78 b8     ld   hl,$B878
1596: 11 a7 d4     ld   de,$D4A7
1599: 3a b6 f3     ld   a,($F3B6)
159c: 87           add  a,a
159d: 4f           ld   c,a
159e: 06 00        ld   b,$00
15a0: ed b0        ldir
15a2: 3e 07        ld   a,$07
15a4: cd 4b 03     call $034B
15a7: cd 85 90     call $9085
15aa: 2a b4 f3     ld   hl,($F3B4)
15ad: 11 08 00     ld   de,$0008
15b0: 19           add  hl,de
15b1: 22 b4 f3     ld   ($F3B4),hl
15b4: c9           ret
15b5: 00           nop
15b6: 00           nop
15b7: 00           nop
15b8: 00           nop
15b9: 00           nop
15ba: 00           nop
15bb: 00           nop
15bc: 00           nop
15bd: 00           nop
15be: 00           nop
15bf: 00           nop
15c0: 00           nop
15c1: 00           nop
15c2: 00           nop
15c3: 00           nop
15c4: 05           dec  b
15c5: 00           nop
15c6: 00           nop
15c7: 00           nop
15c8: 00           nop
15c9: 00           nop
15ca: 00           nop
15cb: 01 00 00     ld   bc,$0000
15ce: 00           nop
15cf: 00           nop
15d0: 00           nop
15d1: 00           nop
15d2: 00           nop
15d3: 01 05 00     ld   bc,$0005
15d6: 00           nop
15d7: 00           nop
15d8: 00           nop
15d9: 00           nop
15da: 00           nop
15db: 02           ld   (bc),a
15dc: 00           nop
15dd: 00           nop
15de: 00           nop
15df: 00           nop
15e0: 00           nop
15e1: 00           nop
15e2: 00           nop
15e3: 03           inc  bc
15e4: 00           nop
15e5: 00           nop
15e6: 00           nop
15e7: 00           nop
15e8: 00           nop
15e9: 00           nop
15ea: 00           nop
15eb: 05           dec  b
15ec: 00           nop
15ed: 00           nop
15ee: 00           nop
15ef: 00           nop
15f0: 00           nop
15f1: 00           nop
15f2: 00           nop
15f3: 08           ex   af,af'
15f4: 00           nop
15f5: 00           nop
15f6: 00           nop
15f7: 00           nop
15f8: 00           nop
15f9: 00           nop
15fa: 01 00 00     ld   bc,$0000
15fd: 00           nop
15fe: 00           nop
15ff: 00           nop
1600: 00           nop
1601: 00           nop
1602: 01 05 00     ld   bc,$0005
1605: 00           nop
1606: 00           nop
1607: 00           nop
1608: 00           nop
1609: 00           nop
160a: 02           ld   (bc),a
160b: 00           nop
160c: 00           nop
160d: 00           nop
160e: 00           nop
160f: 00           nop
1610: 00           nop
1611: 00           nop
1612: 03           inc  bc
1613: 00           nop
1614: 00           nop
1615: 00           nop
1616: 00           nop
1617: 00           nop
1618: 00           nop
1619: 00           nop
161a: 05           dec  b
161b: 00           nop
161c: 00           nop
161d: 00           nop
161e: 00           nop
161f: 00           nop
1620: 00           nop
1621: 00           nop
1622: 08           ex   af,af'
1623: 00           nop
1624: 00           nop
1625: 00           nop
1626: 00           nop
1627: 00           nop
1628: 00           nop
1629: 01 00 00     ld   bc,$0000
162c: 00           nop
162d: 00           nop
162e: 00           nop
162f: 00           nop
1630: 00           nop
1631: 01 05 00     ld   bc,$0005
1634: 00           nop
1635: 00           nop
1636: 00           nop
1637: 00           nop
1638: 00           nop
1639: 02           ld   (bc),a
163a: 00           nop
163b: 00           nop
163c: 00           nop
163d: 00           nop
163e: 00           nop
163f: 00           nop
1640: 00           nop
1641: 03           inc  bc
1642: 00           nop
1643: 00           nop
1644: 00           nop
1645: 00           nop
1646: 00           nop
1647: 00           nop
1648: 00           nop
1649: 05           dec  b
164a: 00           nop
164b: 00           nop
164c: 00           nop
164d: 00           nop
164e: 00           nop
164f: 00           nop
1650: 00           nop
1651: 07           rlca
1652: 00           nop
1653: 00           nop
1654: 00           nop
1655: 00           nop
1656: 00           nop
1657: 00           nop
1658: 01 00 00     ld   bc,$0000
165b: 00           nop
165c: 00           nop
165d: 00           nop
165e: 00           nop
165f: 00           nop
1660: 01 05 00     ld   bc,$0005
1663: 00           nop
1664: 00           nop
1665: 00           nop
1666: 00           nop
1667: 00           nop
1668: 02           ld   (bc),a
1669: 00           nop
166a: 00           nop
166b: 00           nop
166c: 00           nop
166d: 00           nop
166e: 00           nop
166f: 00           nop
1670: 03           inc  bc
1671: 00           nop
1672: 00           nop
1673: 00           nop
1674: 00           nop
1675: 00           nop
1676: 00           nop
1677: 00           nop
1678: 04           inc  b
1679: 00           nop
167a: 00           nop
167b: 00           nop
167c: 00           nop
167d: 00           nop
167e: 00           nop
167f: 00           nop
1680: 05           dec  b
1681: 00           nop
1682: 00           nop
1683: 00           nop
1684: 00           nop
1685: 00           nop
1686: 00           nop
1687: 00           nop
1688: 06 00        ld   b,$00
168a: 00           nop
168b: 00           nop
168c: 00           nop
168d: 00           nop
168e: 00           nop
168f: 00           nop
1690: 07           rlca
1691: 00           nop
1692: 00           nop
1693: 00           nop
1694: 00           nop
1695: 00           nop
1696: 00           nop
1697: 00           nop
1698: 08           ex   af,af'
1699: 00           nop
169a: 00           nop
169b: 00           nop
169c: 00           nop
169d: 00           nop
169e: 00           nop
169f: 00           nop
16a0: 09           add  hl,bc
16a1: 00           nop
16a2: 00           nop
16a3: 00           nop
16a4: 00           nop
16a5: 00           nop
16a6: 00           nop
16a7: 01 00 00     ld   bc,$0000
16aa: 00           nop
16ab: 00           nop
16ac: 00           nop
16ad: f7           rst  $30
16ae: 16 04        ld   d,$04
16b0: 17           rla
16b1: 0b           dec  bc
16b2: 17           rla
16b3: 12           ld   (de),a
16b4: 17           rla
16b5: 20 17        jr   nz,$16CE
16b7: 2f           cpl
16b8: 17           rla
16b9: 44           ld   b,h
16ba: 17           rla
16bb: 58           ld   e,b
16bc: 17           rla
16bd: 6f           ld   l,a
16be: 17           rla
16bf: 7c           ld   a,h
16c0: 17           rla
16c1: 8c           adc  a,h
16c2: 17           rla
16c3: 9e           sbc  a,(hl)
16c4: 17           rla
16c5: a5           and  l
16c6: 17           rla
16c7: ac           xor  h
16c8: 17           rla
16c9: b3           or   e
16ca: 17           rla
16cb: ba           cp   d
16cc: 17           rla
16cd: c1           pop  bc
16ce: 17           rla
16cf: ca 17 dc     jp   z,$DC17
16d2: 17           rla
16d3: ec 17 fc     call pe,$FC17
16d6: 17           rla
16d7: 0e 18        ld   c,$18
16d9: 1b           dec  de
16da: 18 27        jr   $1703
16dc: 18 39        jr   $1717
16de: 18 4b        jr   $172B
16e0: 18 5e        jr   $1740
16e2: 18 6a        jr   $174E
16e4: 18 76        jr   $175C
16e6: 18 8d        jr   $1675
16e8: 18 a1        jr   $168B
16ea: 18 b5        jr   $16A1
16ec: 18 c9        jr   $16B7
16ee: 18 dd        jr   $16CD
16f0: 18 f1        jr   $16E3
16f2: 18 05        jr   $16F9
16f4: 19           add  hl,de
16f5: 19           add  hl,de
16f6: 19           add  hl,de
16f7: b7           or   a
16f8: d3 00        out  ($00),a
16fa: 43           ld   b,e
16fb: 52           ld   d,d
16fc: 45           ld   b,l
16fd: 44           ld   b,h
16fe: 49           ld   c,c
16ff: 54           ld   d,h
1700: 20 20        jr   nz,$1722
1702: 30 40        jr   nc,$1744
1704: 41           ld   b,c
1705: d0           ret  nc
1706: 00           nop
1707: 31 55 50     ld   sp,$5055
170a: 40           ld   b,b
170b: 56           ld   d,(hl)
170c: d0           ret  nc
170d: 00           nop
170e: 32 55 50     ld   ($5055),a
1711: 40           ld   b,b
1712: 4b           ld   c,e
1713: d0           ret  nc
1714: 00           nop
1715: 48           ld   c,b
1716: 49           ld   c,c
1717: 47           ld   b,a
1718: 48           ld   c,b
1719: 20 53        jr   nz,$176E
171b: 43           ld   b,e
171c: 4f           ld   c,a
171d: 52           ld   d,d
171e: 45           ld   b,l
171f: 40           ld   b,b
1720: ab           xor  e
1721: d2 00 49     jp   nc,$4900
1724: 4e           ld   c,(hl)
1725: 53           ld   d,e
1726: 45           ld   b,l
1727: 52           ld   d,d
1728: 54           ld   d,h
1729: 20 43        jr   nz,$176E
172b: 4f           ld   c,a
172c: 49           ld   c,c
172d: 4e           ld   c,(hl)
172e: 40           ld   b,b
172f: 08           ex   af,af'
1730: d2 00 50     jp   nc,$5000
1733: 55           ld   d,l
1734: 53           ld   d,e
1735: 48           ld   c,b
1736: 20 53        jr   nz,$178B
1738: 54           ld   d,h
1739: 41           ld   b,c
173a: 52           ld   d,d
173b: 54           ld   d,h
173c: 20 42        jr   nz,$1780
173e: 55           ld   d,l
173f: 54           ld   d,h
1740: 54           ld   d,h
1741: 4f           ld   c,a
1742: 4e           ld   c,(hl)
1743: 40           ld   b,b
1744: 49           ld   c,c
1745: d2 00 4f     jp   nc,$4F00
1748: 4e           ld   c,(hl)
1749: 45           ld   b,l
174a: 20 50        jr   nz,$179C
174c: 4c           ld   c,h
174d: 41           ld   b,c
174e: 59           ld   e,c
174f: 45           ld   b,l
1750: 52           ld   d,d
1751: 20 4f        jr   nz,$17A2
1753: 4e           ld   c,(hl)
1754: 4c           ld   c,h
1755: 59           ld   e,c
1756: 2e 40        ld   l,$40
1758: 47           ld   b,a
1759: d2 00 4f     jp   nc,$4F00
175c: 4e           ld   c,(hl)
175d: 45           ld   b,l
175e: 20 4f        jr   nz,$17AF
1760: 52           ld   d,d
1761: 20 54        jr   nz,$17B7
1763: 57           ld   d,a
1764: 4f           ld   c,a
1765: 20 50        jr   nz,$17B7
1767: 4c           ld   c,h
1768: 41           ld   b,c
1769: 59           ld   e,c
176a: 45           ld   b,l
176b: 52           ld   d,d
176c: 53           ld   d,e
176d: 2e 40        ld   l,$40
176f: 4c           ld   c,h
1770: d2 00 47     jp   nc,$4700
1773: 41           ld   b,c
1774: 4d           ld   c,l
1775: 45           ld   b,l
1776: 20 4f        jr   nz,$17C7
1778: 56           ld   d,(hl)
1779: 45           ld   b,l
177a: 52           ld   d,d
177b: 40           ld   b,b
177c: 8b           adc  a,e
177d: d3 00        out  ($00),a
177f: 23           inc  hl
1780: 44           ld   b,h
1781: 52           ld   d,d
1782: 41           ld   b,c
1783: 47           ld   b,a
1784: 4f           ld   c,a
1785: 4e           ld   c,(hl)
1786: 20 31        jr   nz,$17B9
1788: 39           add  hl,sp
1789: 38 37        jr   c,$17C2
178b: 40           ld   b,b
178c: 09           add  hl,bc
178d: d2 00 52     jp   nc,$5200
1790: 41           ld   b,c
1791: 4e           ld   c,(hl)
1792: 4b           ld   c,e
1793: 49           ld   c,c
1794: 4e           ld   c,(hl)
1795: 47           ld   b,a
1796: 20 42        jr   nz,$17DA
1798: 45           ld   b,l
1799: 53           ld   d,e
179a: 54           ld   d,h
179b: 20 35        jr   nz,$17D2
179d: 40           ld   b,b
179e: 49           ld   c,c
179f: d2 00 31     jp   nc,$3100
17a2: 53           ld   d,e
17a3: 54           ld   d,h
17a4: 40           ld   b,b
17a5: 89           adc  a,c
17a6: d2 00 32     jp   nc,$3200
17a9: 4e           ld   c,(hl)
17aa: 44           ld   b,h
17ab: 40           ld   b,b
17ac: c9           ret
17ad: d2 00 33     jp   nc,$3300
17b0: 52           ld   d,d
17b1: 44           ld   b,h
17b2: 40           ld   b,b
17b3: 09           add  hl,bc
17b4: d3 00        out  ($00),a
17b6: 34           inc  (hl)
17b7: 54           ld   d,h
17b8: 48           ld   c,b
17b9: 40           ld   b,b
17ba: 49           ld   c,c
17bb: d3 00        out  ($00),a
17bd: 35           dec  (hl)
17be: 54           ld   d,h
17bf: 48           ld   c,b
17c0: 40           ld   b,b
17c1: ee d1        xor  $D1
17c3: 00           nop
17c4: 52           ld   d,d
17c5: 45           ld   b,l
17c6: 41           ld   b,c
17c7: 44           ld   b,h
17c8: 59           ld   e,c
17c9: 40           ld   b,b
17ca: 81           add  a,c
17cb: d0           ret  nc
17cc: 12           ld   (de),a
17cd: 54           ld   d,h
17ce: 49           ld   c,c
17cf: 4d           ld   c,l
17d0: 45           ld   b,l
17d1: 20 20        jr   nz,$17F3
17d3: 56           ld   d,(hl)
17d4: 49           ld   c,c
17d5: 54           ld   d,h
17d6: 41           ld   b,c
17d7: 4c           ld   c,h
17d8: 49           ld   c,c
17d9: 54           ld   d,h
17da: 59           ld   e,c
17db: 40           ld   b,b
17dc: 2b           dec  hl
17dd: d2 00 53     jp   nc,$5300
17e0: 41           ld   b,c
17e1: 56           ld   d,(hl)
17e2: 45           ld   b,l
17e3: 20 20        jr   nz,$1805
17e5: 20 4c        jr   nz,$1833
17e7: 49           ld   c,c
17e8: 46           ld   b,(hl)
17e9: 45           ld   b,l
17ea: 20 40        jr   nz,$182C
17ec: 2b           dec  hl
17ed: d2 00 53     jp   nc,$5300
17f0: 41           ld   b,c
17f1: 56           ld   d,(hl)
17f2: 45           ld   b,l
17f3: 20 20        jr   nz,$1815
17f5: 20 4c        jr   nz,$1843
17f7: 49           ld   c,c
17f8: 56           ld   d,(hl)
17f9: 45           ld   b,l
17fa: 53           ld   d,e
17fb: 40           ld   b,b
17fc: 90           sub  b
17fd: d0           ret  nc
17fe: 10 20        djnz $1820
1800: 50           ld   d,b
1801: 4f           ld   c,a
1802: 49           ld   c,c
1803: 53           ld   d,e
1804: 4f           ld   c,a
1805: 4e           ld   c,(hl)
1806: 20 20        jr   nz,$1828
1808: 20 20        jr   nz,$182A
180a: 20 20        jr   nz,$182C
180c: 20 40        jr   nz,$184E
180e: ad           xor  l
180f: d1           pop  de
1810: 00           nop
1811: 54           ld   d,h
1812: 49           ld   c,c
1813: 4d           ld   c,l
1814: 45           ld   b,l
1815: 20 4f        jr   nz,$1866
1817: 56           ld   d,(hl)
1818: 45           ld   b,l
1819: 52           ld   d,d
181a: 40           ld   b,b
181b: 4d           ld   c,l
181c: d1           pop  de
181d: 00           nop
181e: 52           ld   d,d
181f: 4f           ld   c,a
1820: 55           ld   d,l
1821: 4e           ld   c,(hl)
1822: 44           ld   b,h
1823: 20 20        jr   nz,$1845
1825: 20 40        jr   nz,$1867
1827: ea d1 00     jp   pe,$00D1
182a: 52           ld   d,d
182b: 45           ld   b,l
182c: 41           ld   b,c
182d: 44           ld   b,h
182e: 59           ld   e,c
182f: 20 50        jr   nz,$1881
1831: 4c           ld   c,h
1832: 41           ld   b,c
1833: 59           ld   e,c
1834: 45           ld   b,l
1835: 52           ld   d,d
1836: 20 31        jr   nz,$1869
1838: 40           ld   b,b
1839: ea d1 00     jp   pe,$00D1
183c: 52           ld   d,d
183d: 45           ld   b,l
183e: 41           ld   b,c
183f: 44           ld   b,h
1840: 59           ld   e,c
1841: 20 50        jr   nz,$1893
1843: 4c           ld   c,h
1844: 41           ld   b,c
1845: 59           ld   e,c
1846: 45           ld   b,l
1847: 52           ld   d,d
1848: 20 32        jr   nz,$187C
184a: 40           ld   b,b
184b: 28 d1        jr   z,$181E
184d: 00           nop
184e: 43           ld   b,e
184f: 20 4f        jr   nz,$18A0
1851: 20 4e        jr   nz,$18A1
1853: 20 54        jr   nz,$18A9
1855: 20 49        jr   nz,$18A0
1857: 20 4e        jr   nz,$18A7
1859: 20 55        jr   nz,$18B0
185b: 20 45        jr   nz,$18A2
185d: 40           ld   b,b
185e: 60           ld   h,b
185f: d0           ret  nc
1860: 00           nop
1861: 20 20        jr   nz,$1883
1863: 20 20        jr   nz,$1885
1865: 20 20        jr   nz,$1887
1867: 20 20        jr   nz,$1889
1869: 40           ld   b,b
186a: 75           ld   (hl),l
186b: d0           ret  nc
186c: 00           nop
186d: 20 20        jr   nz,$188F
186f: 20 20        jr   nz,$1891
1871: 20 20        jr   nz,$1893
1873: 20 20        jr   nz,$1895
1875: 40           ld   b,b
1876: c6 d1        add  a,$D1
1878: 00           nop
1879: 57           ld   d,a
187a: 45           ld   b,l
187b: 4c           ld   c,h
187c: 43           ld   b,e
187d: 4f           ld   c,a
187e: 4d           ld   c,l
187f: 45           ld   b,l
1880: 20 54        jr   nz,$18D6
1882: 4f           ld   c,a
1883: 20 44        jr   nz,$18C9
1885: 55           ld   d,l
1886: 4e           ld   c,(hl)
1887: 47           ld   b,a
1888: 45           ld   b,l
1889: 4f           ld   c,a
188a: 4e           ld   c,(hl)
188b: 21 40 69     ld   hl,$6940
188e: d1           pop  de
188f: 00           nop
1890: 42           ld   b,d
1891: 4f           ld   c,a
1892: 4e           ld   c,(hl)
1893: 55           ld   d,l
1894: 53           ld   d,e
1895: 20 5a        jr   nz,$18F1
1897: 45           ld   b,l
1898: 4e           ld   c,(hl)
1899: 4e           ld   c,(hl)
189a: 59           ld   e,c
189b: 20 20        jr   nz,$18BD
189d: 33           inc  sp
189e: 30 30        jr   nc,$18D0
18a0: 40           ld   b,b
18a1: 69           ld   l,c
18a2: d1           pop  de
18a3: 00           nop
18a4: 42           ld   b,d
18a5: 4f           ld   c,a
18a6: 4e           ld   c,(hl)
18a7: 55           ld   d,l
18a8: 53           ld   d,e
18a9: 20 5a        jr   nz,$1905
18ab: 45           ld   b,l
18ac: 4e           ld   c,(hl)
18ad: 4e           ld   c,(hl)
18ae: 59           ld   e,c
18af: 20 20        jr   nz,$18D1
18b1: 35           dec  (hl)
18b2: 30 30        jr   nc,$18E4
18b4: 40           ld   b,b
18b5: 69           ld   l,c
18b6: d1           pop  de
18b7: 00           nop
18b8: 42           ld   b,d
18b9: 4f           ld   c,a
18ba: 4e           ld   c,(hl)
18bb: 55           ld   d,l
18bc: 53           ld   d,e
18bd: 20 5a        jr   nz,$1919
18bf: 45           ld   b,l
18c0: 4e           ld   c,(hl)
18c1: 4e           ld   c,(hl)
18c2: 59           ld   e,c
18c3: 20 20        jr   nz,$18E5
18c5: 38 30        jr   c,$18F7
18c7: 30 40        jr   nc,$1909
18c9: 69           ld   l,c
18ca: d1           pop  de
18cb: 00           nop
18cc: 42           ld   b,d
18cd: 4f           ld   c,a
18ce: 4e           ld   c,(hl)
18cf: 55           ld   d,l
18d0: 53           ld   d,e
18d1: 20 5a        jr   nz,$192D
18d3: 45           ld   b,l
18d4: 4e           ld   c,(hl)
18d5: 4e           ld   c,(hl)
18d6: 59           ld   e,c
18d7: 20 31        jr   nz,$190A
18d9: 32 30 30     ld   ($3030),a
18dc: 40           ld   b,b
18dd: 69           ld   l,c
18de: d1           pop  de
18df: 00           nop
18e0: 42           ld   b,d
18e1: 4f           ld   c,a
18e2: 4e           ld   c,(hl)
18e3: 55           ld   d,l
18e4: 53           ld   d,e
18e5: 20 5a        jr   nz,$1941
18e7: 45           ld   b,l
18e8: 4e           ld   c,(hl)
18e9: 4e           ld   c,(hl)
18ea: 59           ld   e,c
18eb: 20 31        jr   nz,$191E
18ed: 36 30        ld   (hl),$30
18ef: 30 40        jr   nc,$1931
18f1: 69           ld   l,c
18f2: d1           pop  de
18f3: 00           nop
18f4: 42           ld   b,d
18f5: 4f           ld   c,a
18f6: 4e           ld   c,(hl)
18f7: 55           ld   d,l
18f8: 53           ld   d,e
18f9: 20 5a        jr   nz,$1955
18fb: 45           ld   b,l
18fc: 4e           ld   c,(hl)
18fd: 4e           ld   c,(hl)
18fe: 59           ld   e,c
18ff: 20 32        jr   nz,$1933
1901: 34           inc  (hl)
1902: 30 30        jr   nc,$1934
1904: 40           ld   b,b
1905: 69           ld   l,c
1906: d1           pop  de
1907: 00           nop
1908: 42           ld   b,d
1909: 4f           ld   c,a
190a: 4e           ld   c,(hl)
190b: 55           ld   d,l
190c: 53           ld   d,e
190d: 20 5a        jr   nz,$1969
190f: 45           ld   b,l
1910: 4e           ld   c,(hl)
1911: 4e           ld   c,(hl)
1912: 59           ld   e,c
1913: 20 34        jr   nz,$1949
1915: 38 30        jr   c,$1947
1917: 30 40        jr   nc,$1959
1919: 90           sub  b
191a: d0           ret  nc
191b: 10 4c        djnz $1969
191d: 4f           ld   c,a
191e: 53           ld   d,e
191f: 45           ld   b,l
1920: 20 44        jr   nz,$1966
1922: 49           ld   c,c
1923: 52           ld   d,d
1924: 45           ld   b,l
1925: 43           ld   b,e
1926: 54           ld   d,h
1927: 49           ld   c,c
1928: 4f           ld   c,a
1929: 4e           ld   c,(hl)
192a: 40           ld   b,b
192b: 31 40 e3     ld   sp,$E340
192e: fb           ei
192f: cd 3c 19     call $193C
1932: 3a 15 e9     ld   a,($E915)
1935: a7           and  a
1936: c4 5c 19     call nz,$195C
1939: c3 70 19     jp   $1970
193c: 3a ad f3     ld   a,($F3AD)
193f: 87           add  a,a
1940: 5f           ld   e,a
1941: 16 00        ld   d,$00
1943: 21 cb 1a     ld   hl,$1ACB
1946: 19           add  hl,de
1947: 5e           ld   e,(hl)
1948: 23           inc  hl
1949: 56           ld   d,(hl)
194a: eb           ex   de,hl
194b: 11 00 da     ld   de,$DA00
194e: 01 0a 00     ld   bc,$000A
1951: ed b0        ldir
1953: 11 00 de     ld   de,$DE00
1956: 01 0a 00     ld   bc,$000A
1959: ed b0        ldir
195b: c9           ret
195c: 21 41 1b     ld   hl,$1B41
195f: 11 06 da     ld   de,$DA06
1962: 01 04 00     ld   bc,$0004
1965: ed b0        ldir
1967: 11 06 de     ld   de,$DE06
196a: 01 04 00     ld   bc,$0004
196d: ed b0        ldir
196f: c9           ret
1970: 21 49 1b     ld   hl,$1B49
1973: e5           push hl
1974: 3a a1 f3     ld   a,($F3A1)
1977: 21 7d 19     ld   hl,$197D
197a: c3 08 04     jp   $0408
197d: 8d           adc  a,l
197e: 19           add  hl,de
197f: 8e           adc  a,(hl)
1980: 19           add  hl,de
1981: 8f           adc  a,a
1982: 19           add  hl,de
1983: c0           ret  nz
1984: 19           add  hl,de
1985: c1           pop  bc
1986: 19           add  hl,de
1987: c2 19 c3     jp   nz,$C319
198a: 19           add  hl,de
198b: c4 19 c9     call nz,$C919
198e: c9           ret
198f: 21 c5 19     ld   hl,$19C5
1992: 5e           ld   e,(hl)
1993: 23           inc  hl
1994: 56           ld   d,(hl)
1995: 23           inc  hl
1996: 4e           ld   c,(hl)
1997: 06 00        ld   b,$00
1999: 23           inc  hl
199a: d5           push de
199b: 3a 03 e0     ld   a,($E003)
199e: e6 70        and  $70
19a0: 5f           ld   e,a
19a1: 16 00        ld   d,$00
19a3: 19           add  hl,de
19a4: d1           pop  de
19a5: ed b0        ldir
19a7: 21 48 1a     ld   hl,$1A48
19aa: 5e           ld   e,(hl)
19ab: 23           inc  hl
19ac: 56           ld   d,(hl)
19ad: 23           inc  hl
19ae: 4e           ld   c,(hl)
19af: 06 00        ld   b,$00
19b1: 23           inc  hl
19b2: d5           push de
19b3: 3a 03 e0     ld   a,($E003)
19b6: e6 70        and  $70
19b8: 5f           ld   e,a
19b9: 16 00        ld   d,$00
19bb: 19           add  hl,de
19bc: d1           pop  de
19bd: ed b0        ldir
19bf: c9           ret
19c0: c9           ret
19c1: c9           ret
19c2: c9           ret
19c3: c9           ret
19c4: c9           ret
19c5: 90           sub  b
19c6: d8           ret  c
19c7: 10 00        djnz $19C9
19c9: d0           ret  nc
19ca: a0           and  b
19cb: 80           add  a,b
19cc: 70           ld   (hl),b
19cd: 62           ld   h,d
19ce: 50           ld   d,b
19cf: 63           ld   h,e
19d0: 84           add  a,h
19d1: 95           sub  l
19d2: a6           and  (hl)
19d3: b7           or   a
19d4: d8           ret  c
19d5: ea fb 11     jp   pe,$11FB
19d8: 00           nop
19d9: a0           and  b
19da: 80           add  a,b
19db: 70           ld   (hl),b
19dc: 62           ld   h,d
19dd: 70           ld   (hl),b
19de: 62           ld   h,d
19df: 63           ld   h,e
19e0: 84           add  a,h
19e1: 95           sub  l
19e2: a6           and  (hl)
19e3: b7           or   a
19e4: d8           ret  c
19e5: ea fb 11     jp   pe,$11FB
19e8: 00           nop
19e9: 80           add  a,b
19ea: 70           ld   (hl),b
19eb: 62           ld   h,d
19ec: 50           ld   d,b
19ed: 80           add  a,b
19ee: 70           ld   (hl),b
19ef: 63           ld   h,e
19f0: 84           add  a,h
19f1: 95           sub  l
19f2: a6           and  (hl)
19f3: b7           or   a
19f4: d8           ret  c
19f5: ea fb 11     jp   pe,$11FB
19f8: 00           nop
19f9: 70           ld   (hl),b
19fa: 62           ld   h,d
19fb: 70           ld   (hl),b
19fc: 62           ld   h,d
19fd: a0           and  b
19fe: 80           add  a,b
19ff: 63           ld   h,e
1a00: 84           add  a,h
1a01: 95           sub  l
1a02: a6           and  (hl)
1a03: b7           or   a
1a04: d8           ret  c
1a05: ea fb 11     jp   pe,$11FB
1a08: 00           nop
1a09: 62           ld   h,d
1a0a: 50           ld   d,b
1a0b: 80           add  a,b
1a0c: 70           ld   (hl),b
1a0d: d0           ret  nc
1a0e: a0           and  b
1a0f: 63           ld   h,e
1a10: 84           add  a,h
1a11: 95           sub  l
1a12: a6           and  (hl)
1a13: b7           or   a
1a14: d8           ret  c
1a15: ea fb 11     jp   pe,$11FB
1a18: 00           nop
1a19: 70           ld   (hl),b
1a1a: 62           ld   h,d
1a1b: a0           and  b
1a1c: 80           add  a,b
1a1d: a0           and  b
1a1e: 80           add  a,b
1a1f: 63           ld   h,e
1a20: 84           add  a,h
1a21: 95           sub  l
1a22: a6           and  (hl)
1a23: b7           or   a
1a24: d8           ret  c
1a25: ea fb 11     jp   pe,$11FB
1a28: 00           nop
1a29: 80           add  a,b
1a2a: 70           ld   (hl),b
1a2b: d0           ret  nc
1a2c: a0           and  b
1a2d: 80           add  a,b
1a2e: 70           ld   (hl),b
1a2f: 63           ld   h,e
1a30: 84           add  a,h
1a31: 95           sub  l
1a32: a6           and  (hl)
1a33: b7           or   a
1a34: d8           ret  c
1a35: ea fb 11     jp   pe,$11FB
1a38: 00           nop
1a39: a0           and  b
1a3a: 80           add  a,b
1a3b: a0           and  b
1a3c: 80           add  a,b
1a3d: 70           ld   (hl),b
1a3e: 62           ld   h,d
1a3f: 63           ld   h,e
1a40: 84           add  a,h
1a41: 95           sub  l
1a42: a6           and  (hl)
1a43: b7           or   a
1a44: d8           ret  c
1a45: ea fb 11     jp   pe,$11FB
1a48: 90           sub  b
1a49: dc 10 01     call c,$0110
1a4c: 00           nop
1a4d: 00           nop
1a4e: 00           nop
1a4f: 00           nop
1a50: 00           nop
1a51: 00           nop
1a52: 00           nop
1a53: 00           nop
1a54: 00           nop
1a55: 00           nop
1a56: 00           nop
1a57: 04           inc  b
1a58: 05           dec  b
1a59: 07           rlca
1a5a: 01 01 00     ld   bc,$0001
1a5d: 00           nop
1a5e: 00           nop
1a5f: 00           nop
1a60: 00           nop
1a61: 00           nop
1a62: 00           nop
1a63: 00           nop
1a64: 00           nop
1a65: 00           nop
1a66: 00           nop
1a67: 04           inc  b
1a68: 05           dec  b
1a69: 07           rlca
1a6a: 01 01 00     ld   bc,$0001
1a6d: 00           nop
1a6e: 00           nop
1a6f: 00           nop
1a70: 00           nop
1a71: 00           nop
1a72: 00           nop
1a73: 00           nop
1a74: 00           nop
1a75: 00           nop
1a76: 00           nop
1a77: 04           inc  b
1a78: 05           dec  b
1a79: 07           rlca
1a7a: 01 01 00     ld   bc,$0001
1a7d: 00           nop
1a7e: 00           nop
1a7f: 00           nop
1a80: 00           nop
1a81: 00           nop
1a82: 00           nop
1a83: 00           nop
1a84: 00           nop
1a85: 00           nop
1a86: 00           nop
1a87: 04           inc  b
1a88: 05           dec  b
1a89: 07           rlca
1a8a: 01 01 00     ld   bc,$0001
1a8d: 00           nop
1a8e: 00           nop
1a8f: 00           nop
1a90: 00           nop
1a91: 00           nop
1a92: 00           nop
1a93: 00           nop
1a94: 00           nop
1a95: 00           nop
1a96: 00           nop
1a97: 04           inc  b
1a98: 05           dec  b
1a99: 07           rlca
1a9a: 01 01 00     ld   bc,$0001
1a9d: 00           nop
1a9e: 00           nop
1a9f: 00           nop
1aa0: 00           nop
1aa1: 00           nop
1aa2: 00           nop
1aa3: 00           nop
1aa4: 00           nop
1aa5: 00           nop
1aa6: 00           nop
1aa7: 04           inc  b
1aa8: 05           dec  b
1aa9: 07           rlca
1aaa: 01 01 00     ld   bc,$0001
1aad: 00           nop
1aae: 00           nop
1aaf: 00           nop
1ab0: 00           nop
1ab1: 00           nop
1ab2: 00           nop
1ab3: 00           nop
1ab4: 00           nop
1ab5: 00           nop
1ab6: 00           nop
1ab7: 04           inc  b
1ab8: 05           dec  b
1ab9: 07           rlca
1aba: 01 01 00     ld   bc,$0001
1abd: 00           nop
1abe: 00           nop
1abf: 00           nop
1ac0: 00           nop
1ac1: 00           nop
1ac2: 00           nop
1ac3: 00           nop
1ac4: 00           nop
1ac5: 00           nop
1ac6: 00           nop
1ac7: 04           inc  b
1ac8: 05           dec  b
1ac9: 07           rlca
1aca: 01 dd 1a     ld   bc,$1ADD
1acd: f1           pop  af
1ace: 1a           ld   a,(de)
1acf: f1           pop  af
1ad0: 1a           ld   a,(de)
1ad1: 05           dec  b
1ad2: 1b           dec  de
1ad3: 05           dec  b
1ad4: 1b           dec  de
1ad5: 19           add  hl,de
1ad6: 1b           dec  de
1ad7: 19           add  hl,de
1ad8: 1b           dec  de
1ad9: 2d           dec  l
1ada: 1b           dec  de
1adb: 2d           dec  l
1adc: 1b           dec  de
1add: 00           nop
1ade: 44           ld   b,h
1adf: 66           ld   h,(hl)
1ae0: 88           adc  a,b
1ae1: bb           cp   e
1ae2: ff           rst  $38
1ae3: 95           sub  l
1ae4: b7           or   a
1ae5: da fc 00     jp   c,$00FC
1ae8: 04           inc  b
1ae9: 06 08        ld   b,$08
1aeb: 0b           dec  bc
1aec: 0f           rrca
1aed: 00           nop
1aee: 04           inc  b
1aef: 06 08        ld   b,$08
1af1: 00           nop
1af2: 35           dec  (hl)
1af3: 56           ld   d,(hl)
1af4: 79           ld   a,c
1af5: ac           xor  h
1af6: ff           rst  $38
1af7: 95           sub  l
1af8: b7           or   a
1af9: da fc 00     jp   c,$00FC
1afc: 03           inc  bc
1afd: 05           dec  b
1afe: 07           rlca
1aff: 0a           ld   a,(bc)
1b00: 0f           rrca
1b01: 00           nop
1b02: 04           inc  b
1b03: 06 08        ld   b,$08
1b05: 00           nop
1b06: 43           ld   b,e
1b07: 75           ld   (hl),l
1b08: 97           sub  a
1b09: ba           cp   d
1b0a: ff           rst  $38
1b0b: 95           sub  l
1b0c: b7           or   a
1b0d: da fc 00     jp   c,$00FC
1b10: 05           dec  b
1b11: 08           ex   af,af'
1b12: 0b           dec  bc
1b13: 0e 0f        ld   c,$0F
1b15: 00           nop
1b16: 04           inc  b
1b17: 06 08        ld   b,$08
1b19: 00           nop
1b1a: 44           ld   b,h
1b1b: 66           ld   h,(hl)
1b1c: 88           adc  a,b
1b1d: bb           cp   e
1b1e: ff           rst  $38
1b1f: 95           sub  l
1b20: b7           or   a
1b21: da fc 00     jp   c,$00FC
1b24: 04           inc  b
1b25: 06 08        ld   b,$08
1b27: 0b           dec  bc
1b28: 0f           rrca
1b29: 00           nop
1b2a: 04           inc  b
1b2b: 06 08        ld   b,$08
1b2d: 00           nop
1b2e: 75           ld   (hl),l
1b2f: 96           sub  (hl)
1b30: b9           cp   c
1b31: ec ff 95     call pe,$95FF
1b34: b7           or   a
1b35: da fc 00     jp   c,$00FC
1b38: 00           nop
1b39: 00           nop
1b3a: 00           nop
1b3b: 00           nop
1b3c: 0f           rrca
1b3d: 00           nop
1b3e: 04           inc  b
1b3f: 06 08        ld   b,$08
1b41: 64           ld   h,h
1b42: 96           sub  (hl)
1b43: b9           cp   c
1b44: db 07        in   a,($07)
1b46: 09           add  hl,bc
1b47: 0c           inc  c
1b48: 0e 31        ld   c,$31
1b4a: 40           ld   b,b
1b4b: e3           ex   (sp),hl
1b4c: fb           ei
1b4d: dd 21 30 e0  ld   ix,$E030
1b51: dd 66 00     ld   h,(ix+$00)
1b54: dd 6e 01     ld   l,(ix+$01)
1b57: 22 50 e0     ld   ($E050),hl
1b5a: dd 66 02     ld   h,(ix+$02)
1b5d: dd 6e 03     ld   l,(ix+$03)
1b60: 22 52 e0     ld   ($E052),hl
1b63: 3a 0d e9     ld   a,($E90D)
1b66: a7           and  a
1b67: c2 fc 1d     jp   nz,$1DFC
1b6a: 3e 05        ld   a,$05
1b6c: cd 4b 03     call $034B
1b6f: 21 ff 1d     ld   hl,$1DFF
1b72: 3a 03 e0     ld   a,($E003)
1b75: e6 03        and  $03
1b77: 87           add  a,a
1b78: 5f           ld   e,a
1b79: 16 00        ld   d,$00
1b7b: 19           add  hl,de
1b7c: e5           push hl
1b7d: fd e1        pop  iy
1b7f: dd 66 00     ld   h,(ix+$00)
1b82: dd 6e 01     ld   l,(ix+$01)
1b85: fd 5e 00     ld   e,(iy+$00)
1b88: 16 00        ld   d,$00
1b8a: 19           add  hl,de
1b8b: af           xor  a
1b8c: b3           or   e
1b8d: 28 07        jr   z,$1B96
1b8f: 3a 30 e0     ld   a,($E030)
1b92: ac           xor  h
1b93: ca fc 1d     jp   z,$1DFC
1b96: 44           ld   b,h
1b97: dd 66 02     ld   h,(ix+$02)
1b9a: dd 6e 03     ld   l,(ix+$03)
1b9d: fd 5e 01     ld   e,(iy+$01)
1ba0: 16 00        ld   d,$00
1ba2: 19           add  hl,de
1ba3: af           xor  a
1ba4: b3           or   e
1ba5: 28 07        jr   z,$1BAE
1ba7: 3a 32 e0     ld   a,($E032)
1baa: ac           xor  h
1bab: ca fc 1d     jp   z,$1DFC
1bae: 4c           ld   c,h
1baf: 3a e7 e0     ld   a,($E0E7)
1bb2: a7           and  a
1bb3: 20 0e        jr   nz,$1BC3
1bb5: 79           ld   a,c
1bb6: e6 07        and  $07
1bb8: 87           add  a,a
1bb9: 87           add  a,a
1bba: 67           ld   h,a
1bbb: 78           ld   a,b
1bbc: e6 03        and  $03
1bbe: 84           add  a,h
1bbf: 47           ld   b,a
1bc0: 04           inc  b
1bc1: 18 0d        jr   $1BD0
1bc3: 79           ld   a,c
1bc4: e6 03        and  $03
1bc6: 87           add  a,a
1bc7: 87           add  a,a
1bc8: 87           add  a,a
1bc9: 67           ld   h,a
1bca: 78           ld   a,b
1bcb: e6 07        and  $07
1bcd: 84           add  a,h
1bce: 47           ld   b,a
1bcf: 04           inc  b
1bd0: 21 07 1e     ld   hl,$1E07
1bd3: 3a a1 f3     ld   a,($F3A1)
1bd6: 87           add  a,a
1bd7: 5f           ld   e,a
1bd8: 16 00        ld   d,$00
1bda: 19           add  hl,de
1bdb: 5e           ld   e,(hl)
1bdc: 23           inc  hl
1bdd: 56           ld   d,(hl)
1bde: 78           ld   a,b
1bdf: 87           add  a,a
1be0: 6f           ld   l,a
1be1: 26 00        ld   h,$00
1be3: 19           add  hl,de
1be4: 5e           ld   e,(hl)
1be5: 23           inc  hl
1be6: 56           ld   d,(hl)
1be7: ed 53 21 e9  ld   ($E921),de
1beb: dd 21 30 e0  ld   ix,$E030
1bef: 2a 21 e9     ld   hl,($E921)
1bf2: 5e           ld   e,(hl)
1bf3: 23           inc  hl
1bf4: 56           ld   d,(hl)
1bf5: 13           inc  de
1bf6: 7a           ld   a,d
1bf7: b3           or   e
1bf8: ca fc 1d     jp   z,$1DFC
1bfb: 11 05 00     ld   de,$0005
1bfe: 19           add  hl,de
1bff: 7e           ld   a,(hl)
1c00: 32 29 e9     ld   ($E929),a
1c03: 23           inc  hl
1c04: 7e           ld   a,(hl)
1c05: 32 30 e9     ld   ($E930),a
1c08: 6f           ld   l,a
1c09: 26 00        ld   h,$00
1c0b: 29           add  hl,hl
1c0c: 29           add  hl,hl
1c0d: 11 a0 ea     ld   de,$EAA0
1c10: 19           add  hl,de
1c11: 7e           ld   a,(hl)
1c12: e6 02        and  $02
1c14: c2 cc 1c     jp   nz,$1CCC
1c17: 22 27 e9     ld   ($E927),hl
1c1a: 3a e7 e0     ld   a,($E0E7)
1c1d: a7           and  a
1c1e: c2 74 1c     jp   nz,$1C74
1c21: 2a 21 e9     ld   hl,($E921)
1c24: 5e           ld   e,(hl)
1c25: 23           inc  hl
1c26: 56           ld   d,(hl)
1c27: dd 66 00     ld   h,(ix+$00)
1c2a: dd 6e 01     ld   l,(ix+$01)
1c2d: fd 4e 00     ld   c,(iy+$00)
1c30: 06 00        ld   b,$00
1c32: 09           add  hl,bc
1c33: 7c           ld   a,h
1c34: e6 03        and  $03
1c36: 67           ld   h,a
1c37: eb           ex   de,hl
1c38: ed 52        sbc  hl,de
1c3a: 09           add  hl,bc
1c3b: 11 20 00     ld   de,$0020
1c3e: 19           add  hl,de
1c3f: 11 40 01     ld   de,$0140
1c42: a7           and  a
1c43: ed 52        sbc  hl,de
1c45: d2 cc 1c     jp   nc,$1CCC
1c48: 2a 21 e9     ld   hl,($E921)
1c4b: 23           inc  hl
1c4c: 23           inc  hl
1c4d: 5e           ld   e,(hl)
1c4e: 23           inc  hl
1c4f: 56           ld   d,(hl)
1c50: dd 66 02     ld   h,(ix+$02)
1c53: dd 6e 03     ld   l,(ix+$03)
1c56: fd 4e 01     ld   c,(iy+$01)
1c59: 06 00        ld   b,$00
1c5b: 09           add  hl,bc
1c5c: 7c           ld   a,h
1c5d: e6 07        and  $07
1c5f: 67           ld   h,a
1c60: eb           ex   de,hl
1c61: ed 52        sbc  hl,de
1c63: 09           add  hl,bc
1c64: 11 20 00     ld   de,$0020
1c67: 19           add  hl,de
1c68: 11 40 01     ld   de,$0140
1c6b: a7           and  a
1c6c: ed 52        sbc  hl,de
1c6e: d2 cc 1c     jp   nc,$1CCC
1c71: c3 c4 1c     jp   $1CC4
1c74: 2a 21 e9     ld   hl,($E921)
1c77: 5e           ld   e,(hl)
1c78: 23           inc  hl
1c79: 56           ld   d,(hl)
1c7a: dd 66 00     ld   h,(ix+$00)
1c7d: dd 6e 01     ld   l,(ix+$01)
1c80: fd 4e 00     ld   c,(iy+$00)
1c83: 06 00        ld   b,$00
1c85: 09           add  hl,bc
1c86: 7c           ld   a,h
1c87: e6 07        and  $07
1c89: 67           ld   h,a
1c8a: eb           ex   de,hl
1c8b: ed 52        sbc  hl,de
1c8d: 09           add  hl,bc
1c8e: 11 20 00     ld   de,$0020
1c91: 19           add  hl,de
1c92: 11 40 01     ld   de,$0140
1c95: a7           and  a
1c96: ed 52        sbc  hl,de
1c98: d2 cc 1c     jp   nc,$1CCC
1c9b: 2a 21 e9     ld   hl,($E921)
1c9e: 23           inc  hl
1c9f: 23           inc  hl
1ca0: 5e           ld   e,(hl)
1ca1: 23           inc  hl
1ca2: 56           ld   d,(hl)
1ca3: dd 66 02     ld   h,(ix+$02)
1ca6: dd 6e 03     ld   l,(ix+$03)
1ca9: fd 4e 01     ld   c,(iy+$01)
1cac: 06 00        ld   b,$00
1cae: 09           add  hl,bc
1caf: 7c           ld   a,h
1cb0: e6 03        and  $03
1cb2: 67           ld   h,a
1cb3: eb           ex   de,hl
1cb4: ed 52        sbc  hl,de
1cb6: 09           add  hl,bc
1cb7: 11 20 00     ld   de,$0020
1cba: 19           add  hl,de
1cbb: 11 40 01     ld   de,$0140
1cbe: a7           and  a
1cbf: ed 52        sbc  hl,de
1cc1: d2 cc 1c     jp   nc,$1CCC
1cc4: cd d9 1c     call $1CD9
1cc7: 3e 05        ld   a,$05
1cc9: cd 4b 03     call $034B
1ccc: 2a 21 e9     ld   hl,($E921)
1ccf: 11 08 00     ld   de,$0008
1cd2: 19           add  hl,de
1cd3: 22 21 e9     ld   ($E921),hl
1cd6: c3 eb 1b     jp   $1BEB
1cd9: 3a e7 e0     ld   a,($E0E7)
1cdc: a7           and  a
1cdd: c2 6e 1d     jp   nz,$1D6E
1ce0: 2a 21 e9     ld   hl,($E921)
1ce3: 5e           ld   e,(hl)
1ce4: 23           inc  hl
1ce5: 56           ld   d,(hl)
1ce6: eb           ex   de,hl
1ce7: 7c           ld   a,h
1ce8: a7           and  a
1ce9: 20 24        jr   nz,$1D0F
1ceb: dd 56 00     ld   d,(ix+$00)
1cee: dd 5e 01     ld   e,(ix+$01)
1cf1: 7a           ld   a,d
1cf2: a7           and  a
1cf3: f2 fe 1c     jp   p,$1CFE
1cf6: 57           ld   d,a
1cf7: ed 52        sbc  hl,de
1cf9: 22 23 e9     ld   ($E923),hl
1cfc: 18 1f        jr   $1D1D
1cfe: 28 0f        jr   z,$1D0F
1d00: fe 04        cp   $04
1d02: 30 0b        jr   nc,$1D0F
1d04: ed 52        sbc  hl,de
1d06: 7c           ld   a,h
1d07: e6 03        and  $03
1d09: 67           ld   h,a
1d0a: 22 23 e9     ld   ($E923),hl
1d0d: 18 0e        jr   $1D1D
1d0f: dd 7e 00     ld   a,(ix+$00)
1d12: e6 03        and  $03
1d14: 57           ld   d,a
1d15: dd 5e 01     ld   e,(ix+$01)
1d18: ed 52        sbc  hl,de
1d1a: 22 23 e9     ld   ($E923),hl
1d1d: 2a 21 e9     ld   hl,($E921)
1d20: 23           inc  hl
1d21: 23           inc  hl
1d22: 5e           ld   e,(hl)
1d23: 23           inc  hl
1d24: 56           ld   d,(hl)
1d25: eb           ex   de,hl
1d26: 7c           ld   a,h
1d27: a7           and  a
1d28: 20 24        jr   nz,$1D4E
1d2a: dd 56 02     ld   d,(ix+$02)
1d2d: dd 5e 03     ld   e,(ix+$03)
1d30: 7a           ld   a,d
1d31: a7           and  a
1d32: f2 3d 1d     jp   p,$1D3D
1d35: 57           ld   d,a
1d36: ed 52        sbc  hl,de
1d38: 22 25 e9     ld   ($E925),hl
1d3b: 18 1f        jr   $1D5C
1d3d: 28 0f        jr   z,$1D4E
1d3f: fe 08        cp   $08
1d41: 30 0b        jr   nc,$1D4E
1d43: ed 52        sbc  hl,de
1d45: 7c           ld   a,h
1d46: e6 07        and  $07
1d48: 67           ld   h,a
1d49: 22 25 e9     ld   ($E925),hl
1d4c: 18 0e        jr   $1D5C
1d4e: dd 7e 02     ld   a,(ix+$02)
1d51: e6 07        and  $07
1d53: 57           ld   d,a
1d54: dd 5e 03     ld   e,(ix+$03)
1d57: ed 52        sbc  hl,de
1d59: 22 25 e9     ld   ($E925),hl
1d5c: 2a 21 e9     ld   hl,($E921)
1d5f: 23           inc  hl
1d60: 23           inc  hl
1d61: 23           inc  hl
1d62: 23           inc  hl
1d63: 5e           ld   e,(hl)
1d64: 23           inc  hl
1d65: 56           ld   d,(hl)
1d66: eb           ex   de,hl
1d67: 3a 29 e9     ld   a,($E929)
1d6a: cd 4b 03     call $034B
1d6d: e9           jp   (hl)
1d6e: 2a 21 e9     ld   hl,($E921)
1d71: 5e           ld   e,(hl)
1d72: 23           inc  hl
1d73: 56           ld   d,(hl)
1d74: eb           ex   de,hl
1d75: 7c           ld   a,h
1d76: a7           and  a
1d77: 20 24        jr   nz,$1D9D
1d79: dd 56 00     ld   d,(ix+$00)
1d7c: dd 5e 01     ld   e,(ix+$01)
1d7f: 7a           ld   a,d
1d80: a7           and  a
1d81: f2 8c 1d     jp   p,$1D8C
1d84: 57           ld   d,a
1d85: ed 52        sbc  hl,de
1d87: 22 23 e9     ld   ($E923),hl
1d8a: 18 1f        jr   $1DAB
1d8c: 28 0f        jr   z,$1D9D
1d8e: fe 08        cp   $08
1d90: 30 0b        jr   nc,$1D9D
1d92: ed 52        sbc  hl,de
1d94: 7c           ld   a,h
1d95: e6 07        and  $07
1d97: 67           ld   h,a
1d98: 22 23 e9     ld   ($E923),hl
1d9b: 18 0e        jr   $1DAB
1d9d: dd 7e 00     ld   a,(ix+$00)
1da0: e6 07        and  $07
1da2: 57           ld   d,a
1da3: dd 5e 01     ld   e,(ix+$01)
1da6: ed 52        sbc  hl,de
1da8: 22 23 e9     ld   ($E923),hl
1dab: 2a 21 e9     ld   hl,($E921)
1dae: 23           inc  hl
1daf: 23           inc  hl
1db0: 5e           ld   e,(hl)
1db1: 23           inc  hl
1db2: 56           ld   d,(hl)
1db3: eb           ex   de,hl
1db4: 7c           ld   a,h
1db5: a7           and  a
1db6: 20 24        jr   nz,$1DDC
1db8: dd 56 02     ld   d,(ix+$02)
1dbb: dd 5e 03     ld   e,(ix+$03)
1dbe: 7a           ld   a,d
1dbf: a7           and  a
1dc0: f2 cb 1d     jp   p,$1DCB
1dc3: 57           ld   d,a
1dc4: ed 52        sbc  hl,de
1dc6: 22 25 e9     ld   ($E925),hl
1dc9: 18 1f        jr   $1DEA
1dcb: 28 0f        jr   z,$1DDC
1dcd: fe 04        cp   $04
1dcf: 30 0b        jr   nc,$1DDC
1dd1: ed 52        sbc  hl,de
1dd3: 7c           ld   a,h
1dd4: e6 03        and  $03
1dd6: 67           ld   h,a
1dd7: 22 25 e9     ld   ($E925),hl
1dda: 18 0e        jr   $1DEA
1ddc: dd 7e 02     ld   a,(ix+$02)
1ddf: e6 03        and  $03
1de1: 57           ld   d,a
1de2: dd 5e 03     ld   e,(ix+$03)
1de5: ed 52        sbc  hl,de
1de7: 22 25 e9     ld   ($E925),hl
1dea: 2a 21 e9     ld   hl,($E921)
1ded: 23           inc  hl
1dee: 23           inc  hl
1def: 23           inc  hl
1df0: 23           inc  hl
1df1: 5e           ld   e,(hl)
1df2: 23           inc  hl
1df3: 56           ld   d,(hl)
1df4: eb           ex   de,hl
1df5: 3a 29 e9     ld   a,($E929)
1df8: cd 4b 03     call $034B
1dfb: e9           jp   (hl)
1dfc: c3 17 1e     jp   $1E17
1dff: 00           nop
1e00: 00           nop
1e01: ff           rst  $38
1e02: 00           nop
1e03: 00           nop
1e04: ff           rst  $38
1e05: ff           rst  $38
1e06: ff           rst  $38
1e07: 00           nop
1e08: 80           add  a,b
1e09: 26 83        ld   h,$83
1e0b: 32 87 9e     ld   ($9E87),a
1e0e: 8b           adc  a,e
1e0f: 2a 90 7e     ld   hl,($7E90)
1e12: 94           sub  h
1e13: aa           xor  d
1e14: 99           sbc  a,c
1e15: ce 9e        adc  a,$9E
1e17: 31 40 e3     ld   sp,$E340
1e1a: fb           ei
1e1b: 3e 07        ld   a,$07
1e1d: d3 01        out  ($01),a
1e1f: 32 e3 e0     ld   ($E0E3),a
1e22: cd 00 80     call $8000
1e25: 3e 00        ld   a,$00
1e27: d3 01        out  ($01),a
1e29: 32 e3 e0     ld   ($E0E3),a
1e2c: c3 ce 2e     jp   $2ECE
1e2f: 31 40 e3     ld   sp,$E340
1e32: fb           ei
1e33: 3e 06        ld   a,$06
1e35: cd 4b 03     call $034B
1e38: cd 2a 24     call $242A
1e3b: 21 10 ea     ld   hl,$EA10
1e3e: 11 40 ea     ld   de,$EA40
1e41: 01 20 00     ld   bc,$0020
1e44: ed b0        ldir
1e46: cd 6e 24     call $246E
1e49: 21 30 ea     ld   hl,$EA30
1e4c: 11 60 ea     ld   de,$EA60
1e4f: 01 08 00     ld   bc,$0008
1e52: ed b0        ldir
1e54: 3a 11 e0     ld   a,($E011)
1e57: fe 01        cp   $01
1e59: 28 1c        jr   z,$1E77
1e5b: cd 2a 24     call $242A
1e5e: 21 10 ea     ld   hl,$EA10
1e61: 11 70 ea     ld   de,$EA70
1e64: 01 20 00     ld   bc,$0020
1e67: ed b0        ldir
1e69: cd 6e 24     call $246E
1e6c: 21 30 ea     ld   hl,$EA30
1e6f: 11 90 ea     ld   de,$EA90
1e72: 01 08 00     ld   bc,$0008
1e75: ed b0        ldir
1e77: 3a a1 f3     ld   a,($F3A1)
1e7a: 87           add  a,a
1e7b: 47           ld   b,a
1e7c: 87           add  a,a
1e7d: 80           add  a,b
1e7e: 5f           ld   e,a
1e7f: 16 00        ld   d,$00
1e81: 21 9c b1     ld   hl,$B19C
1e84: 19           add  hl,de
1e85: 7e           ld   a,(hl)
1e86: 32 59 e0     ld   ($E059),a
1e89: 23           inc  hl
1e8a: 7e           ld   a,(hl)
1e8b: 32 58 e0     ld   ($E058),a
1e8e: 23           inc  hl
1e8f: 7e           ld   a,(hl)
1e90: 32 5b e0     ld   ($E05B),a
1e93: 23           inc  hl
1e94: 7e           ld   a,(hl)
1e95: 32 5a e0     ld   ($E05A),a
1e98: 23           inc  hl
1e99: 7e           ld   a,(hl)
1e9a: cd 75 03     call $0375
1e9d: 3a 11 e0     ld   a,($E011)
1ea0: fe 01        cp   $01
1ea2: 28 30        jr   z,$1ED4
1ea4: 2a 58 e0     ld   hl,($E058)
1ea7: ed 5b 5a e0  ld   de,($E05A)
1eab: 22 5c e0     ld   ($E05C),hl
1eae: ed 53 5e e0  ld   ($E05E),de
1eb2: af           xor  a
1eb3: 32 05 e9     ld   ($E905),a
1eb6: 32 15 e9     ld   ($E915),a
1eb9: 32 18 e9     ld   ($E918),a
1ebc: 32 07 e9     ld   ($E907),a
1ebf: 32 08 e9     ld   ($E908),a
1ec2: 32 28 e0     ld   ($E028),a
1ec5: 32 0e e9     ld   ($E90E),a
1ec8: 32 0d e9     ld   ($E90D),a
1ecb: 32 14 e0     ld   ($E014),a
1ece: 32 b7 f3     ld   ($F3B7),a
1ed1: 32 54 e0     ld   ($E054),a
1ed4: dd 21 e0 f3  ld   ix,$F3E0
1ed8: fd 21 c0 f3  ld   iy,$F3C0
1edc: c3 4e 22     jp   $224E
1edf: 31 40 e3     ld   sp,$E340
1ee2: fb           ei
1ee3: 3e 06        ld   a,$06
1ee5: cd 4b 03     call $034B
1ee8: 3e 06        ld   a,$06
1eea: cd 65 03     call $0365
1eed: af           xor  a
1eee: 32 05 e9     ld   ($E905),a
1ef1: 32 15 e9     ld   ($E915),a
1ef4: 32 18 e9     ld   ($E918),a
1ef7: 32 07 e9     ld   ($E907),a
1efa: 32 08 e9     ld   ($E908),a
1efd: 32 28 e0     ld   ($E028),a
1f00: 32 0e e9     ld   ($E90E),a
1f03: 32 0d e9     ld   ($E90D),a
1f06: 32 14 e0     ld   ($E014),a
1f09: 32 b7 f3     ld   ($F3B7),a
1f0c: 32 54 e0     ld   ($E054),a
1f0f: 3a ad f3     ld   a,($F3AD)
1f12: fe 02        cp   $02
1f14: 30 05        jr   nc,$1F1B
1f16: 3e 02        ld   a,$02
1f18: 32 ad f3     ld   ($F3AD),a
1f1b: cd fd 03     call $03FD
1f1e: 3e 01        ld   a,$01
1f20: cd 09 01     call $0109
1f23: 3e 03        ld   a,$03
1f25: cd 09 01     call $0109
1f28: 3e 02        ld   a,$02
1f2a: cd 09 01     call $0109
1f2d: 3e 04        ld   a,$04
1f2f: cd 09 01     call $0109
1f32: 3e 08        ld   a,$08
1f34: cd 09 01     call $0109
1f37: 21 80 e1     ld   hl,$E180
1f3a: 11 81 e1     ld   de,$E181
1f3d: 01 1f 00     ld   bc,$001F
1f40: 36 00        ld   (hl),$00
1f42: ed b0        ldir
1f44: 21 00 f4     ld   hl,$F400
1f47: 11 01 f4     ld   de,$F401
1f4a: 01 ff 09     ld   bc,$09FF
1f4d: 36 00        ld   (hl),$00
1f4f: ed b0        ldir
1f51: 21 a0 ed     ld   hl,$EDA0
1f54: 3a 00 e9     ld   a,($E900)
1f57: a7           and  a
1f58: 28 03        jr   z,$1F5D
1f5a: 21 a0 f0     ld   hl,$F0A0
1f5d: e5           push hl
1f5e: d1           pop  de
1f5f: 13           inc  de
1f60: 01 ff 02     ld   bc,$02FF
1f63: 36 00        ld   (hl),$00
1f65: ed b0        ldir
1f67: 16 03        ld   d,$03
1f69: cd d0 03     call $03D0
1f6c: 16 02        ld   d,$02
1f6e: cd d0 03     call $03D0
1f71: cd 04 03     call $0304
1f74: 3e 80        ld   a,$80
1f76: cd 5b 03     call $035B
1f79: cd 2a 24     call $242A
1f7c: 21 10 ea     ld   hl,$EA10
1f7f: 11 40 ea     ld   de,$EA40
1f82: 3a 00 e9     ld   a,($E900)
1f85: a7           and  a
1f86: 28 03        jr   z,$1F8B
1f88: 11 70 ea     ld   de,$EA70
1f8b: 01 20 00     ld   bc,$0020
1f8e: ed b0        ldir
1f90: cd 6e 24     call $246E
1f93: 21 30 ea     ld   hl,$EA30
1f96: 11 60 ea     ld   de,$EA60
1f99: 3a 00 e9     ld   a,($E900)
1f9c: a7           and  a
1f9d: 28 03        jr   z,$1FA2
1f9f: 11 90 ea     ld   de,$EA90
1fa2: 01 08 00     ld   bc,$0008
1fa5: ed b0        ldir
1fa7: 3a a1 f3     ld   a,($F3A1)
1faa: 87           add  a,a
1fab: 47           ld   b,a
1fac: 87           add  a,a
1fad: 80           add  a,b
1fae: 5f           ld   e,a
1faf: 16 00        ld   d,$00
1fb1: 21 9c b1     ld   hl,$B19C
1fb4: 19           add  hl,de
1fb5: dd 21 58 e0  ld   ix,$E058
1fb9: 3a 00 e9     ld   a,($E900)
1fbc: a7           and  a
1fbd: 28 04        jr   z,$1FC3
1fbf: dd 21 5c e0  ld   ix,$E05C
1fc3: 7e           ld   a,(hl)
1fc4: dd 77 01     ld   (ix+$01),a
1fc7: 23           inc  hl
1fc8: 7e           ld   a,(hl)
1fc9: dd 77 00     ld   (ix+$00),a
1fcc: 23           inc  hl
1fcd: 7e           ld   a,(hl)
1fce: dd 77 03     ld   (ix+$03),a
1fd1: 23           inc  hl
1fd2: 7e           ld   a,(hl)
1fd3: dd 77 02     ld   (ix+$02),a
1fd6: 23           inc  hl
1fd7: 7e           ld   a,(hl)
1fd8: cd 75 03     call $0375
1fdb: 21 a0 f3     ld   hl,$F3A0
1fde: 11 c0 f3     ld   de,$F3C0
1fe1: 3a 00 e9     ld   a,($E900)
1fe4: a7           and  a
1fe5: 28 03        jr   z,$1FEA
1fe7: 11 e0 f3     ld   de,$F3E0
1fea: 01 20 00     ld   bc,$0020
1fed: ed b0        ldir
1fef: dd 21 e0 f3  ld   ix,$F3E0
1ff3: fd 21 c0 f3  ld   iy,$F3C0
1ff7: 3a 00 e9     ld   a,($E900)
1ffa: a7           and  a
1ffb: 28 08        jr   z,$2005
1ffd: dd 21 c0 f3  ld   ix,$F3C0
2001: fd 21 e0 f3  ld   iy,$F3E0
2005: 21 a0 f3     ld   hl,$F3A0
2008: fd e5        push iy
200a: d1           pop  de
200b: 01 20 00     ld   bc,$0020
200e: ed b0        ldir
2010: c3 4e 22     jp   $224E
2013: 31 40 e3     ld   sp,$E340
2016: fb           ei
2017: 3e 06        ld   a,$06
2019: cd 4b 03     call $034B
201c: af           xor  a
201d: 32 05 e9     ld   ($E905),a
2020: 32 15 e9     ld   ($E915),a
2023: 32 18 e9     ld   ($E918),a
2026: 32 07 e9     ld   ($E907),a
2029: 32 08 e9     ld   ($E908),a
202c: 32 28 e0     ld   ($E028),a
202f: 32 0e e9     ld   ($E90E),a
2032: 32 0d e9     ld   ($E90D),a
2035: 32 54 e0     ld   ($E054),a
2038: 3e 02        ld   a,$02
203a: 32 ad f3     ld   ($F3AD),a
203d: cd fd 03     call $03FD
2040: 3e 01        ld   a,$01
2042: cd 09 01     call $0109
2045: 3e 03        ld   a,$03
2047: cd 09 01     call $0109
204a: 3e 02        ld   a,$02
204c: cd 09 01     call $0109
204f: 3e 04        ld   a,$04
2051: cd 09 01     call $0109
2054: 3e 08        ld   a,$08
2056: cd 09 01     call $0109
2059: 21 80 e1     ld   hl,$E180
205c: 11 81 e1     ld   de,$E181
205f: 01 1f 00     ld   bc,$001F
2062: 36 00        ld   (hl),$00
2064: ed b0        ldir
2066: 21 00 f4     ld   hl,$F400
2069: 11 01 f4     ld   de,$F401
206c: 01 ff 09     ld   bc,$09FF
206f: 36 00        ld   (hl),$00
2071: ed b0        ldir
2073: 16 03        ld   d,$03
2075: cd d0 03     call $03D0
2078: 16 02        ld   d,$02
207a: cd d0 03     call $03D0
207d: cd 04 03     call $0304
2080: 3a 10 e0     ld   a,($E010)
2083: a7           and  a
2084: ca d3 23     jp   z,$23D3
2087: dd 21 c0 f3  ld   ix,$F3C0
208b: fd 21 e0 f3  ld   iy,$F3E0
208f: 3a 00 e9     ld   a,($E900)
2092: a7           and  a
2093: 28 08        jr   z,$209D
2095: dd 21 e0 f3  ld   ix,$F3E0
2099: fd 21 c0 f3  ld   iy,$F3C0
209d: 21 a0 f3     ld   hl,$F3A0
20a0: 35           dec  (hl)
20a1: c2 e2 21     jp   nz,$21E2
20a4: 3e 31        ld   a,$31
20a6: cd e2 03     call $03E2
20a9: 16 00        ld   d,$00
20ab: 1e 08        ld   e,$08
20ad: cd d0 03     call $03D0
20b0: 3e 07        ld   a,$07
20b2: cd 3e 03     call $033E
20b5: 16 01        ld   d,$01
20b7: 1e 08        ld   e,$08
20b9: cd d0 03     call $03D0
20bc: cd 04 03     call $0304
20bf: cd fd 03     call $03FD
20c2: 3e 02        ld   a,$02
20c4: cd 65 03     call $0365
20c7: 3a a1 f3     ld   a,($F3A1)
20ca: fe 08        cp   $08
20cc: ca ad 21     jp   z,$21AD
20cf: db 04        in   a,($04)
20d1: e6 40        and  $40
20d3: ca ad 21     jp   z,$21AD
20d6: 3e 03        ld   a,$03
20d8: cd 51 03     call $0351
20db: 3e 34        ld   a,$34
20dd: cd e2 03     call $03E2
20e0: 16 00        ld   d,$00
20e2: 1e 19        ld   e,$19
20e4: cd d0 03     call $03D0
20e7: 1e 00        ld   e,$00
20e9: cd d0 03     call $03D0
20ec: 21 88 b8     ld   hl,$B888
20ef: 06 0a        ld   b,$0A
20f1: 5e           ld   e,(hl)
20f2: 23           inc  hl
20f3: 56           ld   d,(hl)
20f4: 23           inc  hl
20f5: e5           push hl
20f6: c5           push bc
20f7: 21 ee d1     ld   hl,$D1EE
20fa: cd 97 05     call $0597
20fd: 06 19        ld   b,$19
20ff: c5           push bc
2100: cd 89 13     call $1389
2103: 21 f8 e1     ld   hl,$E1F8
2106: cd 9c 03     call $039C
2109: 18 55        jr   $2160
210b: db 00        in   a,($00)
210d: 2f           cpl
210e: e6 03        and  $03
2110: 28 4e        jr   z,$2160
2112: 21 ff e1     ld   hl,$E1FF
2115: cd 28 05     call $0528
2118: 3a 25 e0     ld   a,($E025)
211b: 32 a0 f3     ld   ($F3A0),a
211e: 3a 00 e9     ld   a,($E900)
2121: a7           and  a
2122: 20 1c        jr   nz,$2140
2124: 21 e8 e1     ld   hl,$E1E8
2127: 11 e9 e1     ld   de,$E1E9
212a: 01 07 00     ld   bc,$0007
212d: 36 00        ld   (hl),$00
212f: ed b0        ldir
2131: 16 00        ld   d,$00
2133: 1e 1a        ld   e,$1A
2135: cd d0 03     call $03D0
2138: cd 04 03     call $0304
213b: cd 3f 05     call $053F
213e: 18 1a        jr   $215A
2140: 21 f0 e1     ld   hl,$E1F0
2143: 11 f1 e1     ld   de,$E1F1
2146: 01 07 00     ld   bc,$0007
2149: 36 00        ld   (hl),$00
214b: ed b0        ldir
214d: 16 00        ld   d,$00
214f: 1e 1b        ld   e,$1B
2151: cd d0 03     call $03D0
2154: cd 04 03     call $0304
2157: cd 47 05     call $0547
215a: c1           pop  bc
215b: c1           pop  bc
215c: e1           pop  hl
215d: c3 8a 21     jp   $218A
2160: cd 08 03     call $0308
2163: c1           pop  bc
2164: 10 99        djnz $20FF
2166: c1           pop  bc
2167: e1           pop  hl
2168: 05           dec  b
2169: c2 f1 20     jp   nz,$20F1
216c: cd fd 03     call $03FD
216f: 16 01        ld   d,$01
2171: 1e 19        ld   e,$19
2173: cd d0 03     call $03D0
2176: 1e 00        ld   e,$00
2178: cd d0 03     call $03D0
217b: cd 04 03     call $0304
217e: 21 ee d1     ld   hl,$D1EE
2181: 11 24 b2     ld   de,$B224
2184: cd 97 05     call $0597
2187: c3 ad 21     jp   $21AD
218a: cd fd 03     call $03FD
218d: 16 01        ld   d,$01
218f: 1e 19        ld   e,$19
2191: cd d0 03     call $03D0
2194: 1e 00        ld   e,$00
2196: cd d0 03     call $03D0
2199: cd 04 03     call $0304
219c: 21 ee d1     ld   hl,$D1EE
219f: 11 24 b2     ld   de,$B224
21a2: cd 97 05     call $0597
21a5: 3e 03        ld   a,$03
21a7: cd 7b 03     call $037B
21aa: c3 e2 21     jp   $21E2
21ad: 3e 02        ld   a,$02
21af: cd 65 03     call $0365
21b2: 3e 04        ld   a,$04
21b4: cd 91 03     call $0391
21b7: 3e 2e        ld   a,$2E
21b9: cd e2 03     call $03E2
21bc: 2a 30 e0     ld   hl,($E030)
21bf: e5           push hl
21c0: 2a 32 e0     ld   hl,($E032)
21c3: e5           push hl
21c4: dd e5        push ix
21c6: fd e5        push iy
21c8: cd d2 50     call $50D2
21cb: fd e1        pop  iy
21cd: dd e1        pop  ix
21cf: e1           pop  hl
21d0: 22 32 e0     ld   ($E032),hl
21d3: e1           pop  hl
21d4: 22 30 e0     ld   ($E030),hl
21d7: cd fd 03     call $03FD
21da: 16 02        ld   d,$02
21dc: cd d0 03     call $03D0
21df: cd 04 03     call $0304
21e2: cd fd 03     call $03FD
21e5: 21 a0 f3     ld   hl,$F3A0
21e8: dd e5        push ix
21ea: d1           pop  de
21eb: 01 20 00     ld   bc,$0020
21ee: ed b0        ldir
21f0: 21 10 ea     ld   hl,$EA10
21f3: 11 40 ea     ld   de,$EA40
21f6: 3a 00 e9     ld   a,($E900)
21f9: a7           and  a
21fa: 28 03        jr   z,$21FF
21fc: 11 70 ea     ld   de,$EA70
21ff: 01 30 00     ld   bc,$0030
2202: ed b0        ldir
2204: 21 a0 ea     ld   hl,$EAA0
2207: 11 a0 ed     ld   de,$EDA0
220a: 3a 00 e9     ld   a,($E900)
220d: a7           and  a
220e: 28 03        jr   z,$2213
2210: 11 a0 f0     ld   de,$F0A0
2213: 06 c0        ld   b,$C0
2215: 7e           ld   a,(hl)
2216: f6 01        or   $01
2218: ee 01        xor  $01
221a: 12           ld   (de),a
221b: 23           inc  hl
221c: 13           inc  de
221d: 7e           ld   a,(hl)
221e: 12           ld   (de),a
221f: 23           inc  hl
2220: 13           inc  de
2221: 7e           ld   a,(hl)
2222: 12           ld   (de),a
2223: 23           inc  hl
2224: 13           inc  de
2225: 7e           ld   a,(hl)
2226: 12           ld   (de),a
2227: 23           inc  hl
2228: 13           inc  de
2229: 10 ea        djnz $2215
222b: dd e5        push ix
222d: cd 32 25     call $2532
2230: dd e1        pop  ix
2232: fd 7e 00     ld   a,(iy+$00)
2235: a7           and  a
2236: 28 0b        jr   z,$2243
2238: 3a 00 e9     ld   a,($E900)
223b: ee 01        xor  $01
223d: 32 00 e9     ld   ($E900),a
2240: c3 4e 22     jp   $224E
2243: dd 7e 00     ld   a,(ix+$00)
2246: a7           and  a
2247: ca d3 23     jp   z,$23D3
224a: dd e5        push ix
224c: fd e1        pop  iy
224e: 3e 06        ld   a,$06
2250: cd 4b 03     call $034B
2253: 21 cc b1     ld   hl,$B1CC
2256: 11 00 f4     ld   de,$F400
2259: 01 40 00     ld   bc,$0040
225c: ed b0        ldir
225e: fd e5        push iy
2260: e1           pop  hl
2261: 11 a0 f3     ld   de,$F3A0
2264: 01 20 00     ld   bc,$0020
2267: ed b0        ldir
2269: 3a b6 f3     ld   a,($F3B6)
226c: 32 0e f4     ld   ($F40E),a
226f: 2a b1 f3     ld   hl,($F3B1)
2272: 11 00 02     ld   de,$0200
2275: a7           and  a
2276: ed 52        sbc  hl,de
2278: 30 04        jr   nc,$227E
227a: ed 53 b1 f3  ld   ($F3B1),de
227e: 11 10 ea     ld   de,$EA10
2281: 21 40 ea     ld   hl,$EA40
2284: 3a 00 e9     ld   a,($E900)
2287: a7           and  a
2288: 28 03        jr   z,$228D
228a: 21 70 ea     ld   hl,$EA70
228d: 01 30 00     ld   bc,$0030
2290: ed b0        ldir
2292: 11 a0 ea     ld   de,$EAA0
2295: 21 a0 ed     ld   hl,$EDA0
2298: 3a 00 e9     ld   a,($E900)
229b: a7           and  a
229c: 28 03        jr   z,$22A1
229e: 21 a0 f0     ld   hl,$F0A0
22a1: 01 00 03     ld   bc,$0300
22a4: ed b0        ldir
22a6: db 03        in   a,($03)
22a8: e6 40        and  $40
22aa: 20 07        jr   nz,$22B3
22ac: 3e 40        ld   a,$40
22ae: cd 5b 03     call $035B
22b1: 18 05        jr   $22B8
22b3: 3e 40        ld   a,$40
22b5: cd 86 03     call $0386
22b8: db 04        in   a,($04)
22ba: e6 80        and  $80
22bc: 28 18        jr   z,$22D6
22be: 3a 00 e9     ld   a,($E900)
22c1: a7           and  a
22c2: 28 12        jr   z,$22D6
22c4: db 03        in   a,($03)
22c6: e6 40        and  $40
22c8: 20 07        jr   nz,$22D1
22ca: 3e 40        ld   a,$40
22cc: cd 86 03     call $0386
22cf: 18 05        jr   $22D6
22d1: 3e 40        ld   a,$40
22d3: cd 5b 03     call $035B
22d6: 3e 06        ld   a,$06
22d8: cd 4b 03     call $034B
22db: 3a 10 e0     ld   a,($E010)
22de: a7           and  a
22df: 28 1d        jr   z,$22FE
22e1: 3a b3 f3     ld   a,($F3B3)
22e4: a7           and  a
22e5: 20 17        jr   nz,$22FE
22e7: cd ec b8     call $B8EC
22ea: 3e 28        ld   a,$28
22ec: cd af 4f     call $4FAF
22ef: 2a a7 f3     ld   hl,($F3A7)
22f2: 11 c8 00     ld   de,$00C8
22f5: 19           add  hl,de
22f6: 22 a7 f3     ld   ($F3A7),hl
22f9: 3e 02        ld   a,$02
22fb: 32 ad f3     ld   ($F3AD),a
22fe: 2a 58 e0     ld   hl,($E058)
2301: ed 5b 5a e0  ld   de,($E05A)
2305: 3a 00 e9     ld   a,($E900)
2308: a7           and  a
2309: 28 07        jr   z,$2312
230b: 2a 5c e0     ld   hl,($E05C)
230e: ed 5b 5e e0  ld   de,($E05E)
2312: 22 30 e0     ld   ($E030),hl
2315: ed 53 32 e0  ld   ($E032),de
2319: af           xor  a
231a: 32 14 e0     ld   ($E014),a
231d: cd 04 24     call $2404
2320: cd e4 24     call $24E4
2323: cd b2 24     call $24B2
2326: cd 20 26     call $2620
2329: cd d8 25     call $25D8
232c: cd 17 50     call $5017
232f: cd 43 50     call $5043
2332: cd 2c 50     call $502C
2335: cd f3 25     call $25F3
2338: cd 60 26     call $2660
233b: 3a a1 f3     ld   a,($F3A1)
233e: c6 21        add  a,$21
2340: cd e2 03     call $03E2
2343: 3a a1 f3     ld   a,($F3A1)
2346: 21 4c 23     ld   hl,$234C
2349: c3 08 04     jp   $0408
234c: 64           ld   h,h
234d: 23           inc  hl
234e: 64           ld   h,h
234f: 23           inc  hl
2350: 64           ld   h,h
2351: 23           inc  hl
2352: 5c           ld   e,h
2353: 23           inc  hl
2354: 64           ld   h,h
2355: 23           inc  hl
2356: 64           ld   h,h
2357: 23           inc  hl
2358: 64           ld   h,h
2359: 23           inc  hl
235a: 5c           ld   e,h
235b: 23           inc  hl
235c: 3e 02        ld   a,$02
235e: 01 93 27     ld   bc,$2793
2361: cd f6 00     call $00F6
2364: 3e 04        ld   a,$04
2366: 01 12 2a     ld   bc,$2A12
2369: cd f6 00     call $00F6
236c: 3e 80        ld   a,$80
236e: cd 86 03     call $0386
2371: 3e 06        ld   a,$06
2373: cd 91 03     call $0391
2376: 3a 10 e0     ld   a,($E010)
2379: a7           and  a
237a: 28 4c        jr   z,$23C8
237c: 16 00        ld   d,$00
237e: 1e 16        ld   e,$16
2380: cd d0 03     call $03D0
2383: 1e 17        ld   e,$17
2385: 3a 00 e9     ld   a,($E900)
2388: 83           add  a,e
2389: 5f           ld   e,a
238a: cd d0 03     call $03D0
238d: 1e 12        ld   e,$12
238f: cd d0 03     call $03D0
2392: 3a a0 f3     ld   a,($F3A0)
2395: fe 02        cp   $02
2397: 1c           inc  e
2398: d4 d0 03     call nc,$03D0
239b: cd 04 03     call $0304
239e: 21 53 d1     ld   hl,$D153
23a1: 3a a1 f3     ld   a,($F3A1)
23a4: 3c           inc  a
23a5: 77           ld   (hl),a
23a6: cb d4        set  2,h
23a8: 36 00        ld   (hl),$00
23aa: 21 30 d2     ld   hl,$D230
23ad: 3a a0 f3     ld   a,($F3A0)
23b0: 77           ld   (hl),a
23b1: cd 24 03     call $0324
23b4: 16 01        ld   d,$01
23b6: 1e 16        ld   e,$16
23b8: cd d0 03     call $03D0
23bb: 1e 17        ld   e,$17
23bd: cd d0 03     call $03D0
23c0: 1e 12        ld   e,$12
23c2: cd d0 03     call $03D0
23c5: cd 04 03     call $0304
23c8: 3e 01        ld   a,$01
23ca: 01 20 2b     ld   bc,$2B20
23cd: cd f6 00     call $00F6
23d0: c3 2b 19     jp   $192B
23d3: cd fd 03     call $03FD
23d6: 3e 40        ld   a,$40
23d8: cd 86 03     call $0386
23db: 3a 0a e0     ld   a,($E00A)
23de: a7           and  a
23df: 28 05        jr   z,$23E6
23e1: 3e 40        ld   a,$40
23e3: cd 5b 03     call $035B
23e6: 3e 02        ld   a,$02
23e8: cd 09 01     call $0109
23eb: 3e 04        ld   a,$04
23ed: cd 09 01     call $0109
23f0: 3e 01        ld   a,$01
23f2: cd 09 01     call $0109
23f5: 3e 07        ld   a,$07
23f7: cd 09 01     call $0109
23fa: 3a 10 e0     ld   a,($E010)
23fd: a7           and  a
23fe: c2 87 0a     jp   nz,$0A87
2401: c3 c8 0a     jp   $0AC8
2404: 3e 06        ld   a,$06
2406: cd 65 03     call $0365
2409: 3a 14 e0     ld   a,($E014)
240c: e6 02        and  $02
240e: c0           ret  nz
240f: cd 58 80     call $8058
2412: db 00        in   a,($00)
2414: e6 04        and  $04
2416: 20 0c        jr   nz,$2424
2418: d3 02        out  ($02),a
241a: 2a 12 e0     ld   hl,($E012)
241d: 11 fa ff     ld   de,$FFFA
2420: 19           add  hl,de
2421: 22 12 e0     ld   ($E012),hl
2424: cd 00 03     call $0300
2427: c3 09 24     jp   $2409
242a: 3a a1 f3     ld   a,($F3A1)
242d: 87           add  a,a
242e: 5f           ld   e,a
242f: 16 00        ld   d,$00
2431: 21 18 b7     ld   hl,$B718
2434: 19           add  hl,de
2435: 5e           ld   e,(hl)
2436: 23           inc  hl
2437: 56           ld   d,(hl)
2438: eb           ex   de,hl
2439: 11 10 ea     ld   de,$EA10
243c: 01 20 00     ld   bc,$0020
243f: ed b0        ldir
2441: 06 10        ld   b,$10
2443: c5           push bc
2444: 21 10 ea     ld   hl,$EA10
2447: 3a 09 e0     ld   a,($E009)
244a: 0f           rrca
244b: e6 1f        and  $1F
244d: 5f           ld   e,a
244e: 16 00        ld   d,$00
2450: 19           add  hl,de
2451: eb           ex   de,hl
2452: 2a 08 e0     ld   hl,($E008)
2455: 7c           ld   a,h
2456: 0f           rrca
2457: 85           add  a,l
2458: 0f           rrca
2459: e6 1f        and  $1F
245b: 4f           ld   c,a
245c: 06 00        ld   b,$00
245e: 21 10 ea     ld   hl,$EA10
2461: 09           add  hl,bc
2462: 46           ld   b,(hl)
2463: 1a           ld   a,(de)
2464: 77           ld   (hl),a
2465: 78           ld   a,b
2466: 12           ld   (de),a
2467: c1           pop  bc
2468: cd 04 03     call $0304
246b: 10 d6        djnz $2443
246d: c9           ret
246e: 3a a1 f3     ld   a,($F3A1)
2471: 87           add  a,a
2472: 5f           ld   e,a
2473: 16 00        ld   d,$00
2475: 21 28 b8     ld   hl,$B828
2478: 19           add  hl,de
2479: 5e           ld   e,(hl)
247a: 23           inc  hl
247b: 56           ld   d,(hl)
247c: eb           ex   de,hl
247d: 11 30 ea     ld   de,$EA30
2480: 01 08 00     ld   bc,$0008
2483: ed b0        ldir
2485: 06 08        ld   b,$08
2487: c5           push bc
2488: 21 30 ea     ld   hl,$EA30
248b: 3a 09 e0     ld   a,($E009)
248e: 0f           rrca
248f: e6 07        and  $07
2491: 5f           ld   e,a
2492: 16 00        ld   d,$00
2494: 19           add  hl,de
2495: eb           ex   de,hl
2496: 2a 08 e0     ld   hl,($E008)
2499: 7c           ld   a,h
249a: 0f           rrca
249b: 85           add  a,l
249c: 0f           rrca
249d: e6 07        and  $07
249f: 4f           ld   c,a
24a0: 06 00        ld   b,$00
24a2: 21 30 ea     ld   hl,$EA30
24a5: 09           add  hl,bc
24a6: 46           ld   b,(hl)
24a7: 1a           ld   a,(de)
24a8: 77           ld   (hl),a
24a9: 78           ld   a,b
24aa: 12           ld   (de),a
24ab: c1           pop  bc
24ac: cd 04 03     call $0304
24af: 10 d6        djnz $2487
24b1: c9           ret
24b2: 3e 06        ld   a,$06
24b4: cd 4b 03     call $034B
24b7: 3a 22 e0     ld   a,($E022)
24ba: e6 07        and  $07
24bc: 47           ld   b,a
24bd: 87           add  a,a
24be: 87           add  a,a
24bf: 80           add  a,b
24c0: 5f           ld   e,a
24c1: 16 00        ld   d,$00
24c3: d5           push de
24c4: 21 c8 b6     ld   hl,$B6C8
24c7: 19           add  hl,de
24c8: 3a ad f3     ld   a,($F3AD)
24cb: 5f           ld   e,a
24cc: 16 00        ld   d,$00
24ce: 19           add  hl,de
24cf: 7e           ld   a,(hl)
24d0: 32 2b f4     ld   ($F42B),a
24d3: d1           pop  de
24d4: 21 f0 b6     ld   hl,$B6F0
24d7: 19           add  hl,de
24d8: 3a ac f3     ld   a,($F3AC)
24db: 5f           ld   e,a
24dc: 16 00        ld   d,$00
24de: 19           add  hl,de
24df: 7e           ld   a,(hl)
24e0: 32 0d f4     ld   ($F40D),a
24e3: c9           ret
24e4: 3e 00        ld   a,$00
24e6: cd 6f 03     call $036F
24e9: 3e 06        ld   a,$06
24eb: cd 4b 03     call $034B
24ee: 3a a1 f3     ld   a,($F3A1)
24f1: 87           add  a,a
24f2: 47           ld   b,a
24f3: 87           add  a,a
24f4: 80           add  a,b
24f5: 5f           ld   e,a
24f6: 16 00        ld   d,$00
24f8: 21 9c b1     ld   hl,$B19C
24fb: 19           add  hl,de
24fc: 23           inc  hl
24fd: 23           inc  hl
24fe: 23           inc  hl
24ff: 23           inc  hl
2500: 7e           ld   a,(hl)
2501: cd 75 03     call $0375
2504: 21 00 80     ld   hl,$8000
2507: 11 00 c0     ld   de,$C000
250a: 3a a1 f3     ld   a,($F3A1)
250d: c6 08        add  a,$08
250f: cd 4b 03     call $034B
2512: 06 04        ld   b,$04
2514: c5           push bc
2515: 01 00 10     ld   bc,$1000
2518: ed b0        ldir
251a: c1           pop  bc
251b: 3a e6 e0     ld   a,($E0E6)
251e: 3c           inc  a
251f: cd 6f 03     call $036F
2522: 11 00 c0     ld   de,$C000
2525: 10 ed        djnz $2514
2527: 3e 00        ld   a,$00
2529: cd 6f 03     call $036F
252c: 3e 06        ld   a,$06
252e: cd 4b 03     call $034B
2531: c9           ret
2532: dd 21 58 e0  ld   ix,$E058
2536: 3a 00 e9     ld   a,($E900)
2539: a7           and  a
253a: 28 04        jr   z,$2540
253c: dd 21 5c e0  ld   ix,$E05C
2540: 3a e7 e0     ld   a,($E0E7)
2543: a7           and  a
2544: c2 8f 25     jp   nz,$258F
2547: 3a a1 f3     ld   a,($F3A1)
254a: 87           add  a,a
254b: 5f           ld   e,a
254c: 16 00        ld   d,$00
254e: 21 b8 b2     ld   hl,$B2B8
2551: 19           add  hl,de
2552: 5e           ld   e,(hl)
2553: 23           inc  hl
2554: 56           ld   d,(hl)
2555: d5           push de
2556: 2a 32 e0     ld   hl,($E032)
2559: 7c           ld   a,h
255a: 65           ld   h,l
255b: 6f           ld   l,a
255c: 11 90 00     ld   de,$0090
255f: 19           add  hl,de
2560: 7c           ld   a,h
2561: e6 07        and  $07
2563: 87           add  a,a
2564: 87           add  a,a
2565: 47           ld   b,a
2566: 2a 30 e0     ld   hl,($E030)
2569: 7c           ld   a,h
256a: 65           ld   h,l
256b: 6f           ld   l,a
256c: 11 70 00     ld   de,$0070
256f: 19           add  hl,de
2570: 7c           ld   a,h
2571: e6 03        and  $03
2573: 80           add  a,b
2574: e1           pop  hl
2575: 87           add  a,a
2576: 87           add  a,a
2577: 5f           ld   e,a
2578: 16 00        ld   d,$00
257a: 19           add  hl,de
257b: 7e           ld   a,(hl)
257c: dd 77 00     ld   (ix+$00),a
257f: 23           inc  hl
2580: 7e           ld   a,(hl)
2581: dd 77 01     ld   (ix+$01),a
2584: 23           inc  hl
2585: 7e           ld   a,(hl)
2586: dd 77 02     ld   (ix+$02),a
2589: 23           inc  hl
258a: 7e           ld   a,(hl)
258b: dd 77 03     ld   (ix+$03),a
258e: c9           ret
258f: 3a a1 f3     ld   a,($F3A1)
2592: 87           add  a,a
2593: 5f           ld   e,a
2594: 16 00        ld   d,$00
2596: 21 b8 b2     ld   hl,$B2B8
2599: 19           add  hl,de
259a: 5e           ld   e,(hl)
259b: 23           inc  hl
259c: 56           ld   d,(hl)
259d: d5           push de
259e: 2a 32 e0     ld   hl,($E032)
25a1: 7c           ld   a,h
25a2: 65           ld   h,l
25a3: 6f           ld   l,a
25a4: 11 90 00     ld   de,$0090
25a7: 19           add  hl,de
25a8: 7c           ld   a,h
25a9: e6 03        and  $03
25ab: 87           add  a,a
25ac: 87           add  a,a
25ad: 87           add  a,a
25ae: 47           ld   b,a
25af: 2a 30 e0     ld   hl,($E030)
25b2: 7c           ld   a,h
25b3: 65           ld   h,l
25b4: 6f           ld   l,a
25b5: 11 70 00     ld   de,$0070
25b8: 19           add  hl,de
25b9: 7c           ld   a,h
25ba: e6 07        and  $07
25bc: 80           add  a,b
25bd: e1           pop  hl
25be: 87           add  a,a
25bf: 87           add  a,a
25c0: 5f           ld   e,a
25c1: 16 00        ld   d,$00
25c3: 19           add  hl,de
25c4: 7e           ld   a,(hl)
25c5: dd 77 00     ld   (ix+$00),a
25c8: 23           inc  hl
25c9: 7e           ld   a,(hl)
25ca: dd 77 01     ld   (ix+$01),a
25cd: 23           inc  hl
25ce: 7e           ld   a,(hl)
25cf: dd 77 02     ld   (ix+$02),a
25d2: 23           inc  hl
25d3: 7e           ld   a,(hl)
25d4: dd 77 03     ld   (ix+$03),a
25d7: c9           ret
25d8: 21 b8 d0     ld   hl,$D0B8
25db: 11 0c b2     ld   de,$B20C
25de: cd 97 05     call $0597
25e1: 21 73 d3     ld   hl,$D373
25e4: 11 1c b2     ld   de,$B21C
25e7: cd 97 05     call $0597
25ea: 21 67 d3     ld   hl,$D367
25ed: 11 14 b2     ld   de,$B214
25f0: c3 97 05     jp   $0597
25f3: 3e 06        ld   a,$06
25f5: cd 4b 03     call $034B
25f8: 3a ac f3     ld   a,($F3AC)
25fb: 87           add  a,a
25fc: 5f           ld   e,a
25fd: 16 00        ld   d,$00
25ff: 21 2c b2     ld   hl,$B22C
2602: 19           add  hl,de
2603: 5e           ld   e,(hl)
2604: 23           inc  hl
2605: 56           ld   d,(hl)
2606: 21 6b d3     ld   hl,$D36B
2609: cd 97 05     call $0597
260c: 3a ad f3     ld   a,($F3AD)
260f: 87           add  a,a
2610: 5f           ld   e,a
2611: 16 00        ld   d,$00
2613: 21 5e b2     ld   hl,$B25E
2616: 19           add  hl,de
2617: 5e           ld   e,(hl)
2618: 23           inc  hl
2619: 56           ld   d,(hl)
261a: 21 6f d3     ld   hl,$D36F
261d: c3 97 05     jp   $0597
2620: 16 00        ld   d,$00
2622: 1e 11        ld   e,$11
2624: cd d0 03     call $03D0
2627: 21 a7 d0     ld   hl,$D0A7
262a: 11 a8 d0     ld   de,$D0A8
262d: 01 12 00     ld   bc,$0012
2630: 36 20        ld   (hl),$20
2632: ed b0        ldir
2634: 21 a7 d4     ld   hl,$D4A7
2637: 11 a8 d4     ld   de,$D4A8
263a: 01 12 00     ld   bc,$0012
263d: 36 00        ld   (hl),$00
263f: ed b0        ldir
2641: 21 a7 d0     ld   hl,$D0A7
2644: 3a b6 f3     ld   a,($F3B6)
2647: 47           ld   b,a
2648: 36 80        ld   (hl),$80
264a: 23           inc  hl
264b: 36 81        ld   (hl),$81
264d: 23           inc  hl
264e: 10 f8        djnz $2648
2650: 21 78 b8     ld   hl,$B878
2653: 11 a7 d4     ld   de,$D4A7
2656: 3a b6 f3     ld   a,($F3B6)
2659: 87           add  a,a
265a: 4f           ld   c,a
265b: 06 00        ld   b,$00
265d: ed b0        ldir
265f: c9           ret
2660: af           xor  a
2661: 32 01 e9     ld   ($E901),a
2664: 32 02 e9     ld   ($E902),a
2667: 3a ad f3     ld   a,($F3AD)
266a: a7           and  a
266b: c2 b3 26     jp   nz,$26B3
266e: dd 21 ec ff  ld   ix,$FFEC
2672: dd 36 00 c7  ld   (ix+$00),$C7
2676: dd 36 04 c6  ld   (ix+$04),$C6
267a: dd 36 08 cf  ld   (ix+$08),$CF
267e: dd 36 0c ce  ld   (ix+$0c),$CE
2682: dd 36 01 48  ld   (ix+$01),$48
2686: dd 36 05 48  ld   (ix+$05),$48
268a: dd 36 09 48  ld   (ix+$09),$48
268e: dd 36 0d 48  ld   (ix+$0d),$48
2692: dd 36 03 70  ld   (ix+$03),$70
2696: dd 36 07 80  ld   (ix+$07),$80
269a: dd 36 0b 70  ld   (ix+$0b),$70
269e: dd 36 0f 80  ld   (ix+$0f),$80
26a2: dd 36 02 90  ld   (ix+$02),$90
26a6: dd 36 06 90  ld   (ix+$06),$90
26aa: dd 36 0a a0  ld   (ix+$0a),$A0
26ae: dd 36 0e a0  ld   (ix+$0e),$A0
26b2: c9           ret
26b3: cd 3c 19     call $193C
26b6: dd 21 ec ff  ld   ix,$FFEC
26ba: dd 36 00 03  ld   (ix+$00),$03
26be: dd 36 04 02  ld   (ix+$04),$02
26c2: dd 36 08 0b  ld   (ix+$08),$0B
26c6: dd 36 0c 0a  ld   (ix+$0c),$0A
26ca: dd 36 01 08  ld   (ix+$01),$08
26ce: dd 36 05 08  ld   (ix+$05),$08
26d2: dd 36 09 08  ld   (ix+$09),$08
26d6: dd 36 0d 08  ld   (ix+$0d),$08
26da: dd 36 03 70  ld   (ix+$03),$70
26de: dd 36 07 80  ld   (ix+$07),$80
26e2: dd 36 0b 70  ld   (ix+$0b),$70
26e6: dd 36 0f 80  ld   (ix+$0f),$80
26ea: dd 36 02 90  ld   (ix+$02),$90
26ee: dd 36 06 90  ld   (ix+$06),$90
26f2: dd 36 0a a0  ld   (ix+$0a),$A0
26f6: dd 36 0e a0  ld   (ix+$0e),$A0
26fa: c9           ret
26fb: 06 00        ld   b,$00
26fd: 3a 15 e9     ld   a,($E915)
2700: a7           and  a
2701: 28 02        jr   z,$2705
2703: 06 01        ld   b,$01
2705: 3a 28 e0     ld   a,($E028)
2708: 07           rlca
2709: b0           or   b
270a: e6 03        and  $03
270c: 21 12 27     ld   hl,$2712
270f: c3 08 04     jp   $0408
2712: 1a           ld   a,(de)
2713: 27           daa
2714: 27           daa
2715: 27           daa
2716: 30 27        jr   nc,$273F
2718: 39           add  hl,sp
2719: 27           daa
271a: 16 01        ld   d,$01
271c: 1e 24        ld   e,$24
271e: cd d0 03     call $03D0
2721: 3e 03        ld   a,$03
2723: cd 09 01     call $0109
2726: c9           ret
2727: 3e 03        ld   a,$03
2729: 01 42 27     ld   bc,$2742
272c: cd f6 00     call $00F6
272f: c9           ret
2730: 3e 03        ld   a,$03
2732: 01 5d 27     ld   bc,$275D
2735: cd f6 00     call $00F6
2738: c9           ret
2739: 3e 03        ld   a,$03
273b: 01 78 27     ld   bc,$2778
273e: cd f6 00     call $00F6
2741: c9           ret
2742: 31 00 e4     ld   sp,$E400
2745: fb           ei
2746: 16 00        ld   d,$00
2748: 1e 14        ld   e,$14
274a: cd d0 03     call $03D0
274d: cd 1c 03     call $031C
2750: 16 01        ld   d,$01
2752: 1e 14        ld   e,$14
2754: cd d0 03     call $03D0
2757: cd 14 03     call $0314
275a: c3 42 27     jp   $2742
275d: 31 00 e4     ld   sp,$E400
2760: fb           ei
2761: 16 00        ld   d,$00
2763: 1e 24        ld   e,$24
2765: cd d0 03     call $03D0
2768: cd 1c 03     call $031C
276b: 16 01        ld   d,$01
276d: 1e 24        ld   e,$24
276f: cd d0 03     call $03D0
2772: cd 14 03     call $0314
2775: c3 5d 27     jp   $275D
2778: 31 00 e4     ld   sp,$E400
277b: fb           ei
277c: 16 00        ld   d,$00
277e: 1e 14        ld   e,$14
2780: cd d0 03     call $03D0
2783: cd 1c 03     call $031C
2786: 16 00        ld   d,$00
2788: 1e 24        ld   e,$24
278a: cd d0 03     call $03D0
278d: cd 1c 03     call $031C
2790: c3 78 27     jp   $2778
2793: 31 c0 e3     ld   sp,$E3C0
2796: fb           ei
2797: dd 21 30 e0  ld   ix,$E030
279b: 3e 04        ld   a,$04
279d: cd 4b 03     call $034B
27a0: 3a a1 f3     ld   a,($F3A1)
27a3: 87           add  a,a
27a4: 5f           ld   e,a
27a5: 16 00        ld   d,$00
27a7: 21 02 2a     ld   hl,$2A02
27aa: 19           add  hl,de
27ab: 5e           ld   e,(hl)
27ac: 23           inc  hl
27ad: 56           ld   d,(hl)
27ae: dd 72 11     ld   (ix+$11),d
27b1: dd 73 12     ld   (ix+$12),e
27b4: 3a a1 f3     ld   a,($F3A1)
27b7: 87           add  a,a
27b8: 5f           ld   e,a
27b9: 16 00        ld   d,$00
27bb: 21 c4 27     ld   hl,$27C4
27be: 19           add  hl,de
27bf: 5e           ld   e,(hl)
27c0: 23           inc  hl
27c1: 56           ld   d,(hl)
27c2: eb           ex   de,hl
27c3: e9           jp   (hl)
27c4: 12           ld   (de),a
27c5: 2a 12 2a     ld   hl,($2A12)
27c8: 12           ld   (de),a
27c9: 2a b6 28     ld   hl,($28B6)
27cc: 12           ld   (de),a
27cd: 2a 12 2a     ld   hl,($2A12)
27d0: 12           ld   (de),a
27d1: 2a d4 27     ld   hl,($27D4)
27d4: 3e 00        ld   a,$00
27d6: cd 6f 03     call $036F
27d9: dd 21 30 e0  ld   ix,$E030
27dd: dd 36 10 00  ld   (ix+$10),$00
27e1: cd da 29     call $29DA
27e4: cd 00 03     call $0300
27e7: 3e 01        ld   a,$01
27e9: cd 6f 03     call $036F
27ec: dd 21 30 e0  ld   ix,$E030
27f0: dd 34 10     inc  (ix+$10)
27f3: cd da 29     call $29DA
27f6: cd 00 03     call $0300
27f9: 3e 02        ld   a,$02
27fb: cd 6f 03     call $036F
27fe: dd 21 30 e0  ld   ix,$E030
2802: dd 34 10     inc  (ix+$10)
2805: cd da 29     call $29DA
2808: cd 00 03     call $0300
280b: 3e 03        ld   a,$03
280d: cd 6f 03     call $036F
2810: dd 21 30 e0  ld   ix,$E030
2814: dd 34 10     inc  (ix+$10)
2817: cd da 29     call $29DA
281a: 3e 09        ld   a,$09
281c: cd 47 03     call $0347
281f: 3e 00        ld   a,$00
2821: cd 6f 03     call $036F
2824: dd 21 30 e0  ld   ix,$E030
2828: dd 34 10     inc  (ix+$10)
282b: cd da 29     call $29DA
282e: cd 00 03     call $0300
2831: 3e 01        ld   a,$01
2833: cd 6f 03     call $036F
2836: dd 21 30 e0  ld   ix,$E030
283a: dd 34 10     inc  (ix+$10)
283d: cd da 29     call $29DA
2840: cd 00 03     call $0300
2843: 3e 02        ld   a,$02
2845: cd 6f 03     call $036F
2848: dd 21 30 e0  ld   ix,$E030
284c: dd 34 10     inc  (ix+$10)
284f: cd da 29     call $29DA
2852: cd 00 03     call $0300
2855: 3e 03        ld   a,$03
2857: cd 6f 03     call $036F
285a: dd 21 30 e0  ld   ix,$E030
285e: dd 34 10     inc  (ix+$10)
2861: cd da 29     call $29DA
2864: 3e 09        ld   a,$09
2866: cd 47 03     call $0347
2869: 3e 00        ld   a,$00
286b: cd 6f 03     call $036F
286e: dd 21 30 e0  ld   ix,$E030
2872: dd 34 10     inc  (ix+$10)
2875: cd da 29     call $29DA
2878: cd 00 03     call $0300
287b: 3e 01        ld   a,$01
287d: cd 6f 03     call $036F
2880: dd 21 30 e0  ld   ix,$E030
2884: dd 34 10     inc  (ix+$10)
2887: cd da 29     call $29DA
288a: cd 00 03     call $0300
288d: 3e 02        ld   a,$02
288f: cd 6f 03     call $036F
2892: dd 21 30 e0  ld   ix,$E030
2896: dd 34 10     inc  (ix+$10)
2899: cd da 29     call $29DA
289c: cd 00 03     call $0300
289f: 3e 03        ld   a,$03
28a1: cd 6f 03     call $036F
28a4: dd 21 30 e0  ld   ix,$E030
28a8: dd 34 10     inc  (ix+$10)
28ab: cd da 29     call $29DA
28ae: 3e 09        ld   a,$09
28b0: cd 47 03     call $0347
28b3: c3 d4 27     jp   $27D4
28b6: 3e 00        ld   a,$00
28b8: cd 6f 03     call $036F
28bb: dd 21 30 e0  ld   ix,$E030
28bf: dd 36 10 00  ld   (ix+$10),$00
28c3: cd da 29     call $29DA
28c6: cd 00 03     call $0300
28c9: 3e 01        ld   a,$01
28cb: cd 6f 03     call $036F
28ce: dd 21 30 e0  ld   ix,$E030
28d2: dd 34 10     inc  (ix+$10)
28d5: cd da 29     call $29DA
28d8: cd 00 03     call $0300
28db: 3e 02        ld   a,$02
28dd: cd 6f 03     call $036F
28e0: dd 21 30 e0  ld   ix,$E030
28e4: dd 34 10     inc  (ix+$10)
28e7: cd da 29     call $29DA
28ea: cd 00 03     call $0300
28ed: 3e 03        ld   a,$03
28ef: cd 6f 03     call $036F
28f2: dd 21 30 e0  ld   ix,$E030
28f6: dd 34 10     inc  (ix+$10)
28f9: cd da 29     call $29DA
28fc: cd 1c 03     call $031C
28ff: 3e 00        ld   a,$00
2901: cd 6f 03     call $036F
2904: dd 21 30 e0  ld   ix,$E030
2908: dd 34 10     inc  (ix+$10)
290b: cd da 29     call $29DA
290e: cd 00 03     call $0300
2911: 3e 01        ld   a,$01
2913: cd 6f 03     call $036F
2916: dd 21 30 e0  ld   ix,$E030
291a: dd 34 10     inc  (ix+$10)
291d: cd da 29     call $29DA
2920: cd 00 03     call $0300
2923: 3e 02        ld   a,$02
2925: cd 6f 03     call $036F
2928: dd 21 30 e0  ld   ix,$E030
292c: dd 34 10     inc  (ix+$10)
292f: cd da 29     call $29DA
2932: cd 00 03     call $0300
2935: 3e 03        ld   a,$03
2937: cd 6f 03     call $036F
293a: dd 21 30 e0  ld   ix,$E030
293e: dd 34 10     inc  (ix+$10)
2941: cd da 29     call $29DA
2944: cd 1c 03     call $031C
2947: 3e 00        ld   a,$00
2949: cd 6f 03     call $036F
294c: dd 21 30 e0  ld   ix,$E030
2950: dd 34 10     inc  (ix+$10)
2953: cd da 29     call $29DA
2956: cd 00 03     call $0300
2959: 3e 01        ld   a,$01
295b: cd 6f 03     call $036F
295e: dd 21 30 e0  ld   ix,$E030
2962: dd 34 10     inc  (ix+$10)
2965: cd da 29     call $29DA
2968: cd 00 03     call $0300
296b: 3e 02        ld   a,$02
296d: cd 6f 03     call $036F
2970: dd 21 30 e0  ld   ix,$E030
2974: dd 34 10     inc  (ix+$10)
2977: cd da 29     call $29DA
297a: cd 00 03     call $0300
297d: 3e 03        ld   a,$03
297f: cd 6f 03     call $036F
2982: dd 21 30 e0  ld   ix,$E030
2986: dd 34 10     inc  (ix+$10)
2989: cd da 29     call $29DA
298c: cd 1c 03     call $031C
298f: 3e 00        ld   a,$00
2991: cd 6f 03     call $036F
2994: dd 21 30 e0  ld   ix,$E030
2998: dd 34 10     inc  (ix+$10)
299b: cd da 29     call $29DA
299e: cd 00 03     call $0300
29a1: 3e 01        ld   a,$01
29a3: cd 6f 03     call $036F
29a6: dd 21 30 e0  ld   ix,$E030
29aa: dd 34 10     inc  (ix+$10)
29ad: cd da 29     call $29DA
29b0: cd 00 03     call $0300
29b3: 3e 02        ld   a,$02
29b5: cd 6f 03     call $036F
29b8: dd 21 30 e0  ld   ix,$E030
29bc: dd 34 10     inc  (ix+$10)
29bf: cd da 29     call $29DA
29c2: cd 00 03     call $0300
29c5: 3e 03        ld   a,$03
29c7: cd 6f 03     call $036F
29ca: dd 21 30 e0  ld   ix,$E030
29ce: dd 34 10     inc  (ix+$10)
29d1: cd da 29     call $29DA
29d4: cd 1c 03     call $031C
29d7: c3 b6 28     jp   $28B6
29da: 3e 04        ld   a,$04
29dc: cd 4b 03     call $034B
29df: dd 66 11     ld   h,(ix+$11)
29e2: dd 6e 12     ld   l,(ix+$12)
29e5: dd 7e 10     ld   a,(ix+$10)
29e8: 87           add  a,a
29e9: 5f           ld   e,a
29ea: 16 00        ld   d,$00
29ec: 19           add  hl,de
29ed: 5e           ld   e,(hl)
29ee: 23           inc  hl
29ef: 56           ld   d,(hl)
29f0: eb           ex   de,hl
29f1: 5e           ld   e,(hl)
29f2: 23           inc  hl
29f3: 56           ld   d,(hl)
29f4: 7a           ld   a,d
29f5: b3           or   e
29f6: c8           ret  z
29f7: 23           inc  hl
29f8: 7e           ld   a,(hl)
29f9: 12           ld   (de),a
29fa: 23           inc  hl
29fb: 13           inc  de
29fc: 7e           ld   a,(hl)
29fd: 12           ld   (de),a
29fe: 23           inc  hl
29ff: c3 f1 29     jp   $29F1
2a02: 12           ld   (de),a
2a03: 2a 12 2a     ld   hl,($2A12)
2a06: 12           ld   (de),a
2a07: 2a 00 80     ld   hl,($8000)
2a0a: 12           ld   (de),a
2a0b: 2a 12 2a     ld   hl,($2A12)
2a0e: 12           ld   (de),a
2a0f: 2a d0 81     ld   hl,($81D0)
2a12: 31 40 e4     ld   sp,$E440
2a15: fb           ei
2a16: dd 21 30 e0  ld   ix,$E030
2a1a: 3e 04        ld   a,$04
2a1c: cd 4b 03     call $034B
2a1f: 3a a1 f3     ld   a,($F3A1)
2a22: 87           add  a,a
2a23: 5f           ld   e,a
2a24: 16 00        ld   d,$00
2a26: 21 00 2b     ld   hl,$2B00
2a29: 3a b7 f3     ld   a,($F3B7)
2a2c: a7           and  a
2a2d: 28 03        jr   z,$2A32
2a2f: 21 10 2b     ld   hl,$2B10
2a32: 19           add  hl,de
2a33: 5e           ld   e,(hl)
2a34: 23           inc  hl
2a35: 56           ld   d,(hl)
2a36: dd 72 14     ld   (ix+$14),d
2a39: dd 73 15     ld   (ix+$15),e
2a3c: 3a b7 f3     ld   a,($F3B7)
2a3f: a7           and  a
2a40: 3e 00        ld   a,$00
2a42: cd 6f 03     call $036F
2a45: dd 21 30 e0  ld   ix,$E030
2a49: dd 36 13 00  ld   (ix+$13),$00
2a4d: cd d8 2a     call $2AD8
2a50: cd 00 03     call $0300
2a53: 3e 01        ld   a,$01
2a55: cd 6f 03     call $036F
2a58: dd 21 30 e0  ld   ix,$E030
2a5c: dd 34 13     inc  (ix+$13)
2a5f: cd d8 2a     call $2AD8
2a62: cd 00 03     call $0300
2a65: 3e 02        ld   a,$02
2a67: cd 6f 03     call $036F
2a6a: dd 21 30 e0  ld   ix,$E030
2a6e: dd 34 13     inc  (ix+$13)
2a71: cd d8 2a     call $2AD8
2a74: cd 00 03     call $0300
2a77: 3e 03        ld   a,$03
2a79: cd 6f 03     call $036F
2a7c: dd 21 30 e0  ld   ix,$E030
2a80: dd 34 13     inc  (ix+$13)
2a83: cd d8 2a     call $2AD8
2a86: 3e 0a        ld   a,$0A
2a88: cd 47 03     call $0347
2a8b: 3e 00        ld   a,$00
2a8d: cd 6f 03     call $036F
2a90: dd 21 30 e0  ld   ix,$E030
2a94: dd 34 13     inc  (ix+$13)
2a97: cd d8 2a     call $2AD8
2a9a: cd 00 03     call $0300
2a9d: 3e 01        ld   a,$01
2a9f: cd 6f 03     call $036F
2aa2: dd 21 30 e0  ld   ix,$E030
2aa6: dd 34 13     inc  (ix+$13)
2aa9: cd d8 2a     call $2AD8
2aac: cd 00 03     call $0300
2aaf: 3e 02        ld   a,$02
2ab1: cd 6f 03     call $036F
2ab4: dd 21 30 e0  ld   ix,$E030
2ab8: dd 34 13     inc  (ix+$13)
2abb: cd d8 2a     call $2AD8
2abe: cd 00 03     call $0300
2ac1: 3e 03        ld   a,$03
2ac3: cd 6f 03     call $036F
2ac6: dd 21 30 e0  ld   ix,$E030
2aca: dd 34 13     inc  (ix+$13)
2acd: cd d8 2a     call $2AD8
2ad0: 3e 0a        ld   a,$0A
2ad2: cd 47 03     call $0347
2ad5: c3 40 2a     jp   $2A40
2ad8: 3e 04        ld   a,$04
2ada: cd 4b 03     call $034B
2add: dd 66 14     ld   h,(ix+$14)
2ae0: dd 6e 15     ld   l,(ix+$15)
2ae3: dd 7e 13     ld   a,(ix+$13)
2ae6: 87           add  a,a
2ae7: 5f           ld   e,a
2ae8: 16 00        ld   d,$00
2aea: 19           add  hl,de
2aeb: 5e           ld   e,(hl)
2aec: 23           inc  hl
2aed: 56           ld   d,(hl)
2aee: eb           ex   de,hl
2aef: 5e           ld   e,(hl)
2af0: 23           inc  hl
2af1: 56           ld   d,(hl)
2af2: 7a           ld   a,d
2af3: b3           or   e
2af4: c8           ret  z
2af5: 23           inc  hl
2af6: 7e           ld   a,(hl)
2af7: 12           ld   (de),a
2af8: 23           inc  hl
2af9: 13           inc  de
2afa: 7e           ld   a,(hl)
2afb: 12           ld   (de),a
2afc: 23           inc  hl
2afd: c3 ef 2a     jp   $2AEF
2b00: 60           ld   h,b
2b01: 85           add  a,l
2b02: 80           add  a,b
2b03: 85           add  a,l
2b04: a0           and  b
2b05: 85           add  a,l
2b06: c0           ret  nz
2b07: 85           add  a,l
2b08: e0           ret  po
2b09: 85           add  a,l
2b0a: 00           nop
2b0b: 86           add  a,(hl)
2b0c: 20 86        jr   nz,$2A94
2b0e: 40           ld   b,b
2b0f: 86           add  a,(hl)
2b10: 70           ld   (hl),b
2b11: 85           add  a,l
2b12: 90           sub  b
2b13: 85           add  a,l
2b14: b0           or   b
2b15: 85           add  a,l
2b16: d0           ret  nc
2b17: 85           add  a,l
2b18: f0           ret  p
2b19: 85           add  a,l
2b1a: 10 86        djnz $2AA2
2b1c: 30 86        jr   nc,$2AA4
2b1e: 50           ld   d,b
2b1f: 86           add  a,(hl)
2b20: 31 80 e3     ld   sp,$E380
2b23: fb           ei
2b24: 21 b1 f3     ld   hl,$F3B1
2b27: 7e           ld   a,(hl)
2b28: d6 01        sub  $01
2b2a: 27           daa
2b2b: fe 99        cp   $99
2b2d: 20 0c        jr   nz,$2B3B
2b2f: 36 59        ld   (hl),$59
2b31: 23           inc  hl
2b32: 7e           ld   a,(hl)
2b33: 3d           dec  a
2b34: fa 83 2b     jp   m,$2B83
2b37: 77           ld   (hl),a
2b38: c3 3c 2b     jp   $2B3C
2b3b: 77           ld   (hl),a
2b3c: 2a b1 f3     ld   hl,($F3B1)
2b3f: 11 20 00     ld   de,$0020
2b42: a7           and  a
2b43: ed 52        sbc  hl,de
2b45: 30 05        jr   nc,$2B4C
2b47: 3e 11        ld   a,$11
2b49: cd e2 03     call $03E2
2b4c: cd 55 2b     call $2B55
2b4f: cd 20 03     call $0320
2b52: c3 24 2b     jp   $2B24
2b55: 21 a1 d0     ld   hl,$D0A1
2b58: 3a b2 f3     ld   a,($F3B2)
2b5b: 77           ld   (hl),a
2b5c: cb d4        set  2,h
2b5e: 36 00        ld   (hl),$00
2b60: cb 94        res  2,h
2b62: 23           inc  hl
2b63: 36 3a        ld   (hl),$3A
2b65: cb d4        set  2,h
2b67: 36 00        ld   (hl),$00
2b69: cb 94        res  2,h
2b6b: 23           inc  hl
2b6c: 3a b1 f3     ld   a,($F3B1)
2b6f: 47           ld   b,a
2b70: 0f           rrca
2b71: 0f           rrca
2b72: 0f           rrca
2b73: 0f           rrca
2b74: cd 78 2b     call $2B78
2b77: 78           ld   a,b
2b78: e6 0f        and  $0F
2b7a: 77           ld   (hl),a
2b7b: cb d4        set  2,h
2b7d: 36 00        ld   (hl),$00
2b7f: cb 94        res  2,h
2b81: 23           inc  hl
2b82: c9           ret
2b83: 3a 00 f4     ld   a,($F400)
2b86: fe 80        cp   $80
2b88: 20 17        jr   nz,$2BA1
2b8a: 16 00        ld   d,$00
2b8c: 1e 15        ld   e,$15
2b8e: cd d0 03     call $03D0
2b91: 3a 01 e9     ld   a,($E901)
2b94: 3c           inc  a
2b95: e6 04        and  $04
2b97: 20 05        jr   nz,$2B9E
2b99: 32 1f f4     ld   ($F41F),a
2b9c: 18 03        jr   $2BA1
2b9e: 32 1f f4     ld   ($F41F),a
2ba1: 3a ad f3     ld   a,($F3AD)
2ba4: a7           and  a
2ba5: c4 09 7a     call nz,$7A09
2ba8: 3e 40        ld   a,$40
2baa: 32 00 f4     ld   ($F400),a
2bad: af           xor  a
2bae: 32 1e f4     ld   ($F41E),a
2bb1: cd 35 01     call $0135
2bb4: 31 40 e5     ld   sp,$E540
2bb7: fb           ei
2bb8: 21 07 2e     ld   hl,$2E07
2bbb: 3a 0d e9     ld   a,($E90D)
2bbe: fe 02        cp   $02
2bc0: 28 03        jr   z,$2BC5
2bc2: 21 59 2e     ld   hl,$2E59
2bc5: 22 2c e0     ld   ($E02C),hl
2bc8: 2a 2c e0     ld   hl,($E02C)
2bcb: 5e           ld   e,(hl)
2bcc: 23           inc  hl
2bcd: 56           ld   d,(hl)
2bce: 13           inc  de
2bcf: 7a           ld   a,d
2bd0: b3           or   e
2bd1: ca 2f 2c     jp   z,$2C2F
2bd4: cd 8f 04     call $048F
2bd7: c3 29 2c     jp   $2C29
2bda: 21 32 2c     ld   hl,$2C32
2bdd: 01 30 00     ld   bc,$0030
2be0: ed b0        ldir
2be2: fd e5        push iy
2be4: e1           pop  hl
2be5: dd 74 1a     ld   (ix+$1a),h
2be8: dd 75 1b     ld   (ix+$1b),l
2beb: fd 2a 2a e0  ld   iy,($E02A)
2bef: 2a 2c e0     ld   hl,($E02C)
2bf2: 5e           ld   e,(hl)
2bf3: 23           inc  hl
2bf4: 56           ld   d,(hl)
2bf5: 23           inc  hl
2bf6: 4e           ld   c,(hl)
2bf7: 23           inc  hl
2bf8: 46           ld   b,(hl)
2bf9: 23           inc  hl
2bfa: 7e           ld   a,(hl)
2bfb: fd 66 01     ld   h,(iy+$01)
2bfe: fd 6e 02     ld   l,(iy+$02)
2c01: 19           add  hl,de
2c02: dd 74 01     ld   (ix+$01),h
2c05: dd 75 02     ld   (ix+$02),l
2c08: fd 66 03     ld   h,(iy+$03)
2c0b: fd 6e 04     ld   l,(iy+$04)
2c0e: 09           add  hl,bc
2c0f: dd 74 03     ld   (ix+$03),h
2c12: dd 75 04     ld   (ix+$04),l
2c15: a7           and  a
2c16: ca 1c 2c     jp   z,$2C1C
2c19: cd 47 03     call $0347
2c1c: 2a 2c e0     ld   hl,($E02C)
2c1f: 11 05 00     ld   de,$0005
2c22: 19           add  hl,de
2c23: 22 2c e0     ld   ($E02C),hl
2c26: c3 c8 2b     jp   $2BC8
2c29: cd 00 03     call $0300
2c2c: c3 c8 2b     jp   $2BC8
2c2f: cd 35 01     call $0135
2c32: 80           add  a,b
2c33: 00           nop
2c34: 00           nop
2c35: 00           nop
2c36: 00           nop
2c37: 00           nop
2c38: 00           nop
2c39: 00           nop
2c3a: 00           nop
2c3b: 00           nop
2c3c: 01 00 0b     ld   bc,$0B00
2c3f: 00           nop
2c40: 00           nop
2c41: 00           nop
2c42: 00           nop
2c43: 00           nop
2c44: 00           nop
2c45: 00           nop
2c46: 00           nop
2c47: 00           nop
2c48: 00           nop
2c49: 00           nop
2c4a: a0           and  b
2c4b: ea 00 00     jp   pe,$0000
2c4e: 01 2e 5d     ld   bc,$5D2E
2c51: 2c           inc  l
2c52: 00           nop
2c53: 00           nop
2c54: 00           nop
2c55: 00           nop
2c56: 00           nop
2c57: 00           nop
2c58: 00           nop
2c59: 00           nop
2c5a: 00           nop
2c5b: 00           nop
2c5c: 00           nop
2c5d: 00           nop
2c5e: 00           nop
2c5f: 00           nop
2c60: 00           nop
2c61: 00           nop
2c62: 01 60 66     ld   bc,$6660
2c65: 00           nop
2c66: 00           nop
2c67: 01 ed 00     ld   bc,$00ED
2c6a: 00           nop
2c6b: 00           nop
2c6c: 01 60 66     ld   bc,$6660
2c6f: 00           nop
2c70: 00           nop
2c71: 01 ed 00     ld   bc,$00ED
2c74: 00           nop
2c75: 00           nop
2c76: 01 60 66     ld   bc,$6660
2c79: 00           nop
2c7a: 00           nop
2c7b: 01 ed 00     ld   bc,$00ED
2c7e: 00           nop
2c7f: 00           nop
2c80: 01 60 66     ld   bc,$6660
2c83: 00           nop
2c84: 00           nop
2c85: 01 ed 00     ld   bc,$00ED
2c88: 00           nop
2c89: 00           nop
2c8a: 01 60 66     ld   bc,$6660
2c8d: 00           nop
2c8e: 00           nop
2c8f: 01 ed 00     ld   bc,$00ED
2c92: 00           nop
2c93: 00           nop
2c94: 01 60 66     ld   bc,$6660
2c97: 00           nop
2c98: 00           nop
2c99: 01 ed 00     ld   bc,$00ED
2c9c: 00           nop
2c9d: 00           nop
2c9e: 01 62 66     ld   bc,$6662
2ca1: 00           nop
2ca2: 00           nop
2ca3: 01 ed 00     ld   bc,$00ED
2ca6: 00           nop
2ca7: 00           nop
2ca8: 01 62 66     ld   bc,$6662
2cab: 00           nop
2cac: 00           nop
2cad: 01 ed 00     ld   bc,$00ED
2cb0: 00           nop
2cb1: 00           nop
2cb2: 01 62 66     ld   bc,$6662
2cb5: 00           nop
2cb6: 00           nop
2cb7: 01 ed 00     ld   bc,$00ED
2cba: 00           nop
2cbb: 00           nop
2cbc: 01 62 66     ld   bc,$6662
2cbf: 00           nop
2cc0: 00           nop
2cc1: 01 ed 00     ld   bc,$00ED
2cc4: 00           nop
2cc5: 00           nop
2cc6: 01 62 66     ld   bc,$6662
2cc9: 00           nop
2cca: 00           nop
2ccb: 01 ed 00     ld   bc,$00ED
2cce: 00           nop
2ccf: 00           nop
2cd0: 01 62 66     ld   bc,$6662
2cd3: 00           nop
2cd4: 00           nop
2cd5: 01 ed 00     ld   bc,$00ED
2cd8: 00           nop
2cd9: 00           nop
2cda: 01 64 66     ld   bc,$6664
2cdd: 00           nop
2cde: 00           nop
2cdf: 01 ed 00     ld   bc,$00ED
2ce2: 00           nop
2ce3: 00           nop
2ce4: 01 64 66     ld   bc,$6664
2ce7: 00           nop
2ce8: 00           nop
2ce9: 01 ed 00     ld   bc,$00ED
2cec: 00           nop
2ced: 00           nop
2cee: 01 64 66     ld   bc,$6664
2cf1: 00           nop
2cf2: 00           nop
2cf3: 01 ed 00     ld   bc,$00ED
2cf6: 00           nop
2cf7: 00           nop
2cf8: 01 64 66     ld   bc,$6664
2cfb: 00           nop
2cfc: 00           nop
2cfd: 01 ed 00     ld   bc,$00ED
2d00: 00           nop
2d01: 00           nop
2d02: 01 64 66     ld   bc,$6664
2d05: 00           nop
2d06: 00           nop
2d07: 01 ed 00     ld   bc,$00ED
2d0a: 00           nop
2d0b: 00           nop
2d0c: 01 64 66     ld   bc,$6664
2d0f: 00           nop
2d10: 00           nop
2d11: 01 ed 00     ld   bc,$00ED
2d14: 00           nop
2d15: 00           nop
2d16: 01 66 66     ld   bc,$6666
2d19: 00           nop
2d1a: 00           nop
2d1b: 01 ed 00     ld   bc,$00ED
2d1e: 00           nop
2d1f: 00           nop
2d20: 01 66 66     ld   bc,$6666
2d23: 00           nop
2d24: 00           nop
2d25: 01 ed 00     ld   bc,$00ED
2d28: 00           nop
2d29: 00           nop
2d2a: 01 66 66     ld   bc,$6666
2d2d: 00           nop
2d2e: 00           nop
2d2f: 01 ed 00     ld   bc,$00ED
2d32: 00           nop
2d33: 00           nop
2d34: 01 66 66     ld   bc,$6666
2d37: 00           nop
2d38: 00           nop
2d39: 01 ed 00     ld   bc,$00ED
2d3c: 00           nop
2d3d: 00           nop
2d3e: 01 66 66     ld   bc,$6666
2d41: 00           nop
2d42: 00           nop
2d43: 01 ed 00     ld   bc,$00ED
2d46: 00           nop
2d47: 00           nop
2d48: 01 66 66     ld   bc,$6666
2d4b: 00           nop
2d4c: 00           nop
2d4d: 01 ed 00     ld   bc,$00ED
2d50: 00           nop
2d51: 00           nop
2d52: 01 70 66     ld   bc,$6670
2d55: 00           nop
2d56: 00           nop
2d57: 01 ed 00     ld   bc,$00ED
2d5a: 00           nop
2d5b: 00           nop
2d5c: 01 70 66     ld   bc,$6670
2d5f: 00           nop
2d60: 00           nop
2d61: 01 ed 00     ld   bc,$00ED
2d64: 00           nop
2d65: 00           nop
2d66: 01 70 66     ld   bc,$6670
2d69: 00           nop
2d6a: 00           nop
2d6b: 01 ed 00     ld   bc,$00ED
2d6e: 00           nop
2d6f: 00           nop
2d70: 01 70 66     ld   bc,$6670
2d73: 00           nop
2d74: 00           nop
2d75: 01 ed 00     ld   bc,$00ED
2d78: 00           nop
2d79: 00           nop
2d7a: 01 70 66     ld   bc,$6670
2d7d: 00           nop
2d7e: 00           nop
2d7f: 01 ed 00     ld   bc,$00ED
2d82: 00           nop
2d83: 00           nop
2d84: 01 70 66     ld   bc,$6670
2d87: 00           nop
2d88: 00           nop
2d89: 01 ed 00     ld   bc,$00ED
2d8c: 00           nop
2d8d: 00           nop
2d8e: 01 72 66     ld   bc,$6672
2d91: 00           nop
2d92: 00           nop
2d93: 01 ed 00     ld   bc,$00ED
2d96: 00           nop
2d97: 00           nop
2d98: 01 72 66     ld   bc,$6672
2d9b: 00           nop
2d9c: 00           nop
2d9d: 01 ed 00     ld   bc,$00ED
2da0: 00           nop
2da1: 00           nop
2da2: 01 72 66     ld   bc,$6672
2da5: 00           nop
2da6: 00           nop
2da7: 01 ed 00     ld   bc,$00ED
2daa: 00           nop
2dab: 00           nop
2dac: 01 72 66     ld   bc,$6672
2daf: 00           nop
2db0: 00           nop
2db1: 01 ed 00     ld   bc,$00ED
2db4: 00           nop
2db5: 00           nop
2db6: 01 72 66     ld   bc,$6672
2db9: 00           nop
2dba: 00           nop
2dbb: 01 ed 00     ld   bc,$00ED
2dbe: 00           nop
2dbf: 00           nop
2dc0: 01 72 66     ld   bc,$6672
2dc3: 00           nop
2dc4: 00           nop
2dc5: 01 ed 00     ld   bc,$00ED
2dc8: 00           nop
2dc9: 00           nop
2dca: 01 74 66     ld   bc,$6674
2dcd: 00           nop
2dce: 00           nop
2dcf: 01 ed 00     ld   bc,$00ED
2dd2: 00           nop
2dd3: 00           nop
2dd4: 01 74 66     ld   bc,$6674
2dd7: 00           nop
2dd8: 00           nop
2dd9: 01 ed 00     ld   bc,$00ED
2ddc: 00           nop
2ddd: 00           nop
2dde: 01 74 66     ld   bc,$6674
2de1: 00           nop
2de2: 00           nop
2de3: 01 ed 00     ld   bc,$00ED
2de6: 00           nop
2de7: 00           nop
2de8: 01 74 66     ld   bc,$6674
2deb: 00           nop
2dec: 00           nop
2ded: 01 ed 00     ld   bc,$00ED
2df0: 00           nop
2df1: 00           nop
2df2: 01 74 66     ld   bc,$6674
2df5: 00           nop
2df6: 00           nop
2df7: 01 ed 00     ld   bc,$00ED
2dfa: 00           nop
2dfb: 00           nop
2dfc: 01 74 66     ld   bc,$6674
2dff: 00           nop
2e00: 00           nop
2e01: 01 ed 00     ld   bc,$00ED
2e04: 00           nop
2e05: 00           nop
2e06: fe 00        cp   $00
2e08: 00           nop
2e09: 00           nop
2e0a: 00           nop
2e0b: 00           nop
2e0c: 30 00        jr   nc,$2E0E
2e0e: 10 00        djnz $2E10
2e10: 00           nop
2e11: 10 00        djnz $2E13
2e13: 10 00        djnz $2E15
2e15: 03           inc  bc
2e16: 40           ld   b,b
2e17: 00           nop
2e18: 20 00        jr   nz,$2E1A
2e1a: 05           dec  b
2e1b: 10 00        djnz $2E1D
2e1d: 20 00        jr   nz,$2E1F
2e1f: 0a           ld   a,(bc)
2e20: 30 00        jr   nc,$2E22
2e22: 00           nop
2e23: 00           nop
2e24: 12           ld   (de),a
2e25: 20 00        jr   nz,$2E27
2e27: 20 00        jr   nz,$2E29
2e29: 1e 08        ld   e,$08
2e2b: 00           nop
2e2c: 00           nop
2e2d: 00           nop
2e2e: 20 20        jr   nz,$2E50
2e30: 00           nop
2e31: 18 00        jr   $2E33
2e33: 2b           dec  hl
2e34: 30 00        jr   nc,$2E36
2e36: 20 00        jr   nz,$2E38
2e38: 2b           dec  hl
2e39: 10 00        djnz $2E3B
2e3b: 28 00        jr   z,$2E3D
2e3d: 37           scf
2e3e: 20 00        jr   nz,$2E40
2e40: 14           inc  d
2e41: 00           nop
2e42: 4c           ld   c,h
2e43: 00           nop
2e44: 00           nop
2e45: 00           nop
2e46: 00           nop
2e47: 5a           ld   e,d
2e48: 08           ex   af,af'
2e49: 00           nop
2e4a: 28 00        jr   z,$2E4C
2e4c: 5a           ld   e,d
2e4d: 20 00        jr   nz,$2E4F
2e4f: 08           ex   af,af'
2e50: 00           nop
2e51: 5a           ld   e,d
2e52: 30 00        jr   nc,$2E54
2e54: 18 00        jr   $2E56
2e56: 60           ld   h,b
2e57: ff           rst  $38
2e58: ff           rst  $38
2e59: 00           nop
2e5a: 00           nop
2e5b: 00           nop
2e5c: 00           nop
2e5d: 00           nop
2e5e: 60           ld   h,b
2e5f: 00           nop
2e60: 00           nop
2e61: 00           nop
2e62: 00           nop
2e63: 30 00        jr   nc,$2E65
2e65: 10 00        djnz $2E67
2e67: 00           nop
2e68: 10 00        djnz $2E6A
2e6a: 10 00        djnz $2E6C
2e6c: 03           inc  bc
2e6d: 40           ld   b,b
2e6e: 00           nop
2e6f: 20 00        jr   nz,$2E71
2e71: 05           dec  b
2e72: 10 00        djnz $2E74
2e74: 20 00        jr   nz,$2E76
2e76: 0a           ld   a,(bc)
2e77: 38 00        jr   c,$2E79
2e79: 00           nop
2e7a: 00           nop
2e7b: 12           ld   (de),a
2e7c: 50           ld   d,b
2e7d: 00           nop
2e7e: 10 00        djnz $2E80
2e80: 1e 08        ld   e,$08
2e82: 00           nop
2e83: 00           nop
2e84: 00           nop
2e85: 20 58        jr   nz,$2EDF
2e87: 00           nop
2e88: 00           nop
2e89: 00           nop
2e8a: 28 20        jr   z,$2EAC
2e8c: 00           nop
2e8d: 18 00        jr   $2E8F
2e8f: 2b           dec  hl
2e90: 30 00        jr   nc,$2E92
2e92: 20 00        jr   nz,$2E94
2e94: 2b           dec  hl
2e95: 10 00        djnz $2E97
2e97: 28 00        jr   z,$2E99
2e99: 37           scf
2e9a: 60           ld   h,b
2e9b: 00           nop
2e9c: 25           dec  h
2e9d: 00           nop
2e9e: 3c           inc  a
2e9f: 40           ld   b,b
2ea0: 00           nop
2ea1: 14           inc  d
2ea2: 00           nop
2ea3: 4c           ld   c,h
2ea4: 00           nop
2ea5: 00           nop
2ea6: 00           nop
2ea7: 00           nop
2ea8: 5a           ld   e,d
2ea9: 08           ex   af,af'
2eaa: 00           nop
2eab: 28 00        jr   z,$2EAD
2ead: 5a           ld   e,d
2eae: 2c           inc  l
2eaf: 00           nop
2eb0: 0b           dec  bc
2eb1: 00           nop
2eb2: 5a           ld   e,d
2eb3: 50           ld   d,b
2eb4: 00           nop
2eb5: 18 00        jr   $2EB7
2eb7: 60           ld   h,b
2eb8: 60           ld   h,b
2eb9: 00           nop
2eba: 20 00        jr   nz,$2EBC
2ebc: 6b           ld   l,e
2ebd: 30 00        jr   nc,$2EBF
2ebf: 08           ex   af,af'
2ec0: 00           nop
2ec1: 6c           ld   l,h
2ec2: 18 00        jr   $2EC4
2ec4: 28 00        jr   z,$2EC6
2ec6: 6c           ld   l,h
2ec7: 38 00        jr   c,$2EC9
2ec9: 23           inc  hl
2eca: 00           nop
2ecb: 71           ld   (hl),c
2ecc: ff           rst  $38
2ecd: ff           rst  $38
2ece: 31 40 e3     ld   sp,$E340
2ed1: fb           ei
2ed2: 3a 0e e9     ld   a,($E90E)
2ed5: a7           and  a
2ed6: 28 06        jr   z,$2EDE
2ed8: cd 00 03     call $0300
2edb: c3 7f 5a     jp   $5A7F
2ede: dd 21 00 f5  ld   ix,$F500
2ee2: 06 21        ld   b,$21
2ee4: c5           push bc
2ee5: 11 20 00     ld   de,$0020
2ee8: dd 19        add  ix,de
2eea: dd 7e 00     ld   a,(ix+$00)
2eed: a7           and  a
2eee: c4 e7 2f     call nz,$2FE7
2ef1: c1           pop  bc
2ef2: 10 f0        djnz $2EE4
2ef4: 3a 0d e9     ld   a,($E90D)
2ef7: fe 02        cp   $02
2ef9: 28 0c        jr   z,$2F07
2efb: fe 03        cp   $03
2efd: 28 17        jr   z,$2F16
2eff: dd 21 10 f9  ld   ix,$F910
2f03: 06 0f        ld   b,$0F
2f05: 18 1c        jr   $2F23
2f07: dd 21 60 fb  ld   ix,$FB60
2f0b: cd 4c 36     call $364C
2f0e: dd 21 10 f9  ld   ix,$F910
2f12: 06 0b        ld   b,$0B
2f14: 18 0d        jr   $2F23
2f16: dd 21 a0 fa  ld   ix,$FAA0
2f1a: cd 8c 3d     call $3D8C
2f1d: dd 21 10 f9  ld   ix,$F910
2f21: 06 07        ld   b,$07
2f23: c5           push bc
2f24: 11 30 00     ld   de,$0030
2f27: dd 19        add  ix,de
2f29: dd 7e 00     ld   a,(ix+$00)
2f2c: a7           and  a
2f2d: c4 c7 32     call nz,$32C7
2f30: c1           pop  bc
2f31: 10 f0        djnz $2F23
2f33: 3a 04 e0     ld   a,($E004)
2f36: a7           and  a
2f37: c4 00 03     call nz,$0300
2f3a: 3e f0        ld   a,$F0
2f3c: 32 04 e0     ld   ($E004),a
2f3f: c3 2b 19     jp   $192B
2f42: 3a 23 f4     ld   a,($F423)
2f45: a7           and  a
2f46: c2 be 2f     jp   nz,$2FBE
2f49: dd 4e 0f     ld   c,(ix+$0f)
2f4c: 3a ad f3     ld   a,($F3AD)
2f4f: a7           and  a
2f50: 28 2b        jr   z,$2F7D
2f52: 91           sub  c
2f53: 38 1c        jr   c,$2F71
2f55: 32 ad f3     ld   ($F3AD),a
2f58: f5           push af
2f59: 3e 06        ld   a,$06
2f5b: cd 4b 03     call $034B
2f5e: cd 0c 26     call $260C
2f61: f1           pop  af
2f62: cc 09 7a     call z,$7A09
2f65: 21 3c 00     ld   hl,$003C
2f68: 22 24 f4     ld   ($F424),hl
2f6b: 3e 01        ld   a,$01
2f6d: 32 05 e9     ld   ($E905),a
2f70: c9           ret
2f71: ed 44        neg
2f73: 4f           ld   c,a
2f74: af           xor  a
2f75: 32 ad f3     ld   ($F3AD),a
2f78: c5           push bc
2f79: cd 09 7a     call $7A09
2f7c: c1           pop  bc
2f7d: 3a 0e f4     ld   a,($F40E)
2f80: 91           sub  c
2f81: 28 16        jr   z,$2F99
2f83: 38 14        jr   c,$2F99
2f85: 32 0e f4     ld   ($F40E),a
2f88: 21 3c 00     ld   hl,$003C
2f8b: 22 24 f4     ld   ($F424),hl
2f8e: 3e 01        ld   a,$01
2f90: 32 05 e9     ld   ($E905),a
2f93: 3e 01        ld   a,$01
2f95: cd e2 03     call $03E2
2f98: c9           ret
2f99: af           xor  a
2f9a: 32 1e f4     ld   ($F41E),a
2f9d: 32 26 fe     ld   ($FE26),a
2fa0: 32 c6 ff     ld   ($FFC6),a
2fa3: 32 0e f4     ld   ($F40E),a
2fa6: 3e 40        ld   a,$40
2fa8: 32 00 f4     ld   ($F400),a
2fab: 3a 02 f4     ld   a,($F402)
2fae: dd 96 02     sub  (ix+$02)
2fb1: 38 05        jr   c,$2FB8
2fb3: af           xor  a
2fb4: 32 1f f4     ld   ($F41F),a
2fb7: c9           ret
2fb8: 3e 01        ld   a,$01
2fba: 32 1f f4     ld   ($F41F),a
2fbd: c9           ret
2fbe: dd 36 00 40  ld   (ix+$00),$40
2fc2: dd 36 0a 01  ld   (ix+$0a),$01
2fc6: dd 36 15 01  ld   (ix+$15),$01
2fca: dd 7e 0c     ld   a,(ix+$0c)
2fcd: f6 03        or   $03
2fcf: dd 77 0c     ld   (ix+$0c),a
2fd2: dd 66 1c     ld   h,(ix+$1c)
2fd5: dd 6e 1d     ld   l,(ix+$1d)
2fd8: dd 74 1e     ld   (ix+$1e),h
2fdb: dd 75 1f     ld   (ix+$1f),l
2fde: 16 05        ld   d,$05
2fe0: dd 5e 17     ld   e,(ix+$17)
2fe3: cd d0 03     call $03D0
2fe6: c9           ret
2fe7: dd 7e 13     ld   a,(ix+$13)
2fea: cd 4b 03     call $034B
2fed: dd 66 1a     ld   h,(ix+$1a)
2ff0: dd 6e 1b     ld   l,(ix+$1b)
2ff3: e5           push hl
2ff4: fd e1        pop  iy
2ff6: dd 35 0a     dec  (ix+$0a)
2ff9: c2 4a 30     jp   nz,$304A
2ffc: dd 6e 1e     ld   l,(ix+$1e)
2fff: dd 66 1f     ld   h,(ix+$1f)
3002: 11 05 00     ld   de,$0005
3005: 19           add  hl,de
3006: dd 75 1e     ld   (ix+$1e),l
3009: dd 74 1f     ld   (ix+$1f),h
300c: 7e           ld   a,(hl)
300d: a7           and  a
300e: 28 09        jr   z,$3019
3010: 3c           inc  a
3011: 28 0c        jr   z,$301F
3013: 3c           inc  a
3014: 20 14        jr   nz,$302A
3016: c3 9c 32     jp   $329C
3019: 23           inc  hl
301a: 5e           ld   e,(hl)
301b: 23           inc  hl
301c: 56           ld   d,(hl)
301d: eb           ex   de,hl
301e: e9           jp   (hl)
301f: 23           inc  hl
3020: 5e           ld   e,(hl)
3021: 23           inc  hl
3022: 56           ld   d,(hl)
3023: dd 73 1e     ld   (ix+$1e),e
3026: dd 72 1f     ld   (ix+$1f),d
3029: eb           ex   de,hl
302a: 7e           ld   a,(hl)
302b: dd 77 0a     ld   (ix+$0a),a
302e: 23           inc  hl
302f: 7e           ld   a,(hl)
3030: fd 77 00     ld   (iy+$00),a
3033: 23           inc  hl
3034: 7e           ld   a,(hl)
3035: dd 77 05     ld   (ix+$05),a
3038: 23           inc  hl
3039: 7e           ld   a,(hl)
303a: fe 80        cp   $80
303c: 28 0c        jr   z,$304A
303e: dd 77 06     ld   (ix+$06),a
3041: 23           inc  hl
3042: 7e           ld   a,(hl)
3043: fe 80        cp   $80
3045: 28 03        jr   z,$304A
3047: dd 77 07     ld   (ix+$07),a
304a: dd 7e 0c     ld   a,(ix+$0c)
304d: e6 08        and  $08
304f: c4 0a 08     call nz,$080A
3052: 16 00        ld   d,$00
3054: dd 7e 06     ld   a,(ix+$06)
3057: a7           and  a
3058: f2 5c 30     jp   p,$305C
305b: 15           dec  d
305c: 5f           ld   e,a
305d: dd 66 01     ld   h,(ix+$01)
3060: dd 6e 02     ld   l,(ix+$02)
3063: 19           add  hl,de
3064: dd 74 01     ld   (ix+$01),h
3067: dd 75 02     ld   (ix+$02),l
306a: 7c           ld   a,h
306b: a7           and  a
306c: 28 0a        jr   z,$3078
306e: 7d           ld   a,l
306f: d6 30        sub  $30
3071: fe a1        cp   $A1
3073: da 9c 32     jp   c,$329C
3076: 3e 10        ld   a,$10
3078: dd b6 05     or   (ix+$05)
307b: fd 77 01     ld   (iy+$01),a
307e: fd 75 03     ld   (iy+$03),l
3081: 16 00        ld   d,$00
3083: dd 7e 07     ld   a,(ix+$07)
3086: a7           and  a
3087: f2 8b 30     jp   p,$308B
308a: 15           dec  d
308b: 5f           ld   e,a
308c: dd 66 03     ld   h,(ix+$03)
308f: dd 6e 04     ld   l,(ix+$04)
3092: 19           add  hl,de
3093: dd 74 03     ld   (ix+$03),h
3096: dd 75 04     ld   (ix+$04),l
3099: 7c           ld   a,h
309a: a7           and  a
309b: 28 0e        jr   z,$30AB
309d: 7d           ld   a,l
309e: d6 30        sub  $30
30a0: fe a0        cp   $A0
30a2: da 9c 32     jp   c,$329C
30a5: fd 36 02 00  ld   (iy+$02),$00
30a9: 18 03        jr   $30AE
30ab: fd 75 02     ld   (iy+$02),l
30ae: 3a 00 f4     ld   a,($F400)
30b1: fe 80        cp   $80
30b3: c0           ret  nz
30b4: dd 7e 0c     ld   a,(ix+$0c)
30b7: e6 01        and  $01
30b9: 20 3d        jr   nz,$30F8
30bb: 3a 06 e9     ld   a,($E906)
30be: a7           and  a
30bf: 20 37        jr   nz,$30F8
30c1: 3a 40 f4     ld   a,($F440)
30c4: fe 80        cp   $80
30c6: 20 14        jr   nz,$30DC
30c8: fd 21 20 f4  ld   iy,$F420
30cc: fd 46 2b     ld   b,(iy+$2b)
30cf: 04           inc  b
30d0: c5           push bc
30d1: 11 20 00     ld   de,$0020
30d4: fd 19        add  iy,de
30d6: cd 06 31     call $3106
30d9: c1           pop  bc
30da: 10 f4        djnz $30D0
30dc: 3a 03 e0     ld   a,($E003)
30df: 0f           rrca
30e0: d8           ret  c
30e1: fd 21 80 fc  ld   iy,$FC80
30e5: 06 09        ld   b,$09
30e7: c5           push bc
30e8: 11 20 00     ld   de,$0020
30eb: fd 19        add  iy,de
30ed: fd 7e 00     ld   a,(iy+$00)
30f0: fe 80        cp   $80
30f2: cc 44 31     call z,$3144
30f5: c1           pop  bc
30f6: 10 ef        djnz $30E7
30f8: 3a 2f e0     ld   a,($E02F)
30fb: a7           and  a
30fc: c0           ret  nz
30fd: dd 7e 0c     ld   a,(ix+$0c)
3100: e6 02        and  $02
3102: cc 74 31     call z,$3174
3105: c9           ret
3106: dd 7e 01     ld   a,(ix+$01)
3109: a7           and  a
310a: c0           ret  nz
310b: 3a 02 f4     ld   a,($F402)
310e: 5f           ld   e,a
310f: 16 00        ld   d,$00
3111: fd 66 01     ld   h,(iy+$01)
3114: fd 6e 02     ld   l,(iy+$02)
3117: 19           add  hl,de
3118: 7d           ld   a,l
3119: dd 96 02     sub  (ix+$02)
311c: 30 02        jr   nc,$3120
311e: ed 44        neg
3120: 47           ld   b,a
3121: 3a 4c f4     ld   a,($F44C)
3124: dd 86 10     add  a,(ix+$10)
3127: b8           cp   b
3128: d8           ret  c
3129: fd 7e 04     ld   a,(iy+$04)
312c: dd 96 04     sub  (ix+$04)
312f: 30 02        jr   nc,$3133
3131: ed 44        neg
3133: 47           ld   b,a
3134: 3a 4d f4     ld   a,($F44D)
3137: dd 86 11     add  a,(ix+$11)
313a: b8           cp   b
313b: d8           ret  c
313c: cd f7 31     call $31F7
313f: e1           pop  hl
3140: c1           pop  bc
3141: c3 dc 30     jp   $30DC
3144: dd 7e 01     ld   a,(ix+$01)
3147: fd b6 01     or   (iy+$01)
314a: c0           ret  nz
314b: fd 7e 02     ld   a,(iy+$02)
314e: dd 96 02     sub  (ix+$02)
3151: 30 02        jr   nc,$3155
3153: ed 44        neg
3155: 47           ld   b,a
3156: fd 7e 10     ld   a,(iy+$10)
3159: dd 86 10     add  a,(ix+$10)
315c: b8           cp   b
315d: d8           ret  c
315e: fd 7e 04     ld   a,(iy+$04)
3161: dd 96 04     sub  (ix+$04)
3164: 30 02        jr   nc,$3168
3166: ed 44        neg
3168: 47           ld   b,a
3169: fd 7e 11     ld   a,(iy+$11)
316c: dd 86 11     add  a,(ix+$11)
316f: b8           cp   b
3170: d8           ret  c
3171: c3 4e 32     jp   $324E
3174: 3a 00 f4     ld   a,($F400)
3177: fe 80        cp   $80
3179: c0           ret  nz
317a: 3a 12 f4     ld   a,($F412)
317d: a7           and  a
317e: c2 88 31     jp   nz,$3188
3181: 3a 26 f4     ld   a,($F426)
3184: a7           and  a
3185: c2 b5 31     jp   nz,$31B5
3188: 3a 02 f4     ld   a,($F402)
318b: c6 08        add  a,$08
318d: dd 96 02     sub  (ix+$02)
3190: 30 02        jr   nc,$3194
3192: ed 44        neg
3194: 47           ld   b,a
3195: 3a 0b f4     ld   a,($F40B)
3198: dd 86 10     add  a,(ix+$10)
319b: b8           cp   b
319c: d8           ret  c
319d: 3a 04 f4     ld   a,($F404)
31a0: c6 08        add  a,$08
31a2: dd 96 04     sub  (ix+$04)
31a5: 30 02        jr   nc,$31A9
31a7: ed 44        neg
31a9: 47           ld   b,a
31aa: 3a 0c f4     ld   a,($F40C)
31ad: dd 86 11     add  a,(ix+$11)
31b0: b8           cp   b
31b1: d8           ret  c
31b2: c3 dd 31     jp   $31DD
31b5: 3a 02 f4     ld   a,($F402)
31b8: c6 08        add  a,$08
31ba: dd 96 02     sub  (ix+$02)
31bd: 30 02        jr   nc,$31C1
31bf: ed 44        neg
31c1: 47           ld   b,a
31c2: 3a 0b f4     ld   a,($F40B)
31c5: c6 03        add  a,$03
31c7: b8           cp   b
31c8: d8           ret  c
31c9: 3a 04 f4     ld   a,($F404)
31cc: c6 12        add  a,$12
31ce: dd 96 04     sub  (ix+$04)
31d1: 30 02        jr   nc,$31D5
31d3: ed 44        neg
31d5: 47           ld   b,a
31d6: 3a 0c f4     ld   a,($F40C)
31d9: c6 03        add  a,$03
31db: b8           cp   b
31dc: d8           ret  c
31dd: dd 7e 0d     ld   a,(ix+$0d)
31e0: f6 80        or   $80
31e2: ee 80        xor  $80
31e4: a7           and  a
31e5: c2 44 47     jp   nz,$4744
31e8: 3a 23 f4     ld   a,($F423)
31eb: a7           and  a
31ec: c2 42 2f     jp   nz,$2F42
31ef: 3a 05 e9     ld   a,($E905)
31f2: a7           and  a
31f3: c0           ret  nz
31f4: c3 42 2f     jp   $2F42
31f7: 3e 01        ld   a,$01
31f9: 32 4a f4     ld   ($F44A),a
31fc: 32 06 e9     ld   ($E906),a
31ff: 3e 0a        ld   a,$0A
3201: 32 47 f4     ld   ($F447),a
3204: dd 7e 02     ld   a,(ix+$02)
3207: 32 27 fe     ld   ($FE27),a
320a: dd 7e 04     ld   a,(ix+$04)
320d: 32 26 fe     ld   ($FE26),a
3210: 3e b0        ld   a,$B0
3212: 32 24 fe     ld   ($FE24),a
3215: 3e 06        ld   a,$06
3217: 32 25 fe     ld   ($FE25),a
321a: 3a 0d f4     ld   a,($F40D)
321d: 47           ld   b,a
321e: dd 7e 0e     ld   a,(ix+$0e)
3221: 90           sub  b
3222: 28 06        jr   z,$322A
3224: 38 04        jr   c,$322A
3226: dd 77 0e     ld   (ix+$0e),a
3229: c9           ret
322a: dd 36 00 40  ld   (ix+$00),$40
322e: dd 36 0a 01  ld   (ix+$0a),$01
3232: dd 7e 0c     ld   a,(ix+$0c)
3235: f6 03        or   $03
3237: dd 77 0c     ld   (ix+$0c),a
323a: dd 66 1c     ld   h,(ix+$1c)
323d: dd 6e 1d     ld   l,(ix+$1d)
3240: dd 74 1e     ld   (ix+$1e),h
3243: dd 75 1f     ld   (ix+$1f),l
3246: 16 05        ld   d,$05
3248: dd 5e 17     ld   e,(ix+$17)
324b: c3 d0 03     jp   $03D0
324e: fd 36 00 40  ld   (iy+$00),$40
3252: fd 36 0a 01  ld   (iy+$0a),$01
3256: fd 66 1c     ld   h,(iy+$1c)
3259: fd 6e 1d     ld   l,(iy+$1d)
325c: fd 74 1e     ld   (iy+$1e),h
325f: fd 75 1f     ld   (iy+$1f),l
3262: 3a 0d f4     ld   a,($F40D)
3265: cb 3f        srl  a
3267: 20 02        jr   nz,$326B
3269: 3e 01        ld   a,$01
326b: 47           ld   b,a
326c: dd 7e 0e     ld   a,(ix+$0e)
326f: 90           sub  b
3270: 28 06        jr   z,$3278
3272: 38 04        jr   c,$3278
3274: dd 77 0e     ld   (ix+$0e),a
3277: c9           ret
3278: dd 36 00 40  ld   (ix+$00),$40
327c: dd 36 0a 01  ld   (ix+$0a),$01
3280: dd 7e 0c     ld   a,(ix+$0c)
3283: f6 03        or   $03
3285: dd 77 0c     ld   (ix+$0c),a
3288: dd 66 1c     ld   h,(ix+$1c)
328b: dd 6e 1d     ld   l,(ix+$1d)
328e: dd 74 1e     ld   (ix+$1e),h
3291: dd 75 1f     ld   (ix+$1f),l
3294: 16 05        ld   d,$05
3296: dd 5e 17     ld   e,(ix+$17)
3299: c3 d0 03     jp   $03D0
329c: 21 80 e1     ld   hl,$E180
329f: dd 5e 0b     ld   e,(ix+$0b)
32a2: 16 00        ld   d,$00
32a4: 19           add  hl,de
32a5: 35           dec  (hl)
32a6: dd 36 00 00  ld   (ix+$00),$00
32aa: fd 36 02 00  ld   (iy+$02),$00
32ae: dd 6e 18     ld   l,(ix+$18)
32b1: dd 66 19     ld   h,(ix+$19)
32b4: 3e 01        ld   a,$01
32b6: ae           xor  (hl)
32b7: 77           ld   (hl),a
32b8: dd 7e 0d     ld   a,(ix+$0d)
32bb: a7           and  a
32bc: c0           ret  nz
32bd: 3a 40 e9     ld   a,($E940)
32c0: a7           and  a
32c1: c8           ret  z
32c2: 3d           dec  a
32c3: 32 40 e9     ld   ($E940),a
32c6: c9           ret
32c7: dd 7e 13     ld   a,(ix+$13)
32ca: cd 4b 03     call $034B
32cd: dd 66 1a     ld   h,(ix+$1a)
32d0: dd 6e 1b     ld   l,(ix+$1b)
32d3: e5           push hl
32d4: fd e1        pop  iy
32d6: dd 35 0a     dec  (ix+$0a)
32d9: c2 51 33     jp   nz,$3351
32dc: dd 6e 1e     ld   l,(ix+$1e)
32df: dd 66 1f     ld   h,(ix+$1f)
32e2: 11 05 00     ld   de,$0005
32e5: 19           add  hl,de
32e6: dd 75 1e     ld   (ix+$1e),l
32e9: dd 74 1f     ld   (ix+$1f),h
32ec: 7e           ld   a,(hl)
32ed: a7           and  a
32ee: 28 09        jr   z,$32F9
32f0: 3c           inc  a
32f1: 28 0c        jr   z,$32FF
32f3: 3c           inc  a
32f4: 20 14        jr   nz,$330A
32f6: c3 1b 36     jp   $361B
32f9: 23           inc  hl
32fa: 5e           ld   e,(hl)
32fb: 23           inc  hl
32fc: 56           ld   d,(hl)
32fd: eb           ex   de,hl
32fe: e9           jp   (hl)
32ff: 23           inc  hl
3300: 5e           ld   e,(hl)
3301: 23           inc  hl
3302: 56           ld   d,(hl)
3303: dd 73 1e     ld   (ix+$1e),e
3306: dd 72 1f     ld   (ix+$1f),d
3309: eb           ex   de,hl
330a: 7e           ld   a,(hl)
330b: dd 77 0a     ld   (ix+$0a),a
330e: 23           inc  hl
330f: 23           inc  hl
3310: 7e           ld   a,(hl)
3311: dd 77 05     ld   (ix+$05),a
3314: e6 08        and  $08
3316: 20 14        jr   nz,$332C
3318: 2b           dec  hl
3319: 7e           ld   a,(hl)
331a: fd 77 00     ld   (iy+$00),a
331d: 3c           inc  a
331e: fd 77 04     ld   (iy+$04),a
3321: c6 07        add  a,$07
3323: fd 77 08     ld   (iy+$08),a
3326: 3c           inc  a
3327: fd 77 0c     ld   (iy+$0c),a
332a: 18 12        jr   $333E
332c: 2b           dec  hl
332d: 7e           ld   a,(hl)
332e: fd 77 04     ld   (iy+$04),a
3331: 3c           inc  a
3332: fd 77 00     ld   (iy+$00),a
3335: c6 07        add  a,$07
3337: fd 77 0c     ld   (iy+$0c),a
333a: 3c           inc  a
333b: fd 77 08     ld   (iy+$08),a
333e: 23           inc  hl
333f: 23           inc  hl
3340: 7e           ld   a,(hl)
3341: fe 80        cp   $80
3343: 28 0c        jr   z,$3351
3345: dd 77 06     ld   (ix+$06),a
3348: 23           inc  hl
3349: 7e           ld   a,(hl)
334a: fe 80        cp   $80
334c: 28 03        jr   z,$3351
334e: dd 77 07     ld   (ix+$07),a
3351: dd 7e 0c     ld   a,(ix+$0c)
3354: e6 08        and  $08
3356: c4 0a 08     call nz,$080A
3359: 16 00        ld   d,$00
335b: dd 7e 06     ld   a,(ix+$06)
335e: a7           and  a
335f: f2 63 33     jp   p,$3363
3362: 15           dec  d
3363: 5f           ld   e,a
3364: dd 66 01     ld   h,(ix+$01)
3367: dd 6e 02     ld   l,(ix+$02)
336a: 19           add  hl,de
336b: dd 74 01     ld   (ix+$01),h
336e: dd 75 02     ld   (ix+$02),l
3371: 7c           ld   a,h
3372: a7           and  a
3373: 28 0a        jr   z,$337F
3375: 7d           ld   a,l
3376: d6 30        sub  $30
3378: fe a1        cp   $A1
337a: dc 14 36     call c,$3614
337d: 3e 10        ld   a,$10
337f: dd b6 05     or   (ix+$05)
3382: fd 77 01     ld   (iy+$01),a
3385: fd 77 09     ld   (iy+$09),a
3388: fd 75 03     ld   (iy+$03),l
338b: fd 75 0b     ld   (iy+$0b),l
338e: 3e 10        ld   a,$10
3390: 85           add  a,l
3391: fd 77 07     ld   (iy+$07),a
3394: fd 77 0f     ld   (iy+$0f),a
3397: 7c           ld   a,h
3398: ce 00        adc  a,$00
339a: a7           and  a
339b: 28 02        jr   z,$339F
339d: 3e 10        ld   a,$10
339f: dd b6 05     or   (ix+$05)
33a2: fd 77 05     ld   (iy+$05),a
33a5: fd 77 0d     ld   (iy+$0d),a
33a8: 16 00        ld   d,$00
33aa: dd 7e 07     ld   a,(ix+$07)
33ad: a7           and  a
33ae: f2 b2 33     jp   p,$33B2
33b1: 15           dec  d
33b2: 5f           ld   e,a
33b3: dd 66 03     ld   h,(ix+$03)
33b6: dd 6e 04     ld   l,(ix+$04)
33b9: 19           add  hl,de
33ba: dd 74 03     ld   (ix+$03),h
33bd: dd 75 04     ld   (ix+$04),l
33c0: 7c           ld   a,h
33c1: a7           and  a
33c2: 28 27        jr   z,$33EB
33c4: 7d           ld   a,l
33c5: d6 30        sub  $30
33c7: fe a0        cp   $A0
33c9: dc 14 36     call c,$3614
33cc: fd 36 02 00  ld   (iy+$02),$00
33d0: fd 36 06 00  ld   (iy+$06),$00
33d4: 3e 10        ld   a,$10
33d6: 85           add  a,l
33d7: 38 0a        jr   c,$33E3
33d9: fd 36 0a 00  ld   (iy+$0a),$00
33dd: fd 36 0e 00  ld   (iy+$0e),$00
33e1: 18 23        jr   $3406
33e3: fd 77 0a     ld   (iy+$0a),a
33e6: fd 77 0e     ld   (iy+$0e),a
33e9: 18 1b        jr   $3406
33eb: fd 75 02     ld   (iy+$02),l
33ee: fd 75 06     ld   (iy+$06),l
33f1: 3e 10        ld   a,$10
33f3: 85           add  a,l
33f4: 38 08        jr   c,$33FE
33f6: fd 77 0a     ld   (iy+$0a),a
33f9: fd 77 0e     ld   (iy+$0e),a
33fc: 18 08        jr   $3406
33fe: fd 36 0a 00  ld   (iy+$0a),$00
3402: fd 36 0e 00  ld   (iy+$0e),$00
3406: 3a 00 f4     ld   a,($F400)
3409: fe 80        cp   $80
340b: c0           ret  nz
340c: dd 7e 0c     ld   a,(ix+$0c)
340f: e6 01        and  $01
3411: 20 3d        jr   nz,$3450
3413: 3a 06 e9     ld   a,($E906)
3416: a7           and  a
3417: 20 37        jr   nz,$3450
3419: 3a 40 f4     ld   a,($F440)
341c: fe 80        cp   $80
341e: 20 14        jr   nz,$3434
3420: fd 21 20 f4  ld   iy,$F420
3424: fd 46 2b     ld   b,(iy+$2b)
3427: 04           inc  b
3428: c5           push bc
3429: 11 20 00     ld   de,$0020
342c: fd 19        add  iy,de
342e: cd 5e 34     call $345E
3431: c1           pop  bc
3432: 10 f4        djnz $3428
3434: 3a 03 e0     ld   a,($E003)
3437: 0f           rrca
3438: d0           ret  nc
3439: fd 21 80 fc  ld   iy,$FC80
343d: 06 09        ld   b,$09
343f: c5           push bc
3440: 11 20 00     ld   de,$0020
3443: fd 19        add  iy,de
3445: fd 7e 00     ld   a,(iy+$00)
3448: fe 80        cp   $80
344a: cc a2 34     call z,$34A2
344d: c1           pop  bc
344e: 10 ef        djnz $343F
3450: 3a 2f e0     ld   a,($E02F)
3453: a7           and  a
3454: c0           ret  nz
3455: dd 7e 0c     ld   a,(ix+$0c)
3458: e6 02        and  $02
345a: cc d9 34     call z,$34D9
345d: c9           ret
345e: dd 7e 01     ld   a,(ix+$01)
3461: dd b6 03     or   (ix+$03)
3464: c0           ret  nz
3465: 3a 02 f4     ld   a,($F402)
3468: 5f           ld   e,a
3469: 16 00        ld   d,$00
346b: fd 66 01     ld   h,(iy+$01)
346e: fd 6e 02     ld   l,(iy+$02)
3471: 19           add  hl,de
3472: 7d           ld   a,l
3473: d6 08        sub  $08
3475: dd 96 02     sub  (ix+$02)
3478: 30 02        jr   nc,$347C
347a: ed 44        neg
347c: 47           ld   b,a
347d: 3a 4c f4     ld   a,($F44C)
3480: dd 86 10     add  a,(ix+$10)
3483: b8           cp   b
3484: d8           ret  c
3485: fd 7e 04     ld   a,(iy+$04)
3488: d6 08        sub  $08
348a: dd 96 04     sub  (ix+$04)
348d: 30 02        jr   nc,$3491
348f: ed 44        neg
3491: 47           ld   b,a
3492: 3a 4d f4     ld   a,($F44D)
3495: dd 86 11     add  a,(ix+$11)
3498: b8           cp   b
3499: d8           ret  c
349a: cd 5d 35     call $355D
349d: e1           pop  hl
349e: c1           pop  bc
349f: c3 34 34     jp   $3434
34a2: dd 7e 01     ld   a,(ix+$01)
34a5: dd b6 03     or   (ix+$03)
34a8: fd b6 01     or   (iy+$01)
34ab: c0           ret  nz
34ac: fd 7e 02     ld   a,(iy+$02)
34af: d6 08        sub  $08
34b1: dd 96 02     sub  (ix+$02)
34b4: 30 02        jr   nc,$34B8
34b6: ed 44        neg
34b8: 47           ld   b,a
34b9: fd 7e 10     ld   a,(iy+$10)
34bc: dd 86 10     add  a,(ix+$10)
34bf: b8           cp   b
34c0: d8           ret  c
34c1: fd 7e 04     ld   a,(iy+$04)
34c4: d6 08        sub  $08
34c6: dd 96 04     sub  (ix+$04)
34c9: 30 02        jr   nc,$34CD
34cb: ed 44        neg
34cd: 47           ld   b,a
34ce: fd 7e 11     ld   a,(iy+$11)
34d1: dd 86 11     add  a,(ix+$11)
34d4: b8           cp   b
34d5: d8           ret  c
34d6: c3 b8 35     jp   $35B8
34d9: 3a 00 f4     ld   a,($F400)
34dc: fe 80        cp   $80
34de: c0           ret  nz
34df: dd 7e 01     ld   a,(ix+$01)
34e2: dd b6 03     or   (ix+$03)
34e5: c0           ret  nz
34e6: 3a 12 f4     ld   a,($F412)
34e9: a7           and  a
34ea: c2 f4 34     jp   nz,$34F4
34ed: 3a 26 f4     ld   a,($F426)
34f0: a7           and  a
34f1: c2 1d 35     jp   nz,$351D
34f4: 3a 02 f4     ld   a,($F402)
34f7: dd 96 02     sub  (ix+$02)
34fa: 30 02        jr   nc,$34FE
34fc: ed 44        neg
34fe: 47           ld   b,a
34ff: 3a 0b f4     ld   a,($F40B)
3502: dd 86 10     add  a,(ix+$10)
3505: b8           cp   b
3506: d8           ret  c
3507: 3a 04 f4     ld   a,($F404)
350a: dd 96 04     sub  (ix+$04)
350d: 30 02        jr   nc,$3511
350f: ed 44        neg
3511: 47           ld   b,a
3512: 3a 0c f4     ld   a,($F40C)
3515: dd 86 11     add  a,(ix+$11)
3518: b8           cp   b
3519: d8           ret  c
351a: c3 43 35     jp   $3543
351d: 3a 02 f4     ld   a,($F402)
3520: dd 96 02     sub  (ix+$02)
3523: 30 02        jr   nc,$3527
3525: ed 44        neg
3527: 47           ld   b,a
3528: 3a 0b f4     ld   a,($F40B)
352b: c6 03        add  a,$03
352d: b8           cp   b
352e: d8           ret  c
352f: 3a 04 f4     ld   a,($F404)
3532: c6 0a        add  a,$0A
3534: dd 96 04     sub  (ix+$04)
3537: 30 02        jr   nc,$353B
3539: ed 44        neg
353b: 47           ld   b,a
353c: 3a 0c f4     ld   a,($F40C)
353f: c6 03        add  a,$03
3541: b8           cp   b
3542: d8           ret  c
3543: dd 7e 0d     ld   a,(ix+$0d)
3546: f6 80        or   $80
3548: ee 80        xor  $80
354a: a7           and  a
354b: c2 44 47     jp   nz,$4744
354e: 3a 23 f4     ld   a,($F423)
3551: a7           and  a
3552: c2 42 2f     jp   nz,$2F42
3555: 3a 05 e9     ld   a,($E905)
3558: a7           and  a
3559: c0           ret  nz
355a: c3 42 2f     jp   $2F42
355d: 3e 01        ld   a,$01
355f: 32 4a f4     ld   ($F44A),a
3562: 32 06 e9     ld   ($E906),a
3565: 3e 0a        ld   a,$0A
3567: 32 47 f4     ld   ($F447),a
356a: dd 7e 02     ld   a,(ix+$02)
356d: c6 08        add  a,$08
356f: 32 27 fe     ld   ($FE27),a
3572: dd 7e 04     ld   a,(ix+$04)
3575: c6 08        add  a,$08
3577: 32 26 fe     ld   ($FE26),a
357a: 3e b0        ld   a,$B0
357c: 32 24 fe     ld   ($FE24),a
357f: 3e 06        ld   a,$06
3581: 32 25 fe     ld   ($FE25),a
3584: 3a 0d f4     ld   a,($F40D)
3587: 47           ld   b,a
3588: dd 7e 0e     ld   a,(ix+$0e)
358b: 90           sub  b
358c: 28 06        jr   z,$3594
358e: 38 04        jr   c,$3594
3590: dd 77 0e     ld   (ix+$0e),a
3593: c9           ret
3594: dd 36 00 40  ld   (ix+$00),$40
3598: dd 36 0a 01  ld   (ix+$0a),$01
359c: dd 7e 0c     ld   a,(ix+$0c)
359f: f6 03        or   $03
35a1: dd 77 0c     ld   (ix+$0c),a
35a4: dd 66 1c     ld   h,(ix+$1c)
35a7: dd 6e 1d     ld   l,(ix+$1d)
35aa: dd 74 1e     ld   (ix+$1e),h
35ad: dd 75 1f     ld   (ix+$1f),l
35b0: 16 05        ld   d,$05
35b2: dd 5e 17     ld   e,(ix+$17)
35b5: c3 d0 03     jp   $03D0
35b8: fd 36 00 40  ld   (iy+$00),$40
35bc: fd 36 0a 01  ld   (iy+$0a),$01
35c0: 21 8d a3     ld   hl,$A38D
35c3: dd 7e 0b     ld   a,(ix+$0b)
35c6: fe 29        cp   $29
35c8: 28 0a        jr   z,$35D4
35ca: fe 16        cp   $16
35cc: 28 06        jr   z,$35D4
35ce: fd 6e 1c     ld   l,(iy+$1c)
35d1: fd 66 1d     ld   h,(iy+$1d)
35d4: fd 75 1e     ld   (iy+$1e),l
35d7: fd 74 1f     ld   (iy+$1f),h
35da: 3a 0d f4     ld   a,($F40D)
35dd: cb 3f        srl  a
35df: 20 02        jr   nz,$35E3
35e1: 3e 01        ld   a,$01
35e3: 47           ld   b,a
35e4: dd 7e 0e     ld   a,(ix+$0e)
35e7: 90           sub  b
35e8: 28 06        jr   z,$35F0
35ea: 38 04        jr   c,$35F0
35ec: dd 77 0e     ld   (ix+$0e),a
35ef: c9           ret
35f0: dd 36 00 40  ld   (ix+$00),$40
35f4: dd 36 0a 01  ld   (ix+$0a),$01
35f8: dd 7e 0c     ld   a,(ix+$0c)
35fb: f6 03        or   $03
35fd: dd 77 0c     ld   (ix+$0c),a
3600: dd 66 1c     ld   h,(ix+$1c)
3603: dd 6e 1d     ld   l,(ix+$1d)
3606: dd 74 1e     ld   (ix+$1e),h
3609: dd 75 1f     ld   (ix+$1f),l
360c: 16 05        ld   d,$05
360e: dd 5e 17     ld   e,(ix+$17)
3611: c3 d0 03     jp   $03D0
3614: dd 7e 0c     ld   a,(ix+$0c)
3617: e6 10        and  $10
3619: c0           ret  nz
361a: e1           pop  hl
361b: 21 80 e1     ld   hl,$E180
361e: dd 5e 0b     ld   e,(ix+$0b)
3621: 16 00        ld   d,$00
3623: 19           add  hl,de
3624: 35           dec  (hl)
3625: af           xor  a
3626: dd 36 00 00  ld   (ix+$00),$00
362a: fd 77 02     ld   (iy+$02),a
362d: fd 77 06     ld   (iy+$06),a
3630: fd 77 0a     ld   (iy+$0a),a
3633: fd 77 0e     ld   (iy+$0e),a
3636: dd 6e 18     ld   l,(ix+$18)
3639: dd 66 19     ld   h,(ix+$19)
363c: 3e 01        ld   a,$01
363e: ae           xor  (hl)
363f: 77           ld   (hl),a
3640: a7           and  a
3641: c0           ret  nz
3642: 3a 40 e9     ld   a,($E940)
3645: a7           and  a
3646: c8           ret  z
3647: 3d           dec  a
3648: 32 40 e9     ld   ($E940),a
364b: c9           ret
364c: dd 7e 13     ld   a,(ix+$13)
364f: cd 4b 03     call $034B
3652: dd 66 1a     ld   h,(ix+$1a)
3655: dd 6e 1b     ld   l,(ix+$1b)
3658: e5           push hl
3659: fd e1        pop  iy
365b: dd 35 0a     dec  (ix+$0a)
365e: c2 3c 37     jp   nz,$373C
3661: dd 6e 1e     ld   l,(ix+$1e)
3664: dd 66 1f     ld   h,(ix+$1f)
3667: 11 05 00     ld   de,$0005
366a: 19           add  hl,de
366b: dd 75 1e     ld   (ix+$1e),l
366e: dd 74 1f     ld   (ix+$1f),h
3671: 7e           ld   a,(hl)
3672: a7           and  a
3673: 28 09        jr   z,$367E
3675: 3c           inc  a
3676: 28 0c        jr   z,$3684
3678: 3c           inc  a
3679: 20 14        jr   nz,$368F
367b: c3 49 3d     jp   $3D49
367e: 23           inc  hl
367f: 5e           ld   e,(hl)
3680: 23           inc  hl
3681: 56           ld   d,(hl)
3682: eb           ex   de,hl
3683: e9           jp   (hl)
3684: 23           inc  hl
3685: 5e           ld   e,(hl)
3686: 23           inc  hl
3687: 56           ld   d,(hl)
3688: dd 73 1e     ld   (ix+$1e),e
368b: dd 72 1f     ld   (ix+$1f),d
368e: eb           ex   de,hl
368f: 7e           ld   a,(hl)
3690: dd 77 0a     ld   (ix+$0a),a
3693: 23           inc  hl
3694: 23           inc  hl
3695: 7e           ld   a,(hl)
3696: dd 77 05     ld   (ix+$05),a
3699: e6 08        and  $08
369b: c2 e5 36     jp   nz,$36E5
369e: 2b           dec  hl
369f: 7e           ld   a,(hl)
36a0: fd 77 00     ld   (iy+$00),a
36a3: 3c           inc  a
36a4: fd 77 04     ld   (iy+$04),a
36a7: 3c           inc  a
36a8: fd 77 08     ld   (iy+$08),a
36ab: 3c           inc  a
36ac: fd 77 0c     ld   (iy+$0c),a
36af: c6 05        add  a,$05
36b1: fd 77 10     ld   (iy+$10),a
36b4: 3c           inc  a
36b5: fd 77 14     ld   (iy+$14),a
36b8: 3c           inc  a
36b9: fd 77 18     ld   (iy+$18),a
36bc: 3c           inc  a
36bd: fd 77 1c     ld   (iy+$1c),a
36c0: c6 05        add  a,$05
36c2: fd 77 20     ld   (iy+$20),a
36c5: 3c           inc  a
36c6: fd 77 24     ld   (iy+$24),a
36c9: 3c           inc  a
36ca: fd 77 28     ld   (iy+$28),a
36cd: 3c           inc  a
36ce: fd 77 2c     ld   (iy+$2c),a
36d1: c6 05        add  a,$05
36d3: fd 77 30     ld   (iy+$30),a
36d6: 3c           inc  a
36d7: fd 77 34     ld   (iy+$34),a
36da: 3c           inc  a
36db: fd 77 38     ld   (iy+$38),a
36de: 3c           inc  a
36df: fd 77 3c     ld   (iy+$3c),a
36e2: c3 29 37     jp   $3729
36e5: 2b           dec  hl
36e6: 7e           ld   a,(hl)
36e7: fd 77 0c     ld   (iy+$0c),a
36ea: 3c           inc  a
36eb: fd 77 08     ld   (iy+$08),a
36ee: 3c           inc  a
36ef: fd 77 04     ld   (iy+$04),a
36f2: 3c           inc  a
36f3: fd 77 00     ld   (iy+$00),a
36f6: c6 05        add  a,$05
36f8: fd 77 1c     ld   (iy+$1c),a
36fb: 3c           inc  a
36fc: fd 77 18     ld   (iy+$18),a
36ff: 3c           inc  a
3700: fd 77 14     ld   (iy+$14),a
3703: 3c           inc  a
3704: fd 77 10     ld   (iy+$10),a
3707: c6 05        add  a,$05
3709: fd 77 2c     ld   (iy+$2c),a
370c: 3c           inc  a
370d: fd 77 28     ld   (iy+$28),a
3710: 3c           inc  a
3711: fd 77 24     ld   (iy+$24),a
3714: 3c           inc  a
3715: fd 77 20     ld   (iy+$20),a
3718: c6 05        add  a,$05
371a: fd 77 3c     ld   (iy+$3c),a
371d: 3c           inc  a
371e: fd 77 38     ld   (iy+$38),a
3721: 3c           inc  a
3722: fd 77 34     ld   (iy+$34),a
3725: 3c           inc  a
3726: fd 77 30     ld   (iy+$30),a
3729: 23           inc  hl
372a: 23           inc  hl
372b: 7e           ld   a,(hl)
372c: fe 80        cp   $80
372e: 28 0c        jr   z,$373C
3730: dd 77 06     ld   (ix+$06),a
3733: 23           inc  hl
3734: 7e           ld   a,(hl)
3735: fe 80        cp   $80
3737: 28 03        jr   z,$373C
3739: dd 77 07     ld   (ix+$07),a
373c: dd 7e 0c     ld   a,(ix+$0c)
373f: e6 08        and  $08
3741: c4 0a 08     call nz,$080A
3744: 16 00        ld   d,$00
3746: dd 7e 06     ld   a,(ix+$06)
3749: a7           and  a
374a: f2 4e 37     jp   p,$374E
374d: 15           dec  d
374e: 5f           ld   e,a
374f: dd 66 01     ld   h,(ix+$01)
3752: dd 6e 02     ld   l,(ix+$02)
3755: 19           add  hl,de
3756: dd 74 01     ld   (ix+$01),h
3759: dd 75 02     ld   (ix+$02),l
375c: 7c           ld   a,h
375d: a7           and  a
375e: 28 02        jr   z,$3762
3760: 3e 10        ld   a,$10
3762: dd b6 05     or   (ix+$05)
3765: fd 77 01     ld   (iy+$01),a
3768: fd 77 11     ld   (iy+$11),a
376b: fd 77 21     ld   (iy+$21),a
376e: fd 77 31     ld   (iy+$31),a
3771: fd 75 03     ld   (iy+$03),l
3774: fd 75 13     ld   (iy+$13),l
3777: fd 75 23     ld   (iy+$23),l
377a: fd 75 33     ld   (iy+$33),l
377d: 3e 10        ld   a,$10
377f: 85           add  a,l
3780: fd 77 07     ld   (iy+$07),a
3783: fd 77 17     ld   (iy+$17),a
3786: fd 77 27     ld   (iy+$27),a
3789: fd 77 37     ld   (iy+$37),a
378c: 7c           ld   a,h
378d: ce 00        adc  a,$00
378f: e6 01        and  $01
3791: 28 02        jr   z,$3795
3793: 3e 10        ld   a,$10
3795: dd b6 05     or   (ix+$05)
3798: fd 77 05     ld   (iy+$05),a
379b: fd 77 15     ld   (iy+$15),a
379e: fd 77 25     ld   (iy+$25),a
37a1: fd 77 35     ld   (iy+$35),a
37a4: 3e 20        ld   a,$20
37a6: 85           add  a,l
37a7: fd 77 0b     ld   (iy+$0b),a
37aa: fd 77 1b     ld   (iy+$1b),a
37ad: fd 77 2b     ld   (iy+$2b),a
37b0: fd 77 3b     ld   (iy+$3b),a
37b3: 7c           ld   a,h
37b4: ce 00        adc  a,$00
37b6: e6 01        and  $01
37b8: 28 02        jr   z,$37BC
37ba: 3e 10        ld   a,$10
37bc: dd b6 05     or   (ix+$05)
37bf: fd 77 09     ld   (iy+$09),a
37c2: fd 77 19     ld   (iy+$19),a
37c5: fd 77 29     ld   (iy+$29),a
37c8: fd 77 39     ld   (iy+$39),a
37cb: 3e 30        ld   a,$30
37cd: 85           add  a,l
37ce: fd 77 0f     ld   (iy+$0f),a
37d1: fd 77 1f     ld   (iy+$1f),a
37d4: fd 77 2f     ld   (iy+$2f),a
37d7: fd 77 3f     ld   (iy+$3f),a
37da: 7c           ld   a,h
37db: ce 00        adc  a,$00
37dd: e6 01        and  $01
37df: 28 02        jr   z,$37E3
37e1: 3e 10        ld   a,$10
37e3: dd b6 05     or   (ix+$05)
37e6: fd 77 0d     ld   (iy+$0d),a
37e9: fd 77 1d     ld   (iy+$1d),a
37ec: fd 77 2d     ld   (iy+$2d),a
37ef: fd 77 3d     ld   (iy+$3d),a
37f2: 16 00        ld   d,$00
37f4: dd 7e 07     ld   a,(ix+$07)
37f7: a7           and  a
37f8: f2 fc 37     jp   p,$37FC
37fb: 15           dec  d
37fc: 5f           ld   e,a
37fd: dd 66 03     ld   h,(ix+$03)
3800: dd 6e 04     ld   l,(ix+$04)
3803: 19           add  hl,de
3804: dd 74 03     ld   (ix+$03),h
3807: dd 75 04     ld   (ix+$04),l
380a: 7c           ld   a,h
380b: a7           and  a
380c: ca b9 38     jp   z,$38B9
380f: fd 36 02 00  ld   (iy+$02),$00
3813: fd 36 06 00  ld   (iy+$06),$00
3817: fd 36 0a 00  ld   (iy+$0a),$00
381b: fd 36 0e 00  ld   (iy+$0e),$00
381f: 3e 10        ld   a,$10
3821: 85           add  a,l
3822: da 8e 38     jp   c,$388E
3825: fd 36 12 00  ld   (iy+$12),$00
3829: fd 36 16 00  ld   (iy+$16),$00
382d: fd 36 1a 00  ld   (iy+$1a),$00
3831: fd 36 1e 00  ld   (iy+$1e),$00
3835: c6 10        add  a,$10
3837: da 71 38     jp   c,$3871
383a: fd 36 22 00  ld   (iy+$22),$00
383e: fd 36 26 00  ld   (iy+$26),$00
3842: fd 36 2a 00  ld   (iy+$2a),$00
3846: fd 36 2e 00  ld   (iy+$2e),$00
384a: c6 10        add  a,$10
384c: da 62 38     jp   c,$3862
384f: fd 36 32 00  ld   (iy+$32),$00
3853: fd 36 36 00  ld   (iy+$36),$00
3857: fd 36 3a 00  ld   (iy+$3a),$00
385b: fd 36 3e 00  ld   (iy+$3e),$00
385f: c3 62 39     jp   $3962
3862: fd 77 32     ld   (iy+$32),a
3865: fd 77 36     ld   (iy+$36),a
3868: fd 77 3a     ld   (iy+$3a),a
386b: fd 77 3e     ld   (iy+$3e),a
386e: c3 62 39     jp   $3962
3871: fd 77 22     ld   (iy+$22),a
3874: fd 77 26     ld   (iy+$26),a
3877: fd 77 2a     ld   (iy+$2a),a
387a: fd 77 2e     ld   (iy+$2e),a
387d: c6 10        add  a,$10
387f: fd 77 32     ld   (iy+$32),a
3882: fd 77 36     ld   (iy+$36),a
3885: fd 77 3a     ld   (iy+$3a),a
3888: fd 77 3e     ld   (iy+$3e),a
388b: c3 62 39     jp   $3962
388e: fd 77 12     ld   (iy+$12),a
3891: fd 77 16     ld   (iy+$16),a
3894: fd 77 1a     ld   (iy+$1a),a
3897: fd 77 1e     ld   (iy+$1e),a
389a: c6 10        add  a,$10
389c: fd 77 22     ld   (iy+$22),a
389f: fd 77 26     ld   (iy+$26),a
38a2: fd 77 2a     ld   (iy+$2a),a
38a5: fd 77 2e     ld   (iy+$2e),a
38a8: c6 10        add  a,$10
38aa: fd 77 32     ld   (iy+$32),a
38ad: fd 77 36     ld   (iy+$36),a
38b0: fd 77 3a     ld   (iy+$3a),a
38b3: fd 77 3e     ld   (iy+$3e),a
38b6: c3 62 39     jp   $3962
38b9: fd 75 02     ld   (iy+$02),l
38bc: fd 75 06     ld   (iy+$06),l
38bf: fd 75 0a     ld   (iy+$0a),l
38c2: fd 75 0e     ld   (iy+$0e),l
38c5: 3e 10        ld   a,$10
38c7: 85           add  a,l
38c8: da 32 39     jp   c,$3932
38cb: fd 77 12     ld   (iy+$12),a
38ce: fd 77 16     ld   (iy+$16),a
38d1: fd 77 1a     ld   (iy+$1a),a
38d4: fd 77 1e     ld   (iy+$1e),a
38d7: c6 10        add  a,$10
38d9: da 0f 39     jp   c,$390F
38dc: fd 77 22     ld   (iy+$22),a
38df: fd 77 26     ld   (iy+$26),a
38e2: fd 77 2a     ld   (iy+$2a),a
38e5: fd 77 2e     ld   (iy+$2e),a
38e8: c6 10        add  a,$10
38ea: da fc 38     jp   c,$38FC
38ed: fd 77 32     ld   (iy+$32),a
38f0: fd 77 36     ld   (iy+$36),a
38f3: fd 77 3a     ld   (iy+$3a),a
38f6: fd 77 3e     ld   (iy+$3e),a
38f9: c3 62 39     jp   $3962
38fc: fd 36 32 00  ld   (iy+$32),$00
3900: fd 36 36 00  ld   (iy+$36),$00
3904: fd 36 3a 00  ld   (iy+$3a),$00
3908: fd 36 3e 00  ld   (iy+$3e),$00
390c: c3 62 39     jp   $3962
390f: fd 36 22 00  ld   (iy+$22),$00
3913: fd 36 26 00  ld   (iy+$26),$00
3917: fd 36 2a 00  ld   (iy+$2a),$00
391b: fd 36 2e 00  ld   (iy+$2e),$00
391f: fd 36 32 00  ld   (iy+$32),$00
3923: fd 36 36 00  ld   (iy+$36),$00
3927: fd 36 3a 00  ld   (iy+$3a),$00
392b: fd 36 3e 00  ld   (iy+$3e),$00
392f: c3 62 39     jp   $3962
3932: fd 36 12 00  ld   (iy+$12),$00
3936: fd 36 16 00  ld   (iy+$16),$00
393a: fd 36 1a 00  ld   (iy+$1a),$00
393e: fd 36 1e 00  ld   (iy+$1e),$00
3942: fd 36 22 00  ld   (iy+$22),$00
3946: fd 36 26 00  ld   (iy+$26),$00
394a: fd 36 2a 00  ld   (iy+$2a),$00
394e: fd 36 2e 00  ld   (iy+$2e),$00
3952: fd 36 32 00  ld   (iy+$32),$00
3956: fd 36 36 00  ld   (iy+$36),$00
395a: fd 36 3a 00  ld   (iy+$3a),$00
395e: fd 36 3e 00  ld   (iy+$3e),$00
3962: 3a 00 f4     ld   a,($F400)
3965: fe 80        cp   $80
3967: c0           ret  nz
3968: 3a 03 e0     ld   a,($E003)
396b: 0f           rrca
396c: d0           ret  nc
396d: dd 7e 0c     ld   a,(ix+$0c)
3970: e6 01        and  $01
3972: 20 38        jr   nz,$39AC
3974: 3a 06 e9     ld   a,($E906)
3977: a7           and  a
3978: 20 32        jr   nz,$39AC
397a: 3a 40 f4     ld   a,($F440)
397d: fe 80        cp   $80
397f: 20 14        jr   nz,$3995
3981: fd 21 20 f4  ld   iy,$F420
3985: fd 46 2b     ld   b,(iy+$2b)
3988: 04           inc  b
3989: c5           push bc
398a: 11 20 00     ld   de,$0020
398d: fd 19        add  iy,de
398f: cd bf 39     call $39BF
3992: c1           pop  bc
3993: 10 f4        djnz $3989
3995: fd 21 80 fc  ld   iy,$FC80
3999: 06 09        ld   b,$09
399b: c5           push bc
399c: 11 20 00     ld   de,$0020
399f: fd 19        add  iy,de
39a1: fd 7e 00     ld   a,(iy+$00)
39a4: fe 80        cp   $80
39a6: cc cc 3a     call z,$3ACC
39a9: c1           pop  bc
39aa: 10 ef        djnz $399B
39ac: 3a 2f e0     ld   a,($E02F)
39af: a7           and  a
39b0: c0           ret  nz
39b1: dd 7e 0c     ld   a,(ix+$0c)
39b4: e6 02        and  $02
39b6: c0           ret  nz
39b7: 3a 05 e9     ld   a,($E905)
39ba: a7           and  a
39bb: cc b7 3b     call z,$3BB7
39be: c9           ret
39bf: 3a 02 f4     ld   a,($F402)
39c2: 5f           ld   e,a
39c3: 16 00        ld   d,$00
39c5: fd 66 01     ld   h,(iy+$01)
39c8: fd 6e 02     ld   l,(iy+$02)
39cb: 19           add  hl,de
39cc: 11 18 00     ld   de,$0018
39cf: a7           and  a
39d0: ed 52        sbc  hl,de
39d2: 16 00        ld   d,$00
39d4: dd 7e 20     ld   a,(ix+$20)
39d7: a7           and  a
39d8: f2 dc 39     jp   p,$39DC
39db: 15           dec  d
39dc: 5f           ld   e,a
39dd: a7           and  a
39de: ed 52        sbc  hl,de
39e0: dd 56 01     ld   d,(ix+$01)
39e3: dd 5e 02     ld   e,(ix+$02)
39e6: a7           and  a
39e7: ed 52        sbc  hl,de
39e9: 30 08        jr   nc,$39F3
39eb: eb           ex   de,hl
39ec: 21 00 00     ld   hl,$0000
39ef: a7           and  a
39f0: ed 52        sbc  hl,de
39f2: 23           inc  hl
39f3: eb           ex   de,hl
39f4: 26 00        ld   h,$00
39f6: 3a 4c f4     ld   a,($F44C)
39f9: 6f           ld   l,a
39fa: 06 00        ld   b,$00
39fc: dd 4e 22     ld   c,(ix+$22)
39ff: 09           add  hl,bc
3a00: a7           and  a
3a01: ed 52        sbc  hl,de
3a03: da 4e 3a     jp   c,$3A4E
3a06: fd 66 03     ld   h,(iy+$03)
3a09: fd 6e 04     ld   l,(iy+$04)
3a0c: 11 18 00     ld   de,$0018
3a0f: a7           and  a
3a10: ed 52        sbc  hl,de
3a12: 16 00        ld   d,$00
3a14: dd 7e 21     ld   a,(ix+$21)
3a17: a7           and  a
3a18: f2 1c 3a     jp   p,$3A1C
3a1b: 15           dec  d
3a1c: 5f           ld   e,a
3a1d: a7           and  a
3a1e: ed 52        sbc  hl,de
3a20: dd 56 03     ld   d,(ix+$03)
3a23: dd 5e 04     ld   e,(ix+$04)
3a26: a7           and  a
3a27: ed 52        sbc  hl,de
3a29: 30 08        jr   nc,$3A33
3a2b: eb           ex   de,hl
3a2c: 21 00 00     ld   hl,$0000
3a2f: a7           and  a
3a30: ed 52        sbc  hl,de
3a32: 23           inc  hl
3a33: eb           ex   de,hl
3a34: 26 00        ld   h,$00
3a36: 3a 4d f4     ld   a,($F44D)
3a39: 6f           ld   l,a
3a3a: 06 00        ld   b,$00
3a3c: dd 4e 23     ld   c,(ix+$23)
3a3f: 09           add  hl,bc
3a40: a7           and  a
3a41: ed 52        sbc  hl,de
3a43: da 4e 3a     jp   c,$3A4E
3a46: cd 9a 3c     call $3C9A
3a49: e1           pop  hl
3a4a: c1           pop  bc
3a4b: c3 95 39     jp   $3995
3a4e: 3a 02 f4     ld   a,($F402)
3a51: 5f           ld   e,a
3a52: 16 00        ld   d,$00
3a54: fd 66 01     ld   h,(iy+$01)
3a57: fd 6e 02     ld   l,(iy+$02)
3a5a: 19           add  hl,de
3a5b: 11 18 00     ld   de,$0018
3a5e: a7           and  a
3a5f: ed 52        sbc  hl,de
3a61: dd 56 01     ld   d,(ix+$01)
3a64: dd 5e 02     ld   e,(ix+$02)
3a67: a7           and  a
3a68: ed 52        sbc  hl,de
3a6a: 30 08        jr   nc,$3A74
3a6c: eb           ex   de,hl
3a6d: 21 00 00     ld   hl,$0000
3a70: a7           and  a
3a71: ed 52        sbc  hl,de
3a73: 23           inc  hl
3a74: eb           ex   de,hl
3a75: 26 00        ld   h,$00
3a77: 3a 4c f4     ld   a,($F44C)
3a7a: 6f           ld   l,a
3a7b: 06 00        ld   b,$00
3a7d: dd 4e 10     ld   c,(ix+$10)
3a80: 09           add  hl,bc
3a81: a7           and  a
3a82: ed 52        sbc  hl,de
3a84: d8           ret  c
3a85: fd 66 03     ld   h,(iy+$03)
3a88: fd 6e 04     ld   l,(iy+$04)
3a8b: 11 18 00     ld   de,$0018
3a8e: a7           and  a
3a8f: ed 52        sbc  hl,de
3a91: dd 56 03     ld   d,(ix+$03)
3a94: dd 5e 04     ld   e,(ix+$04)
3a97: a7           and  a
3a98: ed 52        sbc  hl,de
3a9a: 30 08        jr   nc,$3AA4
3a9c: eb           ex   de,hl
3a9d: 21 00 00     ld   hl,$0000
3aa0: a7           and  a
3aa1: ed 52        sbc  hl,de
3aa3: 23           inc  hl
3aa4: eb           ex   de,hl
3aa5: 26 00        ld   h,$00
3aa7: 3a 4d f4     ld   a,($F44D)
3aaa: 6f           ld   l,a
3aab: 06 00        ld   b,$00
3aad: dd 4e 11     ld   c,(ix+$11)
3ab0: 09           add  hl,bc
3ab1: a7           and  a
3ab2: ed 52        sbc  hl,de
3ab4: d8           ret  c
3ab5: 3e 01        ld   a,$01
3ab7: 32 4a f4     ld   ($F44A),a
3aba: 32 06 e9     ld   ($E906),a
3abd: 3e 0a        ld   a,$0A
3abf: 32 47 f4     ld   ($F447),a
3ac2: e1           pop  hl
3ac3: c1           pop  bc
3ac4: 3e 0b        ld   a,$0B
3ac6: cd e2 03     call $03E2
3ac9: c3 95 39     jp   $3995
3acc: fd 66 01     ld   h,(iy+$01)
3acf: fd 6e 02     ld   l,(iy+$02)
3ad2: 11 18 00     ld   de,$0018
3ad5: a7           and  a
3ad6: ed 52        sbc  hl,de
3ad8: 16 00        ld   d,$00
3ada: dd 7e 20     ld   a,(ix+$20)
3add: a7           and  a
3ade: f2 e2 3a     jp   p,$3AE2
3ae1: 15           dec  d
3ae2: 5f           ld   e,a
3ae3: a7           and  a
3ae4: ed 52        sbc  hl,de
3ae6: dd 56 01     ld   d,(ix+$01)
3ae9: dd 5e 02     ld   e,(ix+$02)
3aec: ed 52        sbc  hl,de
3aee: 30 08        jr   nc,$3AF8
3af0: eb           ex   de,hl
3af1: 21 00 00     ld   hl,$0000
3af4: a7           and  a
3af5: ed 52        sbc  hl,de
3af7: 23           inc  hl
3af8: eb           ex   de,hl
3af9: 26 00        ld   h,$00
3afb: fd 6e 10     ld   l,(iy+$10)
3afe: 06 00        ld   b,$00
3b00: dd 4e 22     ld   c,(ix+$22)
3b03: 09           add  hl,bc
3b04: a7           and  a
3b05: ed 52        sbc  hl,de
3b07: da 48 3b     jp   c,$3B48
3b0a: fd 66 03     ld   h,(iy+$03)
3b0d: fd 6e 04     ld   l,(iy+$04)
3b10: 11 18 00     ld   de,$0018
3b13: a7           and  a
3b14: ed 52        sbc  hl,de
3b16: 16 00        ld   d,$00
3b18: dd 7e 21     ld   a,(ix+$21)
3b1b: a7           and  a
3b1c: f2 20 3b     jp   p,$3B20
3b1f: 15           dec  d
3b20: 5f           ld   e,a
3b21: a7           and  a
3b22: ed 52        sbc  hl,de
3b24: dd 56 03     ld   d,(ix+$03)
3b27: dd 5e 04     ld   e,(ix+$04)
3b2a: ed 52        sbc  hl,de
3b2c: 30 08        jr   nc,$3B36
3b2e: eb           ex   de,hl
3b2f: 21 00 00     ld   hl,$0000
3b32: a7           and  a
3b33: ed 52        sbc  hl,de
3b35: 23           inc  hl
3b36: eb           ex   de,hl
3b37: 26 00        ld   h,$00
3b39: fd 6e 11     ld   l,(iy+$11)
3b3c: 06 00        ld   b,$00
3b3e: dd 4e 23     ld   c,(ix+$23)
3b41: 09           add  hl,bc
3b42: a7           and  a
3b43: ed 52        sbc  hl,de
3b45: d2 fb 3c     jp   nc,$3CFB
3b48: fd 66 01     ld   h,(iy+$01)
3b4b: fd 6e 02     ld   l,(iy+$02)
3b4e: 11 18 00     ld   de,$0018
3b51: a7           and  a
3b52: ed 52        sbc  hl,de
3b54: dd 56 01     ld   d,(ix+$01)
3b57: dd 5e 02     ld   e,(ix+$02)
3b5a: ed 52        sbc  hl,de
3b5c: 30 08        jr   nc,$3B66
3b5e: eb           ex   de,hl
3b5f: 21 00 00     ld   hl,$0000
3b62: a7           and  a
3b63: ed 52        sbc  hl,de
3b65: 23           inc  hl
3b66: eb           ex   de,hl
3b67: 26 00        ld   h,$00
3b69: fd 6e 10     ld   l,(iy+$10)
3b6c: 06 00        ld   b,$00
3b6e: dd 4e 10     ld   c,(ix+$10)
3b71: 09           add  hl,bc
3b72: a7           and  a
3b73: ed 52        sbc  hl,de
3b75: d8           ret  c
3b76: fd 66 03     ld   h,(iy+$03)
3b79: fd 6e 04     ld   l,(iy+$04)
3b7c: 11 18 00     ld   de,$0018
3b7f: a7           and  a
3b80: ed 52        sbc  hl,de
3b82: dd 56 03     ld   d,(ix+$03)
3b85: dd 5e 04     ld   e,(ix+$04)
3b88: a7           and  a
3b89: ed 52        sbc  hl,de
3b8b: 30 08        jr   nc,$3B95
3b8d: eb           ex   de,hl
3b8e: 21 00 00     ld   hl,$0000
3b91: a7           and  a
3b92: ed 52        sbc  hl,de
3b94: 23           inc  hl
3b95: eb           ex   de,hl
3b96: 26 00        ld   h,$00
3b98: fd 6e 11     ld   l,(iy+$11)
3b9b: 06 00        ld   b,$00
3b9d: dd 4e 11     ld   c,(ix+$11)
3ba0: 09           add  hl,bc
3ba1: a7           and  a
3ba2: ed 52        sbc  hl,de
3ba4: d8           ret  c
3ba5: fd 36 00 40  ld   (iy+$00),$40
3ba9: fd 36 0a 01  ld   (iy+$0a),$01
3bad: 21 8d a3     ld   hl,$A38D
3bb0: fd 75 1e     ld   (iy+$1e),l
3bb3: fd 74 1f     ld   (iy+$1f),h
3bb6: c9           ret
3bb7: 3a 00 f4     ld   a,($F400)
3bba: fe 80        cp   $80
3bbc: c0           ret  nz
3bbd: 3a 12 f4     ld   a,($F412)
3bc0: a7           and  a
3bc1: c2 cb 3b     jp   nz,$3BCB
3bc4: 3a 26 f4     ld   a,($F426)
3bc7: a7           and  a
3bc8: c2 2d 3c     jp   nz,$3C2D
3bcb: 3a 02 f4     ld   a,($F402)
3bce: 26 00        ld   h,$00
3bd0: 6f           ld   l,a
3bd1: 11 10 00     ld   de,$0010
3bd4: ed 52        sbc  hl,de
3bd6: dd 56 01     ld   d,(ix+$01)
3bd9: dd 5e 02     ld   e,(ix+$02)
3bdc: a7           and  a
3bdd: ed 52        sbc  hl,de
3bdf: 30 08        jr   nc,$3BE9
3be1: eb           ex   de,hl
3be2: 21 00 00     ld   hl,$0000
3be5: a7           and  a
3be6: ed 52        sbc  hl,de
3be8: 23           inc  hl
3be9: eb           ex   de,hl
3bea: 26 00        ld   h,$00
3bec: 3a 0b f4     ld   a,($F40B)
3bef: 6f           ld   l,a
3bf0: 06 00        ld   b,$00
3bf2: dd 4e 10     ld   c,(ix+$10)
3bf5: 09           add  hl,bc
3bf6: a7           and  a
3bf7: ed 52        sbc  hl,de
3bf9: d8           ret  c
3bfa: 3a 04 f4     ld   a,($F404)
3bfd: 26 00        ld   h,$00
3bff: 6f           ld   l,a
3c00: 11 10 00     ld   de,$0010
3c03: a7           and  a
3c04: ed 52        sbc  hl,de
3c06: dd 56 03     ld   d,(ix+$03)
3c09: dd 5e 04     ld   e,(ix+$04)
3c0c: a7           and  a
3c0d: ed 52        sbc  hl,de
3c0f: 30 08        jr   nc,$3C19
3c11: eb           ex   de,hl
3c12: 21 00 00     ld   hl,$0000
3c15: a7           and  a
3c16: ed 52        sbc  hl,de
3c18: 23           inc  hl
3c19: eb           ex   de,hl
3c1a: 26 00        ld   h,$00
3c1c: 3a 0c f4     ld   a,($F40C)
3c1f: 6f           ld   l,a
3c20: 06 00        ld   b,$00
3c22: dd 4e 11     ld   c,(ix+$11)
3c25: 09           add  hl,bc
3c26: a7           and  a
3c27: ed 52        sbc  hl,de
3c29: d8           ret  c
3c2a: c3 89 3c     jp   $3C89
3c2d: 3a 02 f4     ld   a,($F402)
3c30: 26 00        ld   h,$00
3c32: 6f           ld   l,a
3c33: 11 10 00     ld   de,$0010
3c36: a7           and  a
3c37: ed 52        sbc  hl,de
3c39: dd 56 01     ld   d,(ix+$01)
3c3c: dd 5e 02     ld   e,(ix+$02)
3c3f: a7           and  a
3c40: ed 52        sbc  hl,de
3c42: 30 08        jr   nc,$3C4C
3c44: eb           ex   de,hl
3c45: 21 00 00     ld   hl,$0000
3c48: a7           and  a
3c49: ed 52        sbc  hl,de
3c4b: 23           inc  hl
3c4c: eb           ex   de,hl
3c4d: 26 00        ld   h,$00
3c4f: 3a 0b f4     ld   a,($F40B)
3c52: 6f           ld   l,a
3c53: 06 00        ld   b,$00
3c55: 0e 03        ld   c,$03
3c57: 09           add  hl,bc
3c58: a7           and  a
3c59: ed 52        sbc  hl,de
3c5b: d8           ret  c
3c5c: 3a 04 f4     ld   a,($F404)
3c5f: 26 00        ld   h,$00
3c61: 6f           ld   l,a
3c62: 11 14 00     ld   de,$0014
3c65: 19           add  hl,de
3c66: dd 56 03     ld   d,(ix+$03)
3c69: dd 5e 04     ld   e,(ix+$04)
3c6c: a7           and  a
3c6d: ed 52        sbc  hl,de
3c6f: 30 08        jr   nc,$3C79
3c71: eb           ex   de,hl
3c72: 21 00 00     ld   hl,$0000
3c75: a7           and  a
3c76: ed 52        sbc  hl,de
3c78: 23           inc  hl
3c79: eb           ex   de,hl
3c7a: 26 00        ld   h,$00
3c7c: 3a 0c f4     ld   a,($F40C)
3c7f: 6f           ld   l,a
3c80: 06 00        ld   b,$00
3c82: 0e 06        ld   c,$06
3c84: 09           add  hl,bc
3c85: a7           and  a
3c86: ed 52        sbc  hl,de
3c88: d8           ret  c
3c89: dd 7e 0d     ld   a,(ix+$0d)
3c8c: a7           and  a
3c8d: c2 44 47     jp   nz,$4744
3c90: 3a 23 f4     ld   a,($F423)
3c93: a7           and  a
3c94: c2 42 2f     jp   nz,$2F42
3c97: c3 42 2f     jp   $2F42
3c9a: 3e 01        ld   a,$01
3c9c: 32 4a f4     ld   ($F44A),a
3c9f: 32 06 e9     ld   ($E906),a
3ca2: 3e 0a        ld   a,$0A
3ca4: 32 47 f4     ld   ($F447),a
3ca7: dd 7e 02     ld   a,(ix+$02)
3caa: c6 20        add  a,$20
3cac: dd 86 20     add  a,(ix+$20)
3caf: 32 27 fe     ld   ($FE27),a
3cb2: dd 7e 04     ld   a,(ix+$04)
3cb5: c6 20        add  a,$20
3cb7: dd 86 21     add  a,(ix+$21)
3cba: 32 26 fe     ld   ($FE26),a
3cbd: 3e b0        ld   a,$B0
3cbf: 32 24 fe     ld   ($FE24),a
3cc2: 3e 06        ld   a,$06
3cc4: 32 25 fe     ld   ($FE25),a
3cc7: 3a 0d f4     ld   a,($F40D)
3cca: 47           ld   b,a
3ccb: dd 7e 0e     ld   a,(ix+$0e)
3cce: 90           sub  b
3ccf: 28 06        jr   z,$3CD7
3cd1: 38 04        jr   c,$3CD7
3cd3: dd 77 0e     ld   (ix+$0e),a
3cd6: c9           ret
3cd7: dd 36 00 40  ld   (ix+$00),$40
3cdb: dd 36 0a 01  ld   (ix+$0a),$01
3cdf: dd 7e 0c     ld   a,(ix+$0c)
3ce2: f6 03        or   $03
3ce4: dd 77 0c     ld   (ix+$0c),a
3ce7: dd 66 1c     ld   h,(ix+$1c)
3cea: dd 6e 1d     ld   l,(ix+$1d)
3ced: dd 74 1e     ld   (ix+$1e),h
3cf0: dd 75 1f     ld   (ix+$1f),l
3cf3: 16 05        ld   d,$05
3cf5: dd 5e 17     ld   e,(ix+$17)
3cf8: c3 d0 03     jp   $03D0
3cfb: fd 36 00 40  ld   (iy+$00),$40
3cff: fd 36 0a 01  ld   (iy+$0a),$01
3d03: fd 66 1c     ld   h,(iy+$1c)
3d06: fd 6e 1d     ld   l,(iy+$1d)
3d09: fd 74 1e     ld   (iy+$1e),h
3d0c: fd 75 1f     ld   (iy+$1f),l
3d0f: 3a 0d f4     ld   a,($F40D)
3d12: cb 3f        srl  a
3d14: 20 02        jr   nz,$3D18
3d16: 3e 01        ld   a,$01
3d18: 47           ld   b,a
3d19: dd 7e 0e     ld   a,(ix+$0e)
3d1c: 90           sub  b
3d1d: 28 06        jr   z,$3D25
3d1f: 38 04        jr   c,$3D25
3d21: dd 77 0e     ld   (ix+$0e),a
3d24: c9           ret
3d25: dd 36 00 40  ld   (ix+$00),$40
3d29: dd 36 0a 01  ld   (ix+$0a),$01
3d2d: dd 7e 0c     ld   a,(ix+$0c)
3d30: f6 03        or   $03
3d32: dd 77 0c     ld   (ix+$0c),a
3d35: dd 66 1c     ld   h,(ix+$1c)
3d38: dd 6e 1d     ld   l,(ix+$1d)
3d3b: dd 74 1e     ld   (ix+$1e),h
3d3e: dd 75 1f     ld   (ix+$1f),l
3d41: 16 05        ld   d,$05
3d43: dd 5e 17     ld   e,(ix+$17)
3d46: c3 d0 03     jp   $03D0
3d49: 21 80 e1     ld   hl,$E180
3d4c: dd 5e 0b     ld   e,(ix+$0b)
3d4f: 16 00        ld   d,$00
3d51: 19           add  hl,de
3d52: 35           dec  (hl)
3d53: af           xor  a
3d54: dd 36 00 00  ld   (ix+$00),$00
3d58: fd 77 02     ld   (iy+$02),a
3d5b: fd 77 06     ld   (iy+$06),a
3d5e: fd 77 0a     ld   (iy+$0a),a
3d61: fd 77 0e     ld   (iy+$0e),a
3d64: fd 77 12     ld   (iy+$12),a
3d67: fd 77 16     ld   (iy+$16),a
3d6a: fd 77 1a     ld   (iy+$1a),a
3d6d: fd 77 1e     ld   (iy+$1e),a
3d70: fd 77 22     ld   (iy+$22),a
3d73: dd 6e 18     ld   l,(ix+$18)
3d76: dd 66 19     ld   h,(ix+$19)
3d79: 3e 01        ld   a,$01
3d7b: ae           xor  (hl)
3d7c: 77           ld   (hl),a
3d7d: dd 7e 0d     ld   a,(ix+$0d)
3d80: a7           and  a
3d81: c0           ret  nz
3d82: 3a 40 e9     ld   a,($E940)
3d85: a7           and  a
3d86: c8           ret  z
3d87: 3d           dec  a
3d88: 32 40 e9     ld   ($E940),a
3d8b: c9           ret
3d8c: dd 7e 13     ld   a,(ix+$13)
3d8f: cd 4b 03     call $034B
3d92: dd 66 1a     ld   h,(ix+$1a)
3d95: dd 6e 1b     ld   l,(ix+$1b)
3d98: e5           push hl
3d99: fd e1        pop  iy
3d9b: dd 35 0a     dec  (ix+$0a)
3d9e: c2 f6 3e     jp   nz,$3EF6
3da1: dd 6e 1e     ld   l,(ix+$1e)
3da4: dd 66 1f     ld   h,(ix+$1f)
3da7: 11 05 00     ld   de,$0005
3daa: 19           add  hl,de
3dab: dd 75 1e     ld   (ix+$1e),l
3dae: dd 74 1f     ld   (ix+$1f),h
3db1: 7e           ld   a,(hl)
3db2: a7           and  a
3db3: 28 09        jr   z,$3DBE
3db5: 3c           inc  a
3db6: 28 0c        jr   z,$3DC4
3db8: 3c           inc  a
3db9: 20 14        jr   nz,$3DCF
3dbb: c3 01 47     jp   $4701
3dbe: 23           inc  hl
3dbf: 5e           ld   e,(hl)
3dc0: 23           inc  hl
3dc1: 56           ld   d,(hl)
3dc2: eb           ex   de,hl
3dc3: e9           jp   (hl)
3dc4: 23           inc  hl
3dc5: 5e           ld   e,(hl)
3dc6: 23           inc  hl
3dc7: 56           ld   d,(hl)
3dc8: dd 73 1e     ld   (ix+$1e),e
3dcb: dd 72 1f     ld   (ix+$1f),d
3dce: eb           ex   de,hl
3dcf: 7e           ld   a,(hl)
3dd0: dd 77 0a     ld   (ix+$0a),a
3dd3: 23           inc  hl
3dd4: 23           inc  hl
3dd5: 7e           ld   a,(hl)
3dd6: dd 77 05     ld   (ix+$05),a
3dd9: e6 08        and  $08
3ddb: c2 62 3e     jp   nz,$3E62
3dde: 2b           dec  hl
3ddf: 7e           ld   a,(hl)
3de0: fd 77 00     ld   (iy+$00),a
3de3: 3c           inc  a
3de4: fd 77 04     ld   (iy+$04),a
3de7: 3c           inc  a
3de8: fd 77 08     ld   (iy+$08),a
3deb: 3c           inc  a
3dec: fd 77 0c     ld   (iy+$0c),a
3def: 3c           inc  a
3df0: fd 77 10     ld   (iy+$10),a
3df3: 3c           inc  a
3df4: fd 77 14     ld   (iy+$14),a
3df7: 3c           inc  a
3df8: fd 77 18     ld   (iy+$18),a
3dfb: 3c           inc  a
3dfc: fd 77 1c     ld   (iy+$1c),a
3dff: 3c           inc  a
3e00: fd 77 20     ld   (iy+$20),a
3e03: 3c           inc  a
3e04: fd 77 24     ld   (iy+$24),a
3e07: 3c           inc  a
3e08: fd 77 28     ld   (iy+$28),a
3e0b: 3c           inc  a
3e0c: fd 77 2c     ld   (iy+$2c),a
3e0f: 3c           inc  a
3e10: fd 77 30     ld   (iy+$30),a
3e13: 3c           inc  a
3e14: fd 77 34     ld   (iy+$34),a
3e17: 3c           inc  a
3e18: fd 77 38     ld   (iy+$38),a
3e1b: 3c           inc  a
3e1c: fd 77 3c     ld   (iy+$3c),a
3e1f: 3c           inc  a
3e20: fd 77 40     ld   (iy+$40),a
3e23: 3c           inc  a
3e24: fd 77 44     ld   (iy+$44),a
3e27: 3c           inc  a
3e28: fd 77 48     ld   (iy+$48),a
3e2b: 3c           inc  a
3e2c: fd 77 4c     ld   (iy+$4c),a
3e2f: 3c           inc  a
3e30: fd 77 50     ld   (iy+$50),a
3e33: 3c           inc  a
3e34: fd 77 54     ld   (iy+$54),a
3e37: 3c           inc  a
3e38: fd 77 58     ld   (iy+$58),a
3e3b: 3c           inc  a
3e3c: fd 77 5c     ld   (iy+$5c),a
3e3f: 3c           inc  a
3e40: fd 77 60     ld   (iy+$60),a
3e43: 3c           inc  a
3e44: fd 77 64     ld   (iy+$64),a
3e47: 3c           inc  a
3e48: fd 77 68     ld   (iy+$68),a
3e4b: 3c           inc  a
3e4c: fd 77 6c     ld   (iy+$6c),a
3e4f: 3c           inc  a
3e50: fd 77 70     ld   (iy+$70),a
3e53: 3c           inc  a
3e54: fd 77 74     ld   (iy+$74),a
3e57: 3c           inc  a
3e58: fd 77 78     ld   (iy+$78),a
3e5b: 3c           inc  a
3e5c: fd 77 7c     ld   (iy+$7c),a
3e5f: c3 e3 3e     jp   $3EE3
3e62: 2b           dec  hl
3e63: 7e           ld   a,(hl)
3e64: fd 77 1c     ld   (iy+$1c),a
3e67: 3c           inc  a
3e68: fd 77 18     ld   (iy+$18),a
3e6b: 3c           inc  a
3e6c: fd 77 14     ld   (iy+$14),a
3e6f: 3c           inc  a
3e70: fd 77 10     ld   (iy+$10),a
3e73: 3c           inc  a
3e74: fd 77 0c     ld   (iy+$0c),a
3e77: 3c           inc  a
3e78: fd 77 08     ld   (iy+$08),a
3e7b: 3c           inc  a
3e7c: fd 77 04     ld   (iy+$04),a
3e7f: 3c           inc  a
3e80: fd 77 00     ld   (iy+$00),a
3e83: 3c           inc  a
3e84: fd 77 3c     ld   (iy+$3c),a
3e87: 3c           inc  a
3e88: fd 77 38     ld   (iy+$38),a
3e8b: 3c           inc  a
3e8c: fd 77 34     ld   (iy+$34),a
3e8f: 3c           inc  a
3e90: fd 77 30     ld   (iy+$30),a
3e93: 3c           inc  a
3e94: fd 77 2c     ld   (iy+$2c),a
3e97: 3c           inc  a
3e98: fd 77 28     ld   (iy+$28),a
3e9b: 3c           inc  a
3e9c: fd 77 24     ld   (iy+$24),a
3e9f: 3c           inc  a
3ea0: fd 77 20     ld   (iy+$20),a
3ea3: 3c           inc  a
3ea4: fd 77 5c     ld   (iy+$5c),a
3ea7: 3c           inc  a
3ea8: fd 77 58     ld   (iy+$58),a
3eab: 3c           inc  a
3eac: fd 77 54     ld   (iy+$54),a
3eaf: 3c           inc  a
3eb0: fd 77 50     ld   (iy+$50),a
3eb3: 3c           inc  a
3eb4: fd 77 4c     ld   (iy+$4c),a
3eb7: 3c           inc  a
3eb8: fd 77 48     ld   (iy+$48),a
3ebb: 3c           inc  a
3ebc: fd 77 44     ld   (iy+$44),a
3ebf: 3c           inc  a
3ec0: fd 77 40     ld   (iy+$40),a
3ec3: 3c           inc  a
3ec4: fd 77 7c     ld   (iy+$7c),a
3ec7: 3c           inc  a
3ec8: fd 77 78     ld   (iy+$78),a
3ecb: 3c           inc  a
3ecc: fd 77 74     ld   (iy+$74),a
3ecf: 3c           inc  a
3ed0: fd 77 70     ld   (iy+$70),a
3ed3: 3c           inc  a
3ed4: fd 77 6c     ld   (iy+$6c),a
3ed7: 3c           inc  a
3ed8: fd 77 68     ld   (iy+$68),a
3edb: 3c           inc  a
3edc: fd 77 64     ld   (iy+$64),a
3edf: 3c           inc  a
3ee0: fd 77 60     ld   (iy+$60),a
3ee3: 23           inc  hl
3ee4: 23           inc  hl
3ee5: 7e           ld   a,(hl)
3ee6: fe 80        cp   $80
3ee8: 28 0c        jr   z,$3EF6
3eea: dd 77 06     ld   (ix+$06),a
3eed: 23           inc  hl
3eee: 7e           ld   a,(hl)
3eef: fe 80        cp   $80
3ef1: 28 03        jr   z,$3EF6
3ef3: dd 77 07     ld   (ix+$07),a
3ef6: dd 7e 24     ld   a,(ix+$24)
3ef9: b7           or   a
3efa: 28 28        jr   z,$3F24
3efc: dd 66 01     ld   h,(ix+$01)
3eff: dd 6e 02     ld   l,(ix+$02)
3f02: e5           push hl
3f03: 11 00 00     ld   de,$0000
3f06: dd 7e 14     ld   a,(ix+$14)
3f09: b7           or   a
3f0a: 28 03        jr   z,$3F0F
3f0c: 11 80 00     ld   de,$0080
3f0f: 19           add  hl,de
3f10: 7c           ld   a,h
3f11: e1           pop  hl
3f12: b7           or   a
3f13: 28 0f        jr   z,$3F24
3f15: 11 00 00     ld   de,$0000
3f18: fe 01        cp   $01
3f1a: 28 03        jr   z,$3F1F
3f1c: 11 80 00     ld   de,$0080
3f1f: 19           add  hl,de
3f20: 7c           ld   a,h
3f21: b7           or   a
3f22: 20 08        jr   nz,$3F2C
3f24: dd 7e 0c     ld   a,(ix+$0c)
3f27: e6 08        and  $08
3f29: c4 0a 08     call nz,$080A
3f2c: 16 00        ld   d,$00
3f2e: dd 7e 06     ld   a,(ix+$06)
3f31: a7           and  a
3f32: f2 36 3f     jp   p,$3F36
3f35: 15           dec  d
3f36: 5f           ld   e,a
3f37: dd 66 01     ld   h,(ix+$01)
3f3a: dd 6e 02     ld   l,(ix+$02)
3f3d: 19           add  hl,de
3f3e: dd 74 01     ld   (ix+$01),h
3f41: dd 75 02     ld   (ix+$02),l
3f44: 7c           ld   a,h
3f45: a7           and  a
3f46: 28 02        jr   z,$3F4A
3f48: 3e 10        ld   a,$10
3f4a: dd b6 05     or   (ix+$05)
3f4d: fd 77 01     ld   (iy+$01),a
3f50: fd 77 21     ld   (iy+$21),a
3f53: fd 77 41     ld   (iy+$41),a
3f56: fd 77 61     ld   (iy+$61),a
3f59: fd 75 03     ld   (iy+$03),l
3f5c: fd 75 23     ld   (iy+$23),l
3f5f: fd 75 43     ld   (iy+$43),l
3f62: fd 75 63     ld   (iy+$63),l
3f65: 3e 10        ld   a,$10
3f67: 85           add  a,l
3f68: fd 77 07     ld   (iy+$07),a
3f6b: fd 77 27     ld   (iy+$27),a
3f6e: fd 77 47     ld   (iy+$47),a
3f71: fd 77 67     ld   (iy+$67),a
3f74: 7c           ld   a,h
3f75: ce 00        adc  a,$00
3f77: e6 01        and  $01
3f79: 28 02        jr   z,$3F7D
3f7b: 3e 10        ld   a,$10
3f7d: dd b6 05     or   (ix+$05)
3f80: fd 77 05     ld   (iy+$05),a
3f83: fd 77 25     ld   (iy+$25),a
3f86: fd 77 45     ld   (iy+$45),a
3f89: fd 77 65     ld   (iy+$65),a
3f8c: 3e 20        ld   a,$20
3f8e: 85           add  a,l
3f8f: fd 77 0b     ld   (iy+$0b),a
3f92: fd 77 2b     ld   (iy+$2b),a
3f95: fd 77 4b     ld   (iy+$4b),a
3f98: fd 77 6b     ld   (iy+$6b),a
3f9b: 7c           ld   a,h
3f9c: ce 00        adc  a,$00
3f9e: e6 01        and  $01
3fa0: 28 02        jr   z,$3FA4
3fa2: 3e 10        ld   a,$10
3fa4: dd b6 05     or   (ix+$05)
3fa7: fd 77 09     ld   (iy+$09),a
3faa: fd 77 29     ld   (iy+$29),a
3fad: fd 77 49     ld   (iy+$49),a
3fb0: fd 77 69     ld   (iy+$69),a
3fb3: 3e 30        ld   a,$30
3fb5: 85           add  a,l
3fb6: fd 77 0f     ld   (iy+$0f),a
3fb9: fd 77 2f     ld   (iy+$2f),a
3fbc: fd 77 4f     ld   (iy+$4f),a
3fbf: fd 77 6f     ld   (iy+$6f),a
3fc2: 7c           ld   a,h
3fc3: ce 00        adc  a,$00
3fc5: e6 01        and  $01
3fc7: 28 02        jr   z,$3FCB
3fc9: 3e 10        ld   a,$10
3fcb: dd b6 05     or   (ix+$05)
3fce: fd 77 0d     ld   (iy+$0d),a
3fd1: fd 77 2d     ld   (iy+$2d),a
3fd4: fd 77 4d     ld   (iy+$4d),a
3fd7: fd 77 6d     ld   (iy+$6d),a
3fda: 3e 40        ld   a,$40
3fdc: 85           add  a,l
3fdd: fd 77 13     ld   (iy+$13),a
3fe0: fd 77 33     ld   (iy+$33),a
3fe3: fd 77 53     ld   (iy+$53),a
3fe6: fd 77 73     ld   (iy+$73),a
3fe9: 7c           ld   a,h
3fea: ce 00        adc  a,$00
3fec: e6 01        and  $01
3fee: 28 02        jr   z,$3FF2
3ff0: 3e 10        ld   a,$10
3ff2: dd b6 05     or   (ix+$05)
3ff5: fd 77 11     ld   (iy+$11),a
3ff8: fd 77 31     ld   (iy+$31),a
3ffb: fd 77 51     ld   (iy+$51),a
3ffe: fd 77 71     ld   (iy+$71),a
4001: 3e 50        ld   a,$50
4003: 85           add  a,l
4004: fd 77 17     ld   (iy+$17),a
4007: fd 77 37     ld   (iy+$37),a
400a: fd 77 57     ld   (iy+$57),a
400d: fd 77 77     ld   (iy+$77),a
4010: 7c           ld   a,h
4011: ce 00        adc  a,$00
4013: e6 01        and  $01
4015: 28 02        jr   z,$4019
4017: 3e 10        ld   a,$10
4019: dd b6 05     or   (ix+$05)
401c: fd 77 15     ld   (iy+$15),a
401f: fd 77 35     ld   (iy+$35),a
4022: fd 77 55     ld   (iy+$55),a
4025: fd 77 75     ld   (iy+$75),a
4028: 3e 60        ld   a,$60
402a: 85           add  a,l
402b: fd 77 1b     ld   (iy+$1b),a
402e: fd 77 3b     ld   (iy+$3b),a
4031: fd 77 5b     ld   (iy+$5b),a
4034: fd 77 7b     ld   (iy+$7b),a
4037: 7c           ld   a,h
4038: ce 00        adc  a,$00
403a: e6 01        and  $01
403c: 28 02        jr   z,$4040
403e: 3e 10        ld   a,$10
4040: dd b6 05     or   (ix+$05)
4043: fd 77 19     ld   (iy+$19),a
4046: fd 77 39     ld   (iy+$39),a
4049: fd 77 59     ld   (iy+$59),a
404c: fd 77 79     ld   (iy+$79),a
404f: 3e 70        ld   a,$70
4051: 85           add  a,l
4052: fd 77 1f     ld   (iy+$1f),a
4055: fd 77 3f     ld   (iy+$3f),a
4058: fd 77 5f     ld   (iy+$5f),a
405b: fd 77 7f     ld   (iy+$7f),a
405e: 7c           ld   a,h
405f: ce 00        adc  a,$00
4061: e6 01        and  $01
4063: 28 02        jr   z,$4067
4065: 3e 10        ld   a,$10
4067: dd b6 05     or   (ix+$05)
406a: fd 77 1d     ld   (iy+$1d),a
406d: fd 77 3d     ld   (iy+$3d),a
4070: fd 77 5d     ld   (iy+$5d),a
4073: fd 77 7d     ld   (iy+$7d),a
4076: 16 00        ld   d,$00
4078: dd 7e 07     ld   a,(ix+$07)
407b: a7           and  a
407c: f2 80 40     jp   p,$4080
407f: 15           dec  d
4080: 5f           ld   e,a
4081: dd 66 03     ld   h,(ix+$03)
4084: dd 6e 04     ld   l,(ix+$04)
4087: 19           add  hl,de
4088: dd 74 03     ld   (ix+$03),h
408b: dd 75 04     ld   (ix+$04),l
408e: 7c           ld   a,h
408f: a7           and  a
4090: ca c5 41     jp   z,$41C5
4093: fd 36 02 00  ld   (iy+$02),$00
4097: fd 36 06 00  ld   (iy+$06),$00
409b: fd 36 0a 00  ld   (iy+$0a),$00
409f: fd 36 0e 00  ld   (iy+$0e),$00
40a3: fd 36 12 00  ld   (iy+$12),$00
40a7: fd 36 16 00  ld   (iy+$16),$00
40ab: fd 36 1a 00  ld   (iy+$1a),$00
40af: fd 36 1e 00  ld   (iy+$1e),$00
40b3: 3e 10        ld   a,$10
40b5: 85           add  a,l
40b6: da 76 41     jp   c,$4176
40b9: fd 36 22 00  ld   (iy+$22),$00
40bd: fd 36 26 00  ld   (iy+$26),$00
40c1: fd 36 2a 00  ld   (iy+$2a),$00
40c5: fd 36 2e 00  ld   (iy+$2e),$00
40c9: fd 36 32 00  ld   (iy+$32),$00
40cd: fd 36 36 00  ld   (iy+$36),$00
40d1: fd 36 3a 00  ld   (iy+$3a),$00
40d5: fd 36 3e 00  ld   (iy+$3e),$00
40d9: c6 10        add  a,$10
40db: da 41 41     jp   c,$4141
40de: fd 36 42 00  ld   (iy+$42),$00
40e2: fd 36 46 00  ld   (iy+$46),$00
40e6: fd 36 4a 00  ld   (iy+$4a),$00
40ea: fd 36 4e 00  ld   (iy+$4e),$00
40ee: fd 36 52 00  ld   (iy+$52),$00
40f2: fd 36 56 00  ld   (iy+$56),$00
40f6: fd 36 5a 00  ld   (iy+$5a),$00
40fa: fd 36 5e 00  ld   (iy+$5e),$00
40fe: c6 10        add  a,$10
4100: da 26 41     jp   c,$4126
4103: fd 36 62 00  ld   (iy+$62),$00
4107: fd 36 66 00  ld   (iy+$66),$00
410b: fd 36 6a 00  ld   (iy+$6a),$00
410f: fd 36 6e 00  ld   (iy+$6e),$00
4113: fd 36 72 00  ld   (iy+$72),$00
4117: fd 36 76 00  ld   (iy+$76),$00
411b: fd 36 7a 00  ld   (iy+$7a),$00
411f: fd 36 7e 00  ld   (iy+$7e),$00
4123: c3 fe 42     jp   $42FE
4126: fd 77 62     ld   (iy+$62),a
4129: fd 77 66     ld   (iy+$66),a
412c: fd 77 6a     ld   (iy+$6a),a
412f: fd 77 6e     ld   (iy+$6e),a
4132: fd 77 72     ld   (iy+$72),a
4135: fd 77 76     ld   (iy+$76),a
4138: fd 77 7a     ld   (iy+$7a),a
413b: fd 77 7e     ld   (iy+$7e),a
413e: c3 fe 42     jp   $42FE
4141: fd 77 42     ld   (iy+$42),a
4144: fd 77 46     ld   (iy+$46),a
4147: fd 77 4a     ld   (iy+$4a),a
414a: fd 77 4e     ld   (iy+$4e),a
414d: fd 77 52     ld   (iy+$52),a
4150: fd 77 56     ld   (iy+$56),a
4153: fd 77 5a     ld   (iy+$5a),a
4156: fd 77 5e     ld   (iy+$5e),a
4159: c6 10        add  a,$10
415b: fd 77 62     ld   (iy+$62),a
415e: fd 77 66     ld   (iy+$66),a
4161: fd 77 6a     ld   (iy+$6a),a
4164: fd 77 6e     ld   (iy+$6e),a
4167: fd 77 72     ld   (iy+$72),a
416a: fd 77 76     ld   (iy+$76),a
416d: fd 77 7a     ld   (iy+$7a),a
4170: fd 77 7e     ld   (iy+$7e),a
4173: c3 fe 42     jp   $42FE
4176: fd 77 22     ld   (iy+$22),a
4179: fd 77 26     ld   (iy+$26),a
417c: fd 77 2a     ld   (iy+$2a),a
417f: fd 77 2e     ld   (iy+$2e),a
4182: fd 77 32     ld   (iy+$32),a
4185: fd 77 36     ld   (iy+$36),a
4188: fd 77 3a     ld   (iy+$3a),a
418b: fd 77 3e     ld   (iy+$3e),a
418e: c6 10        add  a,$10
4190: fd 77 42     ld   (iy+$42),a
4193: fd 77 46     ld   (iy+$46),a
4196: fd 77 4a     ld   (iy+$4a),a
4199: fd 77 4e     ld   (iy+$4e),a
419c: fd 77 52     ld   (iy+$52),a
419f: fd 77 56     ld   (iy+$56),a
41a2: fd 77 5a     ld   (iy+$5a),a
41a5: fd 77 5e     ld   (iy+$5e),a
41a8: c6 10        add  a,$10
41aa: fd 77 62     ld   (iy+$62),a
41ad: fd 77 66     ld   (iy+$66),a
41b0: fd 77 6a     ld   (iy+$6a),a
41b3: fd 77 6e     ld   (iy+$6e),a
41b6: fd 77 72     ld   (iy+$72),a
41b9: fd 77 76     ld   (iy+$76),a
41bc: fd 77 7a     ld   (iy+$7a),a
41bf: fd 77 7e     ld   (iy+$7e),a
41c2: c3 fe 42     jp   $42FE
41c5: fd 75 02     ld   (iy+$02),l
41c8: fd 75 06     ld   (iy+$06),l
41cb: fd 75 0a     ld   (iy+$0a),l
41ce: fd 75 0e     ld   (iy+$0e),l
41d1: fd 75 12     ld   (iy+$12),l
41d4: fd 75 16     ld   (iy+$16),l
41d7: fd 75 1a     ld   (iy+$1a),l
41da: fd 75 1e     ld   (iy+$1e),l
41dd: 3e 10        ld   a,$10
41df: 85           add  a,l
41e0: da 9e 42     jp   c,$429E
41e3: fd 77 22     ld   (iy+$22),a
41e6: fd 77 26     ld   (iy+$26),a
41e9: fd 77 2a     ld   (iy+$2a),a
41ec: fd 77 2e     ld   (iy+$2e),a
41ef: fd 77 32     ld   (iy+$32),a
41f2: fd 77 36     ld   (iy+$36),a
41f5: fd 77 3a     ld   (iy+$3a),a
41f8: fd 77 3e     ld   (iy+$3e),a
41fb: c6 10        add  a,$10
41fd: da 5b 42     jp   c,$425B
4200: fd 77 42     ld   (iy+$42),a
4203: fd 77 46     ld   (iy+$46),a
4206: fd 77 4a     ld   (iy+$4a),a
4209: fd 77 4e     ld   (iy+$4e),a
420c: fd 77 52     ld   (iy+$52),a
420f: fd 77 56     ld   (iy+$56),a
4212: fd 77 5a     ld   (iy+$5a),a
4215: fd 77 5e     ld   (iy+$5e),a
4218: c6 10        add  a,$10
421a: da 38 42     jp   c,$4238
421d: fd 77 62     ld   (iy+$62),a
4220: fd 77 66     ld   (iy+$66),a
4223: fd 77 6a     ld   (iy+$6a),a
4226: fd 77 6e     ld   (iy+$6e),a
4229: fd 77 72     ld   (iy+$72),a
422c: fd 77 76     ld   (iy+$76),a
422f: fd 77 7a     ld   (iy+$7a),a
4232: fd 77 7e     ld   (iy+$7e),a
4235: c3 fe 42     jp   $42FE
4238: fd 36 62 00  ld   (iy+$62),$00
423c: fd 36 66 00  ld   (iy+$66),$00
4240: fd 36 6a 00  ld   (iy+$6a),$00
4244: fd 36 6e 00  ld   (iy+$6e),$00
4248: fd 36 72 00  ld   (iy+$72),$00
424c: fd 36 76 00  ld   (iy+$76),$00
4250: fd 36 7a 00  ld   (iy+$7a),$00
4254: fd 36 7e 00  ld   (iy+$7e),$00
4258: c3 fe 42     jp   $42FE
425b: fd 36 42 00  ld   (iy+$42),$00
425f: fd 36 46 00  ld   (iy+$46),$00
4263: fd 36 4a 00  ld   (iy+$4a),$00
4267: fd 36 4e 00  ld   (iy+$4e),$00
426b: fd 36 52 00  ld   (iy+$52),$00
426f: fd 36 56 00  ld   (iy+$56),$00
4273: fd 36 5a 00  ld   (iy+$5a),$00
4277: fd 36 5e 00  ld   (iy+$5e),$00
427b: fd 36 62 00  ld   (iy+$62),$00
427f: fd 36 66 00  ld   (iy+$66),$00
4283: fd 36 6a 00  ld   (iy+$6a),$00
4287: fd 36 6e 00  ld   (iy+$6e),$00
428b: fd 36 72 00  ld   (iy+$72),$00
428f: fd 36 76 00  ld   (iy+$76),$00
4293: fd 36 7a 00  ld   (iy+$7a),$00
4297: fd 36 7e 00  ld   (iy+$7e),$00
429b: c3 fe 42     jp   $42FE
429e: fd 36 22 00  ld   (iy+$22),$00
42a2: fd 36 26 00  ld   (iy+$26),$00
42a6: fd 36 2a 00  ld   (iy+$2a),$00
42aa: fd 36 2e 00  ld   (iy+$2e),$00
42ae: fd 36 32 00  ld   (iy+$32),$00
42b2: fd 36 36 00  ld   (iy+$36),$00
42b6: fd 36 3a 00  ld   (iy+$3a),$00
42ba: fd 36 3e 00  ld   (iy+$3e),$00
42be: fd 36 42 00  ld   (iy+$42),$00
42c2: fd 36 46 00  ld   (iy+$46),$00
42c6: fd 36 4a 00  ld   (iy+$4a),$00
42ca: fd 36 4e 00  ld   (iy+$4e),$00
42ce: fd 36 52 00  ld   (iy+$52),$00
42d2: fd 36 56 00  ld   (iy+$56),$00
42d6: fd 36 5a 00  ld   (iy+$5a),$00
42da: fd 36 5e 00  ld   (iy+$5e),$00
42de: fd 36 62 00  ld   (iy+$62),$00
42e2: fd 36 66 00  ld   (iy+$66),$00
42e6: fd 36 6a 00  ld   (iy+$6a),$00
42ea: fd 36 6e 00  ld   (iy+$6e),$00
42ee: fd 36 72 00  ld   (iy+$72),$00
42f2: fd 36 76 00  ld   (iy+$76),$00
42f6: fd 36 7a 00  ld   (iy+$7a),$00
42fa: fd 36 7e 00  ld   (iy+$7e),$00
42fe: 3a 00 f4     ld   a,($F400)
4301: fe 80        cp   $80
4303: c0           ret  nz
4304: 3a 03 e0     ld   a,($E003)
4307: 0f           rrca
4308: d0           ret  nc
4309: dd 7e 0c     ld   a,(ix+$0c)
430c: e6 01        and  $01
430e: 20 38        jr   nz,$4348
4310: 3a 06 e9     ld   a,($E906)
4313: a7           and  a
4314: 20 32        jr   nz,$4348
4316: 3a 40 f4     ld   a,($F440)
4319: fe 80        cp   $80
431b: 20 14        jr   nz,$4331
431d: fd 21 20 f4  ld   iy,$F420
4321: fd 46 2b     ld   b,(iy+$2b)
4324: 04           inc  b
4325: c5           push bc
4326: 11 20 00     ld   de,$0020
4329: fd 19        add  iy,de
432b: cd 5b 43     call $435B
432e: c1           pop  bc
432f: 10 f4        djnz $4325
4331: fd 21 80 fc  ld   iy,$FC80
4335: 06 09        ld   b,$09
4337: c5           push bc
4338: 11 20 00     ld   de,$0020
433b: fd 19        add  iy,de
433d: fd 7e 00     ld   a,(iy+$00)
4340: fe 80        cp   $80
4342: cc 63 44     call z,$4463
4345: c1           pop  bc
4346: 10 ef        djnz $4337
4348: 3a 2f e0     ld   a,($E02F)
434b: a7           and  a
434c: c0           ret  nz
434d: dd 7e 0c     ld   a,(ix+$0c)
4350: e6 02        and  $02
4352: c0           ret  nz
4353: 3a 05 e9     ld   a,($E905)
4356: a7           and  a
4357: cc 50 45     call z,$4550
435a: c9           ret
435b: 3a 02 f4     ld   a,($F402)
435e: 5f           ld   e,a
435f: 16 00        ld   d,$00
4361: fd 66 01     ld   h,(iy+$01)
4364: fd 6e 02     ld   l,(iy+$02)
4367: 19           add  hl,de
4368: 11 38 00     ld   de,$0038
436b: a7           and  a
436c: ed 52        sbc  hl,de
436e: 16 00        ld   d,$00
4370: dd 7e 20     ld   a,(ix+$20)
4373: a7           and  a
4374: f2 78 43     jp   p,$4378
4377: 15           dec  d
4378: 5f           ld   e,a
4379: a7           and  a
437a: ed 52        sbc  hl,de
437c: dd 56 01     ld   d,(ix+$01)
437f: dd 5e 02     ld   e,(ix+$02)
4382: a7           and  a
4383: ed 52        sbc  hl,de
4385: 30 08        jr   nc,$438F
4387: eb           ex   de,hl
4388: 21 00 00     ld   hl,$0000
438b: a7           and  a
438c: ed 52        sbc  hl,de
438e: 23           inc  hl
438f: eb           ex   de,hl
4390: 26 00        ld   h,$00
4392: 3a 4c f4     ld   a,($F44C)
4395: 6f           ld   l,a
4396: 06 00        ld   b,$00
4398: dd 4e 22     ld   c,(ix+$22)
439b: 09           add  hl,bc
439c: a7           and  a
439d: ed 52        sbc  hl,de
439f: da ea 43     jp   c,$43EA
43a2: fd 66 03     ld   h,(iy+$03)
43a5: fd 6e 04     ld   l,(iy+$04)
43a8: 11 18 00     ld   de,$0018
43ab: a7           and  a
43ac: ed 52        sbc  hl,de
43ae: 16 00        ld   d,$00
43b0: dd 7e 21     ld   a,(ix+$21)
43b3: a7           and  a
43b4: f2 b8 43     jp   p,$43B8
43b7: 15           dec  d
43b8: 5f           ld   e,a
43b9: a7           and  a
43ba: ed 52        sbc  hl,de
43bc: dd 56 03     ld   d,(ix+$03)
43bf: dd 5e 04     ld   e,(ix+$04)
43c2: a7           and  a
43c3: ed 52        sbc  hl,de
43c5: 30 08        jr   nc,$43CF
43c7: eb           ex   de,hl
43c8: 21 00 00     ld   hl,$0000
43cb: a7           and  a
43cc: ed 52        sbc  hl,de
43ce: 23           inc  hl
43cf: eb           ex   de,hl
43d0: 26 00        ld   h,$00
43d2: 3a 4d f4     ld   a,($F44D)
43d5: 6f           ld   l,a
43d6: 06 00        ld   b,$00
43d8: dd 4e 23     ld   c,(ix+$23)
43db: 09           add  hl,bc
43dc: a7           and  a
43dd: ed 52        sbc  hl,de
43df: da ea 43     jp   c,$43EA
43e2: cd 35 46     call $4635
43e5: e1           pop  hl
43e6: c1           pop  bc
43e7: c3 31 43     jp   $4331
43ea: 3a 02 f4     ld   a,($F402)
43ed: 5f           ld   e,a
43ee: 16 00        ld   d,$00
43f0: fd 66 01     ld   h,(iy+$01)
43f3: fd 6e 02     ld   l,(iy+$02)
43f6: 19           add  hl,de
43f7: 11 38 00     ld   de,$0038
43fa: a7           and  a
43fb: ed 52        sbc  hl,de
43fd: dd 56 01     ld   d,(ix+$01)
4400: dd 5e 02     ld   e,(ix+$02)
4403: a7           and  a
4404: ed 52        sbc  hl,de
4406: 30 08        jr   nc,$4410
4408: eb           ex   de,hl
4409: 21 00 00     ld   hl,$0000
440c: a7           and  a
440d: ed 52        sbc  hl,de
440f: 23           inc  hl
4410: eb           ex   de,hl
4411: 26 00        ld   h,$00
4413: 3a 4c f4     ld   a,($F44C)
4416: 6f           ld   l,a
4417: 06 00        ld   b,$00
4419: dd 4e 10     ld   c,(ix+$10)
441c: 09           add  hl,bc
441d: a7           and  a
441e: ed 52        sbc  hl,de
4420: d8           ret  c
4421: fd 66 03     ld   h,(iy+$03)
4424: fd 6e 04     ld   l,(iy+$04)
4427: 11 18 00     ld   de,$0018
442a: a7           and  a
442b: ed 52        sbc  hl,de
442d: dd 56 03     ld   d,(ix+$03)
4430: dd 5e 04     ld   e,(ix+$04)
4433: a7           and  a
4434: ed 52        sbc  hl,de
4436: 30 08        jr   nc,$4440
4438: eb           ex   de,hl
4439: 21 00 00     ld   hl,$0000
443c: a7           and  a
443d: ed 52        sbc  hl,de
443f: 23           inc  hl
4440: eb           ex   de,hl
4441: 26 00        ld   h,$00
4443: 3a 4d f4     ld   a,($F44D)
4446: 6f           ld   l,a
4447: 06 00        ld   b,$00
4449: dd 4e 11     ld   c,(ix+$11)
444c: 09           add  hl,bc
444d: a7           and  a
444e: ed 52        sbc  hl,de
4450: d8           ret  c
4451: 3e 01        ld   a,$01
4453: 32 4a f4     ld   ($F44A),a
4456: 32 06 e9     ld   ($E906),a
4459: 3e 0d        ld   a,$0D
445b: 32 47 f4     ld   ($F447),a
445e: e1           pop  hl
445f: c1           pop  bc
4460: c3 31 43     jp   $4331
4463: fd 66 01     ld   h,(iy+$01)
4466: fd 6e 02     ld   l,(iy+$02)
4469: 11 38 00     ld   de,$0038
446c: a7           and  a
446d: ed 52        sbc  hl,de
446f: 16 00        ld   d,$00
4471: dd 7e 20     ld   a,(ix+$20)
4474: a7           and  a
4475: f2 79 44     jp   p,$4479
4478: 15           dec  d
4479: 5f           ld   e,a
447a: a7           and  a
447b: ed 52        sbc  hl,de
447d: dd 56 01     ld   d,(ix+$01)
4480: dd 5e 02     ld   e,(ix+$02)
4483: a7           and  a
4484: ed 52        sbc  hl,de
4486: 30 08        jr   nc,$4490
4488: eb           ex   de,hl
4489: 21 00 00     ld   hl,$0000
448c: a7           and  a
448d: ed 52        sbc  hl,de
448f: 23           inc  hl
4490: eb           ex   de,hl
4491: 26 00        ld   h,$00
4493: fd 6e 10     ld   l,(iy+$10)
4496: 06 00        ld   b,$00
4498: dd 4e 22     ld   c,(ix+$22)
449b: 09           add  hl,bc
449c: a7           and  a
449d: ed 52        sbc  hl,de
449f: da e0 44     jp   c,$44E0
44a2: fd 66 03     ld   h,(iy+$03)
44a5: fd 6e 04     ld   l,(iy+$04)
44a8: 11 18 00     ld   de,$0018
44ab: a7           and  a
44ac: ed 52        sbc  hl,de
44ae: 16 00        ld   d,$00
44b0: dd 7e 21     ld   a,(ix+$21)
44b3: a7           and  a
44b4: f2 b8 44     jp   p,$44B8
44b7: 15           dec  d
44b8: 5f           ld   e,a
44b9: a7           and  a
44ba: ed 52        sbc  hl,de
44bc: dd 56 03     ld   d,(ix+$03)
44bf: dd 5e 04     ld   e,(ix+$04)
44c2: ed 52        sbc  hl,de
44c4: 30 08        jr   nc,$44CE
44c6: eb           ex   de,hl
44c7: 21 00 00     ld   hl,$0000
44ca: a7           and  a
44cb: ed 52        sbc  hl,de
44cd: 23           inc  hl
44ce: eb           ex   de,hl
44cf: 26 00        ld   h,$00
44d1: fd 6e 11     ld   l,(iy+$11)
44d4: 06 00        ld   b,$00
44d6: dd 4e 23     ld   c,(ix+$23)
44d9: 09           add  hl,bc
44da: a7           and  a
44db: ed 52        sbc  hl,de
44dd: d2 b3 46     jp   nc,$46B3
44e0: fd 66 01     ld   h,(iy+$01)
44e3: fd 6e 02     ld   l,(iy+$02)
44e6: 11 38 00     ld   de,$0038
44e9: a7           and  a
44ea: ed 52        sbc  hl,de
44ec: dd 56 01     ld   d,(ix+$01)
44ef: dd 5e 02     ld   e,(ix+$02)
44f2: a7           and  a
44f3: ed 52        sbc  hl,de
44f5: 30 08        jr   nc,$44FF
44f7: eb           ex   de,hl
44f8: 21 00 00     ld   hl,$0000
44fb: a7           and  a
44fc: ed 52        sbc  hl,de
44fe: 23           inc  hl
44ff: eb           ex   de,hl
4500: 26 00        ld   h,$00
4502: fd 6e 10     ld   l,(iy+$10)
4505: 06 00        ld   b,$00
4507: dd 4e 10     ld   c,(ix+$10)
450a: 09           add  hl,bc
450b: a7           and  a
450c: ed 52        sbc  hl,de
450e: d8           ret  c
450f: fd 66 03     ld   h,(iy+$03)
4512: fd 6e 04     ld   l,(iy+$04)
4515: 11 18 00     ld   de,$0018
4518: a7           and  a
4519: ed 52        sbc  hl,de
451b: dd 56 03     ld   d,(ix+$03)
451e: dd 5e 04     ld   e,(ix+$04)
4521: a7           and  a
4522: ed 52        sbc  hl,de
4524: 30 08        jr   nc,$452E
4526: eb           ex   de,hl
4527: 21 00 00     ld   hl,$0000
452a: a7           and  a
452b: ed 52        sbc  hl,de
452d: 23           inc  hl
452e: eb           ex   de,hl
452f: 26 00        ld   h,$00
4531: fd 6e 11     ld   l,(iy+$11)
4534: 06 00        ld   b,$00
4536: dd 4e 11     ld   c,(ix+$11)
4539: 09           add  hl,bc
453a: a7           and  a
453b: ed 52        sbc  hl,de
453d: d8           ret  c
453e: fd 36 00 40  ld   (iy+$00),$40
4542: fd 36 0a 01  ld   (iy+$0a),$01
4546: 21 8d a3     ld   hl,$A38D
4549: fd 75 1e     ld   (iy+$1e),l
454c: fd 74 1f     ld   (iy+$1f),h
454f: c9           ret
4550: 3a 00 f4     ld   a,($F400)
4553: fe 80        cp   $80
4555: c0           ret  nz
4556: 3a 12 f4     ld   a,($F412)
4559: a7           and  a
455a: c2 64 45     jp   nz,$4564
455d: 3a 26 f4     ld   a,($F426)
4560: a7           and  a
4561: c2 c7 45     jp   nz,$45C7
4564: 3a 02 f4     ld   a,($F402)
4567: 26 00        ld   h,$00
4569: 6f           ld   l,a
456a: 11 30 00     ld   de,$0030
456d: a7           and  a
456e: ed 52        sbc  hl,de
4570: dd 56 01     ld   d,(ix+$01)
4573: dd 5e 02     ld   e,(ix+$02)
4576: a7           and  a
4577: ed 52        sbc  hl,de
4579: 30 08        jr   nc,$4583
457b: eb           ex   de,hl
457c: 21 00 00     ld   hl,$0000
457f: a7           and  a
4580: ed 52        sbc  hl,de
4582: 23           inc  hl
4583: eb           ex   de,hl
4584: 26 00        ld   h,$00
4586: 3a 0b f4     ld   a,($F40B)
4589: 6f           ld   l,a
458a: 06 00        ld   b,$00
458c: dd 4e 10     ld   c,(ix+$10)
458f: 09           add  hl,bc
4590: a7           and  a
4591: ed 52        sbc  hl,de
4593: d8           ret  c
4594: 3a 04 f4     ld   a,($F404)
4597: 26 00        ld   h,$00
4599: 6f           ld   l,a
459a: 11 10 00     ld   de,$0010
459d: a7           and  a
459e: ed 52        sbc  hl,de
45a0: dd 56 03     ld   d,(ix+$03)
45a3: dd 5e 04     ld   e,(ix+$04)
45a6: a7           and  a
45a7: ed 52        sbc  hl,de
45a9: 30 08        jr   nc,$45B3
45ab: eb           ex   de,hl
45ac: 21 00 00     ld   hl,$0000
45af: a7           and  a
45b0: ed 52        sbc  hl,de
45b2: 23           inc  hl
45b3: eb           ex   de,hl
45b4: 26 00        ld   h,$00
45b6: 3a 0c f4     ld   a,($F40C)
45b9: 6f           ld   l,a
45ba: 06 00        ld   b,$00
45bc: dd 4e 11     ld   c,(ix+$11)
45bf: 09           add  hl,bc
45c0: a7           and  a
45c1: ed 52        sbc  hl,de
45c3: d8           ret  c
45c4: c3 24 46     jp   $4624
45c7: 26 00        ld   h,$00
45c9: 3a 02 f4     ld   a,($F402)
45cc: 6f           ld   l,a
45cd: 11 30 00     ld   de,$0030
45d0: a7           and  a
45d1: ed 52        sbc  hl,de
45d3: dd 56 01     ld   d,(ix+$01)
45d6: dd 5e 02     ld   e,(ix+$02)
45d9: a7           and  a
45da: ed 52        sbc  hl,de
45dc: 30 08        jr   nc,$45E6
45de: eb           ex   de,hl
45df: 21 00 00     ld   hl,$0000
45e2: a7           and  a
45e3: ed 52        sbc  hl,de
45e5: 23           inc  hl
45e6: eb           ex   de,hl
45e7: 26 00        ld   h,$00
45e9: 3a 0b f4     ld   a,($F40B)
45ec: 6f           ld   l,a
45ed: 06 00        ld   b,$00
45ef: 0e 03        ld   c,$03
45f1: 09           add  hl,bc
45f2: a7           and  a
45f3: ed 52        sbc  hl,de
45f5: d8           ret  c
45f6: 26 00        ld   h,$00
45f8: 3a 04 f4     ld   a,($F404)
45fb: 6f           ld   l,a
45fc: 16 00        ld   d,$00
45fe: 1e 1a        ld   e,$1A
4600: 19           add  hl,de
4601: dd 56 03     ld   d,(ix+$03)
4604: dd 5e 04     ld   e,(ix+$04)
4607: a7           and  a
4608: ed 52        sbc  hl,de
460a: 30 08        jr   nc,$4614
460c: eb           ex   de,hl
460d: 21 00 00     ld   hl,$0000
4610: a7           and  a
4611: ed 52        sbc  hl,de
4613: 23           inc  hl
4614: eb           ex   de,hl
4615: 26 00        ld   h,$00
4617: 3a 0c f4     ld   a,($F40C)
461a: 6f           ld   l,a
461b: 06 00        ld   b,$00
461d: 0e 03        ld   c,$03
461f: 09           add  hl,bc
4620: a7           and  a
4621: ed 52        sbc  hl,de
4623: d8           ret  c
4624: dd 7e 0d     ld   a,(ix+$0d)
4627: a7           and  a
4628: c2 44 47     jp   nz,$4744
462b: 3a 23 f4     ld   a,($F423)
462e: a7           and  a
462f: c2 42 2f     jp   nz,$2F42
4632: c3 42 2f     jp   $2F42
4635: 3e 01        ld   a,$01
4637: 32 4a f4     ld   ($F44A),a
463a: 32 06 e9     ld   ($E906),a
463d: 3e 0a        ld   a,$0A
463f: 32 47 f4     ld   ($F447),a
4642: 06 00        ld   b,$00
4644: dd 66 01     ld   h,(ix+$01)
4647: dd 6e 02     ld   l,(ix+$02)
464a: 11 38 00     ld   de,$0038
464d: 19           add  hl,de
464e: dd 5e 20     ld   e,(ix+$20)
4651: 19           add  hl,de
4652: 7c           ld   a,h
4653: a7           and  a
4654: 28 0f        jr   z,$4665
4656: 7d           ld   a,l
4657: fe f0        cp   $F0
4659: 30 08        jr   nc,$4663
465b: 3e f0        ld   a,$F0
465d: 32 26 fe     ld   ($FE26),a
4660: c3 7f 46     jp   $467F
4663: 06 10        ld   b,$10
4665: 7d           ld   a,l
4666: 32 27 fe     ld   ($FE27),a
4669: dd 7e 04     ld   a,(ix+$04)
466c: c6 20        add  a,$20
466e: dd 86 21     add  a,(ix+$21)
4671: 32 26 fe     ld   ($FE26),a
4674: 3e b0        ld   a,$B0
4676: 32 24 fe     ld   ($FE24),a
4679: 3e 06        ld   a,$06
467b: b0           or   b
467c: 32 25 fe     ld   ($FE25),a
467f: 3a 0d f4     ld   a,($F40D)
4682: 47           ld   b,a
4683: dd 7e 0e     ld   a,(ix+$0e)
4686: 90           sub  b
4687: 28 06        jr   z,$468F
4689: 38 04        jr   c,$468F
468b: dd 77 0e     ld   (ix+$0e),a
468e: c9           ret
468f: dd 36 00 40  ld   (ix+$00),$40
4693: dd 36 0a 01  ld   (ix+$0a),$01
4697: dd 7e 0c     ld   a,(ix+$0c)
469a: f6 03        or   $03
469c: dd 77 0c     ld   (ix+$0c),a
469f: dd 66 1c     ld   h,(ix+$1c)
46a2: dd 6e 1d     ld   l,(ix+$1d)
46a5: dd 74 1e     ld   (ix+$1e),h
46a8: dd 75 1f     ld   (ix+$1f),l
46ab: 16 05        ld   d,$05
46ad: dd 5e 17     ld   e,(ix+$17)
46b0: c3 d0 03     jp   $03D0
46b3: fd 36 00 40  ld   (iy+$00),$40
46b7: fd 36 0a 01  ld   (iy+$0a),$01
46bb: fd 66 1c     ld   h,(iy+$1c)
46be: fd 6e 1d     ld   l,(iy+$1d)
46c1: fd 74 1e     ld   (iy+$1e),h
46c4: fd 75 1f     ld   (iy+$1f),l
46c7: 3a 0d f4     ld   a,($F40D)
46ca: cb 3f        srl  a
46cc: 20 02        jr   nz,$46D0
46ce: 3e 01        ld   a,$01
46d0: 47           ld   b,a
46d1: dd 7e 0e     ld   a,(ix+$0e)
46d4: 90           sub  b
46d5: 28 06        jr   z,$46DD
46d7: 38 04        jr   c,$46DD
46d9: dd 77 0e     ld   (ix+$0e),a
46dc: c9           ret
46dd: dd 36 00 40  ld   (ix+$00),$40
46e1: dd 36 0a 01  ld   (ix+$0a),$01
46e5: dd 7e 0c     ld   a,(ix+$0c)
46e8: f6 03        or   $03
46ea: dd 77 0c     ld   (ix+$0c),a
46ed: dd 66 1c     ld   h,(ix+$1c)
46f0: dd 6e 1d     ld   l,(ix+$1d)
46f3: dd 74 1e     ld   (ix+$1e),h
46f6: dd 75 1f     ld   (ix+$1f),l
46f9: 16 05        ld   d,$05
46fb: dd 5e 17     ld   e,(ix+$17)
46fe: c3 d0 03     jp   $03D0
4701: 21 80 e1     ld   hl,$E180
4704: dd 5e 0b     ld   e,(ix+$0b)
4707: 16 00        ld   d,$00
4709: 19           add  hl,de
470a: 35           dec  (hl)
470b: af           xor  a
470c: dd 36 00 00  ld   (ix+$00),$00
4710: fd 77 02     ld   (iy+$02),a
4713: fd 77 06     ld   (iy+$06),a
4716: fd 77 0a     ld   (iy+$0a),a
4719: fd 77 0e     ld   (iy+$0e),a
471c: fd 77 12     ld   (iy+$12),a
471f: fd 77 16     ld   (iy+$16),a
4722: fd 77 1a     ld   (iy+$1a),a
4725: fd 77 1e     ld   (iy+$1e),a
4728: fd 77 22     ld   (iy+$22),a
472b: dd 6e 18     ld   l,(ix+$18)
472e: dd 66 19     ld   h,(ix+$19)
4731: 3e 01        ld   a,$01
4733: ae           xor  (hl)
4734: 77           ld   (hl),a
4735: dd 7e 0d     ld   a,(ix+$0d)
4738: a7           and  a
4739: c0           ret  nz
473a: 3a 40 e9     ld   a,($E940)
473d: a7           and  a
473e: c8           ret  z
473f: 3d           dec  a
4740: 32 40 e9     ld   ($E940),a
4743: c9           ret
4744: dd 7e 0d     ld   a,(ix+$0d)
4747: f6 80        or   $80
4749: ee 80        xor  $80
474b: 21 51 47     ld   hl,$4751
474e: c3 08 04     jp   $0408
4751: bb           cp   e
4752: 47           ld   b,a
4753: bb           cp   e
4754: 47           ld   b,a
4755: 97           sub  a
4756: 4b           ld   c,e
4757: 98           sbc  a,b
4758: 4b           ld   c,e
4759: cf           rst  $08
475a: 4b           ld   c,e
475b: 09           add  hl,bc
475c: 4c           ld   c,h
475d: 43           ld   b,e
475e: 4c           ld   c,h
475f: 7d           ld   a,l
4760: 4c           ld   c,h
4761: b7           or   a
4762: 4c           ld   c,h
4763: f1           pop  af
4764: 4c           ld   c,h
4765: 2b           dec  hl
4766: 4d           ld   c,l
4767: 61           ld   h,c
4768: 4d           ld   c,l
4769: bb           cp   e
476a: 47           ld   b,a
476b: bb           cp   e
476c: 47           ld   b,a
476d: bb           cp   e
476e: 47           ld   b,a
476f: bb           cp   e
4770: 47           ld   b,a
4771: b9           cp   c
4772: 49           ld   c,c
4773: 37           scf
4774: 4a           ld   c,d
4775: 8f           adc  a,a
4776: 4a           ld   c,d
4777: e7           rst  $20
4778: 4a           ld   c,d
4779: 3f           ccf
477a: 4b           ld   c,e
477b: e3           ex   (sp),hl
477c: 49           ld   c,c
477d: 9e           sbc  a,(hl)
477e: 4d           ld   c,l
477f: b8           cp   b
4780: 4d           ld   c,l
4781: e2 4d 23     jp   po,$234D
4784: 4e           ld   c,(hl)
4785: 35           dec  (hl)
4786: 4e           ld   c,(hl)
4787: 6f           ld   l,a
4788: 4e           ld   c,(hl)
4789: dd 4e 18     ld   c,(ix+$18)
478c: 4f           ld   c,a
478d: 54           ld   d,h
478e: 4f           ld   c,a
478f: 58           ld   e,b
4790: 4f           ld   c,a
4791: a6           and  (hl)
4792: 4e           ld   c,(hl)
4793: 5c           ld   e,h
4794: 4f           ld   c,a
4795: 8c           adc  a,h
4796: 4f           ld   c,a
4797: e5           push hl
4798: 47           ld   b,a
4799: a0           and  b
479a: 48           ld   c,b
479b: bc           cp   h
479c: 47           ld   b,a
479d: 1c           inc  e
479e: 48           ld   c,b
479f: f2 47 4e     jp   p,$4E47
47a2: 49           ld   c,c
47a3: f7           rst  $30
47a4: 48           ld   c,b
47a5: 47           ld   b,a
47a6: 48           ld   c,b
47a7: 72           ld   (hl),d
47a8: 48           ld   c,b
47a9: 95           sub  l
47aa: 49           ld   c,c
47ab: 95           sub  l
47ac: 49           ld   c,c
47ad: 95           sub  l
47ae: 49           ld   c,c
47af: 95           sub  l
47b0: 49           ld   c,c
47b1: 95           sub  l
47b2: 49           ld   c,c
47b3: 95           sub  l
47b4: 49           ld   c,c
47b5: 95           sub  l
47b6: 49           ld   c,c
47b7: 95           sub  l
47b8: 49           ld   c,c
47b9: cc 47 c9     call z,$C947
47bc: 21 f7 ab     ld   hl,$ABF7
47bf: dd 75 1e     ld   (ix+$1e),l
47c2: dd 74 1f     ld   (ix+$1f),h
47c5: dd 36 0a 01  ld   (ix+$0a),$01
47c9: c3 4e 35     jp   $354E
47cc: dd 36 00 40  ld   (ix+$00),$40
47d0: 3e 0b        ld   a,$0B
47d2: dd 77 0c     ld   (ix+$0c),a
47d5: dd 36 0a 01  ld   (ix+$0a),$01
47d9: 21 17 b0     ld   hl,$B017
47dc: dd 75 1e     ld   (ix+$1e),l
47df: dd 74 1f     ld   (ix+$1f),h
47e2: c3 e8 31     jp   $31E8
47e5: 3e 01        ld   a,$01
47e7: 32 08 e9     ld   ($E908),a
47ea: 3e 15        ld   a,$15
47ec: cd e2 03     call $03E2
47ef: c3 1c 48     jp   $481C
47f2: 3e 40        ld   a,$40
47f4: 32 00 f4     ld   ($F400),a
47f7: 3e 01        ld   a,$01
47f9: 32 1e f4     ld   ($F41E),a
47fc: af           xor  a
47fd: 32 d6 ff     ld   ($FFD6),a
4800: 32 da ff     ld   ($FFDA),a
4803: 32 de ff     ld   ($FFDE),a
4806: 32 e2 ff     ld   ($FFE2),a
4809: 32 e6 ff     ld   ($FFE6),a
480c: 32 ea ff     ld   ($FFEA),a
480f: 3e 1f        ld   a,$1F
4811: cd e2 03     call $03E2
4814: 3a ad f3     ld   a,($F3AD)
4817: a7           and  a
4818: c4 09 7a     call nz,$7A09
481b: c9           ret
481c: 21 19 e9     ld   hl,$E919
481f: 7e           ld   a,(hl)
4820: a7           and  a
4821: c2 4e 35     jp   nz,$354E
4824: 21 b0 f3     ld   hl,$F3B0
4827: 7e           ld   a,(hl)
4828: a7           and  a
4829: 28 0c        jr   z,$4837
482b: 35           dec  (hl)
482c: 3e 1e        ld   a,$1E
482e: 32 19 e9     ld   ($E919),a
4831: cd fc 4f     call $4FFC
4834: c3 4e 35     jp   $354E
4837: 3e 26        ld   a,$26
4839: 32 15 e9     ld   ($E915),a
483c: 3e 3c        ld   a,$3C
483e: 32 19 e9     ld   ($E919),a
4841: cd fb 26     call $26FB
4844: c3 4e 35     jp   $354E
4847: 21 19 e9     ld   hl,$E919
484a: 7e           ld   a,(hl)
484b: a7           and  a
484c: c2 e8 31     jp   nz,$31E8
484f: 21 b0 f3     ld   hl,$F3B0
4852: 7e           ld   a,(hl)
4853: a7           and  a
4854: 28 e1        jr   z,$4837
4856: 35           dec  (hl)
4857: 3e 1e        ld   a,$1E
4859: 32 19 e9     ld   ($E919),a
485c: cd fc 4f     call $4FFC
485f: c3 e8 31     jp   $31E8
4862: 3e 26        ld   a,$26
4864: 32 15 e9     ld   ($E915),a
4867: 3e 3c        ld   a,$3C
4869: 32 19 e9     ld   ($E919),a
486c: cd fb 26     call $26FB
486f: c3 e8 31     jp   $31E8
4872: 21 19 e9     ld   hl,$E919
4875: 7e           ld   a,(hl)
4876: a7           and  a
4877: c2 e8 31     jp   nz,$31E8
487a: 21 b0 f3     ld   hl,$F3B0
487d: 7e           ld   a,(hl)
487e: a7           and  a
487f: 28 0c        jr   z,$488D
4881: 35           dec  (hl)
4882: 3e 1e        ld   a,$1E
4884: 32 19 e9     ld   ($E919),a
4887: cd fc 4f     call $4FFC
488a: c3 e8 31     jp   $31E8
488d: 3a 28 e0     ld   a,($E028)
4890: ee 01        xor  $01
4892: 32 28 e0     ld   ($E028),a
4895: 3e 3c        ld   a,$3C
4897: 32 19 e9     ld   ($E919),a
489a: cd fb 26     call $26FB
489d: c3 e8 31     jp   $31E8
48a0: fd e5        push iy
48a2: dd e5        push ix
48a4: cd 3b 04     call $043B
48a7: c3 df 48     jp   $48DF
48aa: 21 b3 ba     ld   hl,$BAB3
48ad: 01 30 00     ld   bc,$0030
48b0: ed b0        ldir
48b2: fd e5        push iy
48b4: e1           pop  hl
48b5: dd 74 1a     ld   (ix+$1a),h
48b8: dd 75 1b     ld   (ix+$1b),l
48bb: 2a 01 f4     ld   hl,($F401)
48be: dd 75 01     ld   (ix+$01),l
48c1: dd 74 02     ld   (ix+$02),h
48c4: 2a 03 f4     ld   hl,($F403)
48c7: dd 75 03     ld   (ix+$03),l
48ca: dd 74 04     ld   (ix+$04),h
48cd: dd e1        pop  ix
48cf: fd e1        pop  iy
48d1: 21 0d be     ld   hl,$BE0D
48d4: dd 75 1e     ld   (ix+$1e),l
48d7: dd 74 1f     ld   (ix+$1f),h
48da: dd 36 0a 01  ld   (ix+$0a),$01
48de: c9           ret
48df: dd e1        pop  ix
48e1: fd e1        pop  iy
48e3: dd 6e 1e     ld   l,(ix+$1e)
48e6: dd 66 1f     ld   h,(ix+$1f)
48e9: 23           inc  hl
48ea: 23           inc  hl
48eb: 23           inc  hl
48ec: dd 75 1e     ld   (ix+$1e),l
48ef: dd 74 1f     ld   (ix+$1f),h
48f2: dd 36 0a 01  ld   (ix+$0a),$01
48f6: c9           ret
48f7: fd e5        push iy
48f9: dd e5        push ix
48fb: cd 8f 04     call $048F
48fe: c3 36 49     jp   $4936
4901: 21 f6 9d     ld   hl,$9DF6
4904: 01 30 00     ld   bc,$0030
4907: ed b0        ldir
4909: fd e5        push iy
490b: e1           pop  hl
490c: dd 74 1a     ld   (ix+$1a),h
490f: dd 75 1b     ld   (ix+$1b),l
4912: 2a 01 f4     ld   hl,($F401)
4915: dd 75 01     ld   (ix+$01),l
4918: dd 74 02     ld   (ix+$02),h
491b: 2a 03 f4     ld   hl,($F403)
491e: dd 75 03     ld   (ix+$03),l
4921: dd 74 04     ld   (ix+$04),h
4924: dd e1        pop  ix
4926: fd e1        pop  iy
4928: 21 8e a0     ld   hl,$A08E
492b: dd 75 1e     ld   (ix+$1e),l
492e: dd 74 1f     ld   (ix+$1f),h
4931: dd 36 0a 01  ld   (ix+$0a),$01
4935: c9           ret
4936: dd e1        pop  ix
4938: fd e1        pop  iy
493a: dd 6e 1e     ld   l,(ix+$1e)
493d: dd 66 1f     ld   h,(ix+$1f)
4940: 23           inc  hl
4941: 23           inc  hl
4942: 23           inc  hl
4943: dd 75 1e     ld   (ix+$1e),l
4946: dd 74 1f     ld   (ix+$1f),h
4949: dd 36 0a 01  ld   (ix+$0a),$01
494d: c9           ret
494e: fd e5        push iy
4950: dd e5        push ix
4952: cd 3b 04     call $043B
4955: c3 83 49     jp   $4983
4958: 21 d9 a2     ld   hl,$A2D9
495b: 01 30 00     ld   bc,$0030
495e: ed b0        ldir
4960: fd e5        push iy
4962: e1           pop  hl
4963: dd 74 1a     ld   (ix+$1a),h
4966: dd 75 1b     ld   (ix+$1b),l
4969: dd e5        push ix
496b: fd e1        pop  iy
496d: dd e1        pop  ix
496f: 2a 01 f4     ld   hl,($F401)
4972: fd 75 01     ld   (iy+$01),l
4975: fd 74 02     ld   (iy+$02),h
4978: 2a 03 f4     ld   hl,($F403)
497b: fd 75 03     ld   (iy+$03),l
497e: fd 74 04     ld   (iy+$04),h
4981: 18 02        jr   $4985
4983: dd e1        pop  ix
4985: fd e1        pop  iy
4987: 21 a8 ac     ld   hl,$ACA8
498a: dd 75 1e     ld   (ix+$1e),l
498d: dd 74 1f     ld   (ix+$1f),h
4990: dd 36 0a 01  ld   (ix+$0a),$01
4994: c9           ret
4995: 3a 12 f4     ld   a,($F412)
4998: 47           ld   b,a
4999: 3a 18 f4     ld   a,($F418)
499c: 4f           ld   c,a
499d: 3a 16 f4     ld   a,($F416)
49a0: b0           or   b
49a1: b1           or   c
49a2: c0           ret  nz
49a3: 3e 40        ld   a,$40
49a5: cd e2 03     call $03E2
49a8: dd 36 0a 01  ld   (ix+$0a),$01
49ac: dd 66 1c     ld   h,(ix+$1c)
49af: dd 6e 1d     ld   l,(ix+$1d)
49b2: dd 74 1e     ld   (ix+$1e),h
49b5: dd 75 1f     ld   (ix+$1f),l
49b8: c9           ret
49b9: 21 ab f3     ld   hl,$F3AB
49bc: 7e           ld   a,(hl)
49bd: a7           and  a
49be: c8           ret  z
49bf: 35           dec  (hl)
49c0: dd 36 0c 0b  ld   (ix+$0c),$0B
49c4: dd 36 0a 01  ld   (ix+$0a),$01
49c8: dd 66 1c     ld   h,(ix+$1c)
49cb: dd 6e 1d     ld   l,(ix+$1d)
49ce: dd 74 1e     ld   (ix+$1e),h
49d1: dd 75 1f     ld   (ix+$1f),l
49d4: dd 6e 18     ld   l,(ix+$18)
49d7: dd 66 19     ld   h,(ix+$19)
49da: 23           inc  hl
49db: 36 01        ld   (hl),$01
49dd: 23           inc  hl
49de: 36 01        ld   (hl),$01
49e0: c3 0e 50     jp   $500E
49e3: dd 6e 18     ld   l,(ix+$18)
49e6: dd 66 19     ld   h,(ix+$19)
49e9: 23           inc  hl
49ea: 7e           ld   a,(hl)
49eb: a7           and  a
49ec: 20 22        jr   nz,$4A10
49ee: 3a ab f3     ld   a,($F3AB)
49f1: a7           and  a
49f2: c8           ret  z
49f3: 3d           dec  a
49f4: 32 ab f3     ld   ($F3AB),a
49f7: 36 01        ld   (hl),$01
49f9: dd 36 0c 0b  ld   (ix+$0c),$0B
49fd: dd 36 0a 01  ld   (ix+$0a),$01
4a01: dd 66 1c     ld   h,(ix+$1c)
4a04: dd 6e 1d     ld   l,(ix+$1d)
4a07: dd 74 1e     ld   (ix+$1e),h
4a0a: dd 75 1f     ld   (ix+$1f),l
4a0d: c3 0e 50     jp   $500E
4a10: 23           inc  hl
4a11: 36 01        ld   (hl),$01
4a13: dd 36 0c 0b  ld   (ix+$0c),$0B
4a17: dd 36 0a 01  ld   (ix+$0a),$01
4a1b: dd 66 1c     ld   h,(ix+$1c)
4a1e: dd 6e 1d     ld   l,(ix+$1d)
4a21: dd 74 1e     ld   (ix+$1e),h
4a24: dd 75 1f     ld   (ix+$1f),l
4a27: 3e 05        ld   a,$05
4a29: cd e2 03     call $03E2
4a2c: 3a b6 f3     ld   a,($F3B6)
4a2f: 32 0e f4     ld   ($F40E),a
4a32: af           xor  a
4a33: 32 21 f4     ld   ($F421),a
4a36: c9           ret
4a37: dd 6e 18     ld   l,(ix+$18)
4a3a: dd 66 19     ld   h,(ix+$19)
4a3d: 23           inc  hl
4a3e: 7e           ld   a,(hl)
4a3f: a7           and  a
4a40: 20 22        jr   nz,$4A64
4a42: 3a ab f3     ld   a,($F3AB)
4a45: a7           and  a
4a46: c8           ret  z
4a47: 3d           dec  a
4a48: 32 ab f3     ld   ($F3AB),a
4a4b: 36 01        ld   (hl),$01
4a4d: dd 36 0c 0b  ld   (ix+$0c),$0B
4a51: dd 36 0a 01  ld   (ix+$0a),$01
4a55: dd 66 1c     ld   h,(ix+$1c)
4a58: dd 6e 1d     ld   l,(ix+$1d)
4a5b: dd 74 1e     ld   (ix+$1e),h
4a5e: dd 75 1f     ld   (ix+$1f),l
4a61: c3 0e 50     jp   $500E
4a64: 23           inc  hl
4a65: 36 01        ld   (hl),$01
4a67: dd 36 0c 0b  ld   (ix+$0c),$0B
4a6b: dd 36 0a 01  ld   (ix+$0a),$01
4a6f: dd 66 1c     ld   h,(ix+$1c)
4a72: dd 6e 1d     ld   l,(ix+$1d)
4a75: dd 74 1e     ld   (ix+$1e),h
4a78: dd 75 1f     ld   (ix+$1f),l
4a7b: 3e 06        ld   a,$06
4a7d: cd e2 03     call $03E2
4a80: 2a a7 f3     ld   hl,($F3A7)
4a83: 11 32 00     ld   de,$0032
4a86: 19           add  hl,de
4a87: 22 a7 f3     ld   ($F3A7),hl
4a8a: 3e 14        ld   a,$14
4a8c: c3 af 4f     jp   $4FAF
4a8f: dd 6e 18     ld   l,(ix+$18)
4a92: dd 66 19     ld   h,(ix+$19)
4a95: 23           inc  hl
4a96: 7e           ld   a,(hl)
4a97: a7           and  a
4a98: 20 22        jr   nz,$4ABC
4a9a: 3a ab f3     ld   a,($F3AB)
4a9d: a7           and  a
4a9e: c8           ret  z
4a9f: 3d           dec  a
4aa0: 32 ab f3     ld   ($F3AB),a
4aa3: 36 01        ld   (hl),$01
4aa5: dd 36 0c 0b  ld   (ix+$0c),$0B
4aa9: dd 36 0a 01  ld   (ix+$0a),$01
4aad: dd 66 1c     ld   h,(ix+$1c)
4ab0: dd 6e 1d     ld   l,(ix+$1d)
4ab3: dd 74 1e     ld   (ix+$1e),h
4ab6: dd 75 1f     ld   (ix+$1f),l
4ab9: c3 0e 50     jp   $500E
4abc: 23           inc  hl
4abd: 36 01        ld   (hl),$01
4abf: dd 36 0c 0b  ld   (ix+$0c),$0B
4ac3: dd 36 0a 01  ld   (ix+$0a),$01
4ac7: dd 66 1c     ld   h,(ix+$1c)
4aca: dd 6e 1d     ld   l,(ix+$1d)
4acd: dd 74 1e     ld   (ix+$1e),h
4ad0: dd 75 1f     ld   (ix+$1f),l
4ad3: 3e 06        ld   a,$06
4ad5: cd e2 03     call $03E2
4ad8: 2a a7 f3     ld   hl,($F3A7)
4adb: 11 64 00     ld   de,$0064
4ade: 19           add  hl,de
4adf: 22 a7 f3     ld   ($F3A7),hl
4ae2: 3e 1e        ld   a,$1E
4ae4: c3 af 4f     jp   $4FAF
4ae7: dd 6e 18     ld   l,(ix+$18)
4aea: dd 66 19     ld   h,(ix+$19)
4aed: 23           inc  hl
4aee: 7e           ld   a,(hl)
4aef: a7           and  a
4af0: 20 22        jr   nz,$4B14
4af2: 3a ab f3     ld   a,($F3AB)
4af5: a7           and  a
4af6: c8           ret  z
4af7: 3d           dec  a
4af8: 32 ab f3     ld   ($F3AB),a
4afb: 36 01        ld   (hl),$01
4afd: dd 36 0c 0b  ld   (ix+$0c),$0B
4b01: dd 36 0a 01  ld   (ix+$0a),$01
4b05: dd 66 1c     ld   h,(ix+$1c)
4b08: dd 6e 1d     ld   l,(ix+$1d)
4b0b: dd 74 1e     ld   (ix+$1e),h
4b0e: dd 75 1f     ld   (ix+$1f),l
4b11: c3 0e 50     jp   $500E
4b14: 23           inc  hl
4b15: 36 01        ld   (hl),$01
4b17: dd 36 0c 0b  ld   (ix+$0c),$0B
4b1b: dd 36 0a 01  ld   (ix+$0a),$01
4b1f: dd 66 1c     ld   h,(ix+$1c)
4b22: dd 6e 1d     ld   l,(ix+$1d)
4b25: dd 74 1e     ld   (ix+$1e),h
4b28: dd 75 1f     ld   (ix+$1f),l
4b2b: 3e 06        ld   a,$06
4b2d: cd e2 03     call $03E2
4b30: 2a a7 f3     ld   hl,($F3A7)
4b33: 11 f4 01     ld   de,$01F4
4b36: 19           add  hl,de
4b37: 22 a7 f3     ld   ($F3A7),hl
4b3a: 3e 37        ld   a,$37
4b3c: c3 af 4f     jp   $4FAF
4b3f: dd 6e 18     ld   l,(ix+$18)
4b42: dd 66 19     ld   h,(ix+$19)
4b45: 23           inc  hl
4b46: 7e           ld   a,(hl)
4b47: a7           and  a
4b48: 20 22        jr   nz,$4B6C
4b4a: 3a ab f3     ld   a,($F3AB)
4b4d: a7           and  a
4b4e: c8           ret  z
4b4f: 3d           dec  a
4b50: 32 ab f3     ld   ($F3AB),a
4b53: 36 01        ld   (hl),$01
4b55: dd 36 0c 0b  ld   (ix+$0c),$0B
4b59: dd 36 0a 01  ld   (ix+$0a),$01
4b5d: dd 66 1c     ld   h,(ix+$1c)
4b60: dd 6e 1d     ld   l,(ix+$1d)
4b63: dd 74 1e     ld   (ix+$1e),h
4b66: dd 75 1f     ld   (ix+$1f),l
4b69: c3 0e 50     jp   $500E
4b6c: 23           inc  hl
4b6d: 36 01        ld   (hl),$01
4b6f: dd 36 0c 0b  ld   (ix+$0c),$0B
4b73: dd 36 0a 01  ld   (ix+$0a),$01
4b77: dd 66 1c     ld   h,(ix+$1c)
4b7a: dd 6e 1d     ld   l,(ix+$1d)
4b7d: dd 74 1e     ld   (ix+$1e),h
4b80: dd 75 1f     ld   (ix+$1f),l
4b83: 3e 06        ld   a,$06
4b85: cd e2 03     call $03E2
4b88: 2a a7 f3     ld   hl,($F3A7)
4b8b: 11 e8 03     ld   de,$03E8
4b8e: 19           add  hl,de
4b8f: 22 a7 f3     ld   ($F3A7),hl
4b92: 3e 46        ld   a,$46
4b94: c3 af 4f     jp   $4FAF
4b97: c9           ret
4b98: dd 36 00 40  ld   (ix+$00),$40
4b9c: dd 36 0a 01  ld   (ix+$0a),$01
4ba0: dd 66 1c     ld   h,(ix+$1c)
4ba3: dd 6e 1d     ld   l,(ix+$1d)
4ba6: dd 74 1e     ld   (ix+$1e),h
4ba9: dd 75 1f     ld   (ix+$1f),l
4bac: dd 6e 18     ld   l,(ix+$18)
4baf: dd 66 19     ld   h,(ix+$19)
4bb2: 3e 02        ld   a,$02
4bb4: b6           or   (hl)
4bb5: 77           ld   (hl),a
4bb6: 16 05        ld   d,$05
4bb8: dd 5e 17     ld   e,(ix+$17)
4bbb: cd d0 03     call $03D0
4bbe: 3e 06        ld   a,$06
4bc0: cd e2 03     call $03E2
4bc3: 2a a7 f3     ld   hl,($F3A7)
4bc6: 23           inc  hl
4bc7: 22 a7 f3     ld   ($F3A7),hl
4bca: 3e 00        ld   a,$00
4bcc: c3 af 4f     jp   $4FAF
4bcf: dd 36 00 40  ld   (ix+$00),$40
4bd3: dd 36 0a 01  ld   (ix+$0a),$01
4bd7: dd 66 1c     ld   h,(ix+$1c)
4bda: dd 6e 1d     ld   l,(ix+$1d)
4bdd: dd 74 1e     ld   (ix+$1e),h
4be0: dd 75 1f     ld   (ix+$1f),l
4be3: dd 6e 18     ld   l,(ix+$18)
4be6: dd 66 19     ld   h,(ix+$19)
4be9: 3e 02        ld   a,$02
4beb: b6           or   (hl)
4bec: 77           ld   (hl),a
4bed: 16 05        ld   d,$05
4bef: dd 5e 17     ld   e,(ix+$17)
4bf2: cd d0 03     call $03D0
4bf5: 3e 06        ld   a,$06
4bf7: cd e2 03     call $03E2
4bfa: 2a a7 f3     ld   hl,($F3A7)
4bfd: 11 05 00     ld   de,$0005
4c00: 19           add  hl,de
4c01: 22 a7 f3     ld   ($F3A7),hl
4c04: 3e 05        ld   a,$05
4c06: c3 af 4f     jp   $4FAF
4c09: dd 36 00 40  ld   (ix+$00),$40
4c0d: dd 36 0a 01  ld   (ix+$0a),$01
4c11: dd 66 1c     ld   h,(ix+$1c)
4c14: dd 6e 1d     ld   l,(ix+$1d)
4c17: dd 74 1e     ld   (ix+$1e),h
4c1a: dd 75 1f     ld   (ix+$1f),l
4c1d: dd 6e 18     ld   l,(ix+$18)
4c20: dd 66 19     ld   h,(ix+$19)
4c23: 3e 02        ld   a,$02
4c25: b6           or   (hl)
4c26: 77           ld   (hl),a
4c27: 16 05        ld   d,$05
4c29: dd 5e 17     ld   e,(ix+$17)
4c2c: cd d0 03     call $03D0
4c2f: 3e 06        ld   a,$06
4c31: cd e2 03     call $03E2
4c34: 2a a7 f3     ld   hl,($F3A7)
4c37: 11 0a 00     ld   de,$000A
4c3a: 19           add  hl,de
4c3b: 22 a7 f3     ld   ($F3A7),hl
4c3e: 3e 0a        ld   a,$0A
4c40: c3 af 4f     jp   $4FAF
4c43: dd 36 00 40  ld   (ix+$00),$40
4c47: dd 36 0a 01  ld   (ix+$0a),$01
4c4b: dd 66 1c     ld   h,(ix+$1c)
4c4e: dd 6e 1d     ld   l,(ix+$1d)
4c51: dd 74 1e     ld   (ix+$1e),h
4c54: dd 75 1f     ld   (ix+$1f),l
4c57: dd 6e 18     ld   l,(ix+$18)
4c5a: dd 66 19     ld   h,(ix+$19)
4c5d: 3e 02        ld   a,$02
4c5f: b6           or   (hl)
4c60: 77           ld   (hl),a
4c61: 16 05        ld   d,$05
4c63: dd 5e 17     ld   e,(ix+$17)
4c66: cd d0 03     call $03D0
4c69: 3e 06        ld   a,$06
4c6b: cd e2 03     call $03E2
4c6e: 2a a7 f3     ld   hl,($F3A7)
4c71: 11 32 00     ld   de,$0032
4c74: 19           add  hl,de
4c75: 22 a7 f3     ld   ($F3A7),hl
4c78: 3e 14        ld   a,$14
4c7a: c3 af 4f     jp   $4FAF
4c7d: dd 36 00 40  ld   (ix+$00),$40
4c81: dd 36 0a 01  ld   (ix+$0a),$01
4c85: dd 66 1c     ld   h,(ix+$1c)
4c88: dd 6e 1d     ld   l,(ix+$1d)
4c8b: dd 74 1e     ld   (ix+$1e),h
4c8e: dd 75 1f     ld   (ix+$1f),l
4c91: dd 6e 18     ld   l,(ix+$18)
4c94: dd 66 19     ld   h,(ix+$19)
4c97: 3e 02        ld   a,$02
4c99: b6           or   (hl)
4c9a: 77           ld   (hl),a
4c9b: 16 05        ld   d,$05
4c9d: dd 5e 17     ld   e,(ix+$17)
4ca0: cd d0 03     call $03D0
4ca3: 3e 06        ld   a,$06
4ca5: cd e2 03     call $03E2
4ca8: 2a a7 f3     ld   hl,($F3A7)
4cab: 11 64 00     ld   de,$0064
4cae: 19           add  hl,de
4caf: 22 a7 f3     ld   ($F3A7),hl
4cb2: 3e 1e        ld   a,$1E
4cb4: c3 af 4f     jp   $4FAF
4cb7: dd 36 00 40  ld   (ix+$00),$40
4cbb: dd 36 0a 01  ld   (ix+$0a),$01
4cbf: dd 66 1c     ld   h,(ix+$1c)
4cc2: dd 6e 1d     ld   l,(ix+$1d)
4cc5: dd 74 1e     ld   (ix+$1e),h
4cc8: dd 75 1f     ld   (ix+$1f),l
4ccb: dd 6e 18     ld   l,(ix+$18)
4cce: dd 66 19     ld   h,(ix+$19)
4cd1: 3e 02        ld   a,$02
4cd3: b6           or   (hl)
4cd4: 77           ld   (hl),a
4cd5: 16 05        ld   d,$05
4cd7: dd 5e 17     ld   e,(ix+$17)
4cda: cd d0 03     call $03D0
4cdd: 3e 06        ld   a,$06
4cdf: cd e2 03     call $03E2
4ce2: 2a a7 f3     ld   hl,($F3A7)
4ce5: 11 f4 01     ld   de,$01F4
4ce8: 19           add  hl,de
4ce9: 22 a7 f3     ld   ($F3A7),hl
4cec: 3e 37        ld   a,$37
4cee: c3 af 4f     jp   $4FAF
4cf1: dd 36 00 40  ld   (ix+$00),$40
4cf5: dd 36 0a 01  ld   (ix+$0a),$01
4cf9: dd 66 1c     ld   h,(ix+$1c)
4cfc: dd 6e 1d     ld   l,(ix+$1d)
4cff: dd 74 1e     ld   (ix+$1e),h
4d02: dd 75 1f     ld   (ix+$1f),l
4d05: dd 6e 18     ld   l,(ix+$18)
4d08: dd 66 19     ld   h,(ix+$19)
4d0b: 3e 02        ld   a,$02
4d0d: b6           or   (hl)
4d0e: 77           ld   (hl),a
4d0f: 16 05        ld   d,$05
4d11: dd 5e 17     ld   e,(ix+$17)
4d14: cd d0 03     call $03D0
4d17: 3e 06        ld   a,$06
4d19: cd e2 03     call $03E2
4d1c: 2a a7 f3     ld   hl,($F3A7)
4d1f: 11 e8 03     ld   de,$03E8
4d22: 19           add  hl,de
4d23: 22 a7 f3     ld   ($F3A7),hl
4d26: 3e 46        ld   a,$46
4d28: c3 af 4f     jp   $4FAF
4d2b: dd 36 00 40  ld   (ix+$00),$40
4d2f: dd 36 0a 01  ld   (ix+$0a),$01
4d33: dd 66 1c     ld   h,(ix+$1c)
4d36: dd 6e 1d     ld   l,(ix+$1d)
4d39: dd 74 1e     ld   (ix+$1e),h
4d3c: dd 75 1f     ld   (ix+$1f),l
4d3f: dd 6e 18     ld   l,(ix+$18)
4d42: dd 66 19     ld   h,(ix+$19)
4d45: 3e 02        ld   a,$02
4d47: b6           or   (hl)
4d48: 77           ld   (hl),a
4d49: 16 05        ld   d,$05
4d4b: dd 5e 17     ld   e,(ix+$17)
4d4e: cd d0 03     call $03D0
4d51: 3e 05        ld   a,$05
4d53: cd e2 03     call $03E2
4d56: 21 ab f3     ld   hl,$F3AB
4d59: 7e           ld   a,(hl)
4d5a: fe 63        cp   $63
4d5c: c8           ret  z
4d5d: 34           inc  (hl)
4d5e: c3 05 50     jp   $5005
4d61: dd 36 00 40  ld   (ix+$00),$40
4d65: dd 36 0a 01  ld   (ix+$0a),$01
4d69: dd 66 1c     ld   h,(ix+$1c)
4d6c: dd 6e 1d     ld   l,(ix+$1d)
4d6f: dd 74 1e     ld   (ix+$1e),h
4d72: dd 75 1f     ld   (ix+$1f),l
4d75: dd 6e 18     ld   l,(ix+$18)
4d78: dd 66 19     ld   h,(ix+$19)
4d7b: 3e 02        ld   a,$02
4d7d: b6           or   (hl)
4d7e: 77           ld   (hl),a
4d7f: 16 05        ld   d,$05
4d81: dd 5e 17     ld   e,(ix+$17)
4d84: cd d0 03     call $03D0
4d87: 3e 05        ld   a,$05
4d89: cd e2 03     call $03E2
4d8c: 11 30 00     ld   de,$0030
4d8f: 2a b1 f3     ld   hl,($F3B1)
4d92: 19           add  hl,de
4d93: 7d           ld   a,l
4d94: d6 60        sub  $60
4d96: 38 02        jr   c,$4D9A
4d98: 24           inc  h
4d99: 6f           ld   l,a
4d9a: 22 b1 f3     ld   ($F3B1),hl
4d9d: c9           ret
4d9e: dd 36 00 40  ld   (ix+$00),$40
4da2: dd 36 0a 01  ld   (ix+$0a),$01
4da6: 3e 0b        ld   a,$0B
4da8: dd 77 0c     ld   (ix+$0c),a
4dab: dd 66 1c     ld   h,(ix+$1c)
4dae: dd 6e 1d     ld   l,(ix+$1d)
4db1: dd 74 1e     ld   (ix+$1e),h
4db4: dd 75 1f     ld   (ix+$1f),l
4db7: c9           ret
4db8: dd 36 00 40  ld   (ix+$00),$40
4dbc: dd 36 0a 01  ld   (ix+$0a),$01
4dc0: 3e 0b        ld   a,$0B
4dc2: dd 77 0c     ld   (ix+$0c),a
4dc5: 21 eb ba     ld   hl,$BAEB
4dc8: dd 75 1e     ld   (ix+$1e),l
4dcb: dd 74 1f     ld   (ix+$1f),h
4dce: dd 6e 18     ld   l,(ix+$18)
4dd1: dd 66 19     ld   h,(ix+$19)
4dd4: 3e 02        ld   a,$02
4dd6: b6           or   (hl)
4dd7: 77           ld   (hl),a
4dd8: 3e 05        ld   a,$05
4dda: cd e2 03     call $03E2
4ddd: 21 a0 f3     ld   hl,$F3A0
4de0: 34           inc  (hl)
4de1: c9           ret
4de2: dd 36 00 40  ld   (ix+$00),$40
4de6: dd 36 0a 01  ld   (ix+$0a),$01
4dea: 3e 0b        ld   a,$0B
4dec: dd 77 0c     ld   (ix+$0c),a
4def: dd 66 1c     ld   h,(ix+$1c)
4df2: dd 6e 1d     ld   l,(ix+$1d)
4df5: dd 74 1e     ld   (ix+$1e),h
4df8: dd 75 1f     ld   (ix+$1f),l
4dfb: dd 6e 18     ld   l,(ix+$18)
4dfe: dd 66 19     ld   h,(ix+$19)
4e01: 3e 02        ld   a,$02
4e03: b6           or   (hl)
4e04: 77           ld   (hl),a
4e05: 3e 05        ld   a,$05
4e07: cd e2 03     call $03E2
4e0a: 21 ad f3     ld   hl,$F3AD
4e0d: 34           inc  (hl)
4e0e: 34           inc  (hl)
4e0f: 7e           ld   a,(hl)
4e10: fe 08        cp   $08
4e12: 38 02        jr   c,$4E16
4e14: 36 08        ld   (hl),$08
4e16: 3a b6 f3     ld   a,($F3B6)
4e19: 32 0e f4     ld   ($F40E),a
4e1c: cd b2 24     call $24B2
4e1f: cd f3 25     call $25F3
4e22: c9           ret
4e23: 3e 05        ld   a,$05
4e25: cd e2 03     call $03E2
4e28: 3e 04        ld   a,$04
4e2a: d3 01        out  ($01),a
4e2c: cd 7b b5     call $B57B
4e2f: 3a e3 e0     ld   a,($E0E3)
4e32: d3 01        out  ($01),a
4e34: c9           ret
4e35: dd 36 00 40  ld   (ix+$00),$40
4e39: dd 36 0a 01  ld   (ix+$0a),$01
4e3d: 3e 0b        ld   a,$0B
4e3f: dd 77 0c     ld   (ix+$0c),a
4e42: dd 66 1c     ld   h,(ix+$1c)
4e45: dd 6e 1d     ld   l,(ix+$1d)
4e48: dd 74 1e     ld   (ix+$1e),h
4e4b: dd 75 1f     ld   (ix+$1f),l
4e4e: dd 6e 18     ld   l,(ix+$18)
4e51: dd 66 19     ld   h,(ix+$19)
4e54: 3e 02        ld   a,$02
4e56: b6           or   (hl)
4e57: 77           ld   (hl),a
4e58: 3e 05        ld   a,$05
4e5a: cd e2 03     call $03E2
4e5d: 11 30 00     ld   de,$0030
4e60: 2a b1 f3     ld   hl,($F3B1)
4e63: 19           add  hl,de
4e64: 7d           ld   a,l
4e65: d6 60        sub  $60
4e67: 38 02        jr   c,$4E6B
4e69: 24           inc  h
4e6a: 6f           ld   l,a
4e6b: 22 b1 f3     ld   ($F3B1),hl
4e6e: c9           ret
4e6f: dd 36 00 40  ld   (ix+$00),$40
4e73: dd 36 0a 01  ld   (ix+$0a),$01
4e77: 3e 0b        ld   a,$0B
4e79: dd 77 0c     ld   (ix+$0c),a
4e7c: dd 66 1c     ld   h,(ix+$1c)
4e7f: dd 6e 1d     ld   l,(ix+$1d)
4e82: dd 74 1e     ld   (ix+$1e),h
4e85: dd 75 1f     ld   (ix+$1f),l
4e88: dd 6e 18     ld   l,(ix+$18)
4e8b: dd 66 19     ld   h,(ix+$19)
4e8e: 3e 02        ld   a,$02
4e90: b6           or   (hl)
4e91: 77           ld   (hl),a
4e92: 3e 05        ld   a,$05
4e94: cd e2 03     call $03E2
4e97: 2a a7 f3     ld   hl,($F3A7)
4e9a: 11 e8 03     ld   de,$03E8
4e9d: 19           add  hl,de
4e9e: 22 a7 f3     ld   ($F3A7),hl
4ea1: 3e 46        ld   a,$46
4ea3: c3 af 4f     jp   $4FAF
4ea6: dd 36 00 40  ld   (ix+$00),$40
4eaa: dd 36 0a 01  ld   (ix+$0a),$01
4eae: 3e 0b        ld   a,$0B
4eb0: dd 77 0c     ld   (ix+$0c),a
4eb3: dd 66 1c     ld   h,(ix+$1c)
4eb6: dd 6e 1d     ld   l,(ix+$1d)
4eb9: dd 74 1e     ld   (ix+$1e),h
4ebc: dd 75 1f     ld   (ix+$1f),l
4ebf: dd 6e 18     ld   l,(ix+$18)
4ec2: dd 66 19     ld   h,(ix+$19)
4ec5: 3e 02        ld   a,$02
4ec7: b6           or   (hl)
4ec8: 77           ld   (hl),a
4ec9: 3e 05        ld   a,$05
4ecb: cd e2 03     call $03E2
4ece: 2a a7 f3     ld   hl,($F3A7)
4ed1: 11 f4 01     ld   de,$01F4
4ed4: 19           add  hl,de
4ed5: 22 a7 f3     ld   ($F3A7),hl
4ed8: 3e 37        ld   a,$37
4eda: c3 af 4f     jp   $4FAF
4edd: dd 36 00 40  ld   (ix+$00),$40
4ee1: dd 36 0a 01  ld   (ix+$0a),$01
4ee5: 3e 0b        ld   a,$0B
4ee7: dd 77 0c     ld   (ix+$0c),a
4eea: dd 66 1c     ld   h,(ix+$1c)
4eed: dd 6e 1d     ld   l,(ix+$1d)
4ef0: dd 74 1e     ld   (ix+$1e),h
4ef3: dd 75 1f     ld   (ix+$1f),l
4ef6: dd 6e 18     ld   l,(ix+$18)
4ef9: dd 66 19     ld   h,(ix+$19)
4efc: 3e 02        ld   a,$02
4efe: b6           or   (hl)
4eff: 77           ld   (hl),a
4f00: 3e 05        ld   a,$05
4f02: cd e2 03     call $03E2
4f05: 21 ad f3     ld   hl,$F3AD
4f08: 34           inc  (hl)
4f09: 34           inc  (hl)
4f0a: 7e           ld   a,(hl)
4f0b: fe 08        cp   $08
4f0d: 38 02        jr   c,$4F11
4f0f: 36 08        ld   (hl),$08
4f11: cd b2 24     call $24B2
4f14: cd f3 25     call $25F3
4f17: c9           ret
4f18: dd 36 00 40  ld   (ix+$00),$40
4f1c: dd 36 0a 01  ld   (ix+$0a),$01
4f20: 3e 0b        ld   a,$0B
4f22: dd 77 0c     ld   (ix+$0c),a
4f25: dd 66 1c     ld   h,(ix+$1c)
4f28: dd 6e 1d     ld   l,(ix+$1d)
4f2b: dd 74 1e     ld   (ix+$1e),h
4f2e: dd 75 1f     ld   (ix+$1f),l
4f31: dd 6e 18     ld   l,(ix+$18)
4f34: dd 66 19     ld   h,(ix+$19)
4f37: 3e 02        ld   a,$02
4f39: b6           or   (hl)
4f3a: 77           ld   (hl),a
4f3b: 3e 05        ld   a,$05
4f3d: cd e2 03     call $03E2
4f40: 21 ad f3     ld   hl,$F3AD
4f43: 34           inc  (hl)
4f44: 34           inc  (hl)
4f45: 34           inc  (hl)
4f46: 7e           ld   a,(hl)
4f47: fe 08        cp   $08
4f49: 38 02        jr   c,$4F4D
4f4b: 36 08        ld   (hl),$08
4f4d: cd b2 24     call $24B2
4f50: cd f3 25     call $25F3
4f53: c9           ret
4f54: 1e 70        ld   e,$70
4f56: 18 06        jr   $4F5E
4f58: 1e 90        ld   e,$90
4f5a: 18 02        jr   $4F5E
4f5c: 1e 98        ld   e,$98
4f5e: dd 36 00 40  ld   (ix+$00),$40
4f62: dd 36 0a 01  ld   (ix+$0a),$01
4f66: 3e 0b        ld   a,$0B
4f68: dd 77 0c     ld   (ix+$0c),a
4f6b: dd 66 1c     ld   h,(ix+$1c)
4f6e: dd 6e 1d     ld   l,(ix+$1d)
4f71: dd 74 1e     ld   (ix+$1e),h
4f74: dd 75 1f     ld   (ix+$1f),l
4f77: dd 6e 18     ld   l,(ix+$18)
4f7a: dd 66 19     ld   h,(ix+$19)
4f7d: 3e 02        ld   a,$02
4f7f: b6           or   (hl)
4f80: 77           ld   (hl),a
4f81: 16 05        ld   d,$05
4f83: cd d0 03     call $03D0
4f86: 3e 05        ld   a,$05
4f88: cd e2 03     call $03E2
4f8b: c9           ret
4f8c: 3a 12 f4     ld   a,($F412)
4f8f: 47           ld   b,a
4f90: 3a 18 f4     ld   a,($F418)
4f93: 4f           ld   c,a
4f94: 3a 16 f4     ld   a,($F416)
4f97: b0           or   b
4f98: b1           or   c
4f99: c0           ret  nz
4f9a: af           xor  a
4f9b: 32 1a f4     ld   ($F41A),a
4f9e: dd 36 0c 0b  ld   (ix+$0c),$0B
4fa2: dd 6e 18     ld   l,(ix+$18)
4fa5: dd 66 19     ld   h,(ix+$19)
4fa8: 3e 02        ld   a,$02
4faa: b6           or   (hl)
4fab: 77           ld   (hl),a
4fac: c3 d7 6f     jp   $6FD7
4faf: 5f           ld   e,a
4fb0: 16 00        ld   d,$00
4fb2: 21 5e 50     ld   hl,$505E
4fb5: 19           add  hl,de
4fb6: eb           ex   de,hl
4fb7: 21 a6 f3     ld   hl,$F3A6
4fba: 01 00 05     ld   bc,$0500
4fbd: 1a           ld   a,(de)
4fbe: 81           add  a,c
4fbf: 0e 00        ld   c,$00
4fc1: 86           add  a,(hl)
4fc2: fe 0a        cp   $0A
4fc4: 38 03        jr   c,$4FC9
4fc6: 0c           inc  c
4fc7: d6 0a        sub  $0A
4fc9: 77           ld   (hl),a
4fca: 2b           dec  hl
4fcb: 1b           dec  de
4fcc: 10 ef        djnz $4FBD
4fce: c3 17 50     jp   $5017
4fd1: 5f           ld   e,a
4fd2: 16 00        ld   d,$00
4fd4: 21 5e 50     ld   hl,$505E
4fd7: 19           add  hl,de
4fd8: eb           ex   de,hl
4fd9: 21 a6 f3     ld   hl,$F3A6
4fdc: 01 00 05     ld   bc,$0500
4fdf: 1a           ld   a,(de)
4fe0: 81           add  a,c
4fe1: 4f           ld   c,a
4fe2: 7e           ld   a,(hl)
4fe3: 91           sub  c
4fe4: 0e 00        ld   c,$00
4fe6: 30 03        jr   nc,$4FEB
4fe8: 0c           inc  c
4fe9: c6 0a        add  a,$0A
4feb: 77           ld   (hl),a
4fec: 1b           dec  de
4fed: 2b           dec  hl
4fee: 10 ef        djnz $4FDF
4ff0: c3 17 50     jp   $5017
4ff3: 21 af f3     ld   hl,$F3AF
4ff6: cd 1b 05     call $051B
4ff9: c3 43 50     jp   $5043
4ffc: 21 af f3     ld   hl,$F3AF
4fff: cd 28 05     call $0528
5002: c3 43 50     jp   $5043
5005: 21 aa f3     ld   hl,$F3AA
5008: cd 1b 05     call $051B
500b: c3 2c 50     jp   $502C
500e: 21 aa f3     ld   hl,$F3AA
5011: cd 28 05     call $0528
5014: c3 2c 50     jp   $502C
5017: 21 de d0     ld   hl,$D0DE
501a: 11 a6 f3     ld   de,$F3A6
501d: 06 05        ld   b,$05
501f: 1a           ld   a,(de)
5020: 77           ld   (hl),a
5021: cb d4        set  2,h
5023: 36 00        ld   (hl),$00
5025: cb 94        res  2,h
5027: 2b           dec  hl
5028: 1b           dec  de
5029: 10 f4        djnz $501F
502b: c9           ret
502c: 21 a8 d3     ld   hl,$D3A8
502f: 11 aa f3     ld   de,$F3AA
5032: 1a           ld   a,(de)
5033: 77           ld   (hl),a
5034: cb d4        set  2,h
5036: 36 00        ld   (hl),$00
5038: cb 94        res  2,h
503a: 2b           dec  hl
503b: 1b           dec  de
503c: 1a           ld   a,(de)
503d: 77           ld   (hl),a
503e: cb d4        set  2,h
5040: 36 00        ld   (hl),$00
5042: c9           ret
5043: 21 b4 d3     ld   hl,$D3B4
5046: 11 af f3     ld   de,$F3AF
5049: 1a           ld   a,(de)
504a: 77           ld   (hl),a
504b: cb d4        set  2,h
504d: 36 00        ld   (hl),$00
504f: cb 94        res  2,h
5051: 2b           dec  hl
5052: 1b           dec  de
5053: 1a           ld   a,(de)
5054: 77           ld   (hl),a
5055: cb d4        set  2,h
5057: 36 00        ld   (hl),$00
5059: c9           ret
505a: 00           nop
505b: 00           nop
505c: 00           nop
505d: 00           nop
505e: 01 00 00     ld   bc,$0000
5061: 00           nop
5062: 00           nop
5063: 05           dec  b
5064: 00           nop
5065: 00           nop
5066: 00           nop
5067: 01 00 00     ld   bc,$0000
506a: 00           nop
506b: 00           nop
506c: 03           inc  bc
506d: 00           nop
506e: 00           nop
506f: 00           nop
5070: 00           nop
5071: 05           dec  b
5072: 00           nop
5073: 00           nop
5074: 00           nop
5075: 00           nop
5076: 08           ex   af,af'
5077: 00           nop
5078: 00           nop
5079: 00           nop
507a: 01 00 00     ld   bc,$0000
507d: 00           nop
507e: 00           nop
507f: 01 05 00     ld   bc,$0005
5082: 00           nop
5083: 00           nop
5084: 02           ld   (bc),a
5085: 00           nop
5086: 00           nop
5087: 00           nop
5088: 00           nop
5089: 03           inc  bc
508a: 00           nop
508b: 00           nop
508c: 00           nop
508d: 00           nop
508e: 04           inc  b
508f: 00           nop
5090: 00           nop
5091: 00           nop
5092: 00           nop
5093: 05           dec  b
5094: 00           nop
5095: 00           nop
5096: 00           nop
5097: 00           nop
5098: 06 00        ld   b,$00
509a: 00           nop
509b: 00           nop
509c: 00           nop
509d: 08           ex   af,af'
509e: 00           nop
509f: 00           nop
50a0: 00           nop
50a1: 01 00 00     ld   bc,$0000
50a4: 00           nop
50a5: 00           nop
50a6: 01 02 00     ld   bc,$0002
50a9: 00           nop
50aa: 00           nop
50ab: 01 06 00     ld   bc,$0006
50ae: 00           nop
50af: 00           nop
50b0: 02           ld   (bc),a
50b1: 04           inc  b
50b2: 00           nop
50b3: 00           nop
50b4: 00           nop
50b5: 03           inc  bc
50b6: 02           ld   (bc),a
50b7: 00           nop
50b8: 00           nop
50b9: 00           nop
50ba: 04           inc  b
50bb: 08           ex   af,af'
50bc: 00           nop
50bd: 00           nop
50be: 00           nop
50bf: 06 04        ld   b,$04
50c1: 00           nop
50c2: 00           nop
50c3: 00           nop
50c4: 09           add  hl,bc
50c5: 06 00        ld   b,$00
50c7: 00           nop
50c8: 01 09 02     ld   bc,$0209
50cb: 00           nop
50cc: 00           nop
50cd: 01 02 08     ld   bc,$0802
50d0: 00           nop
50d1: 00           nop
50d2: af           xor  a
50d3: 32 60 e0     ld   ($E060),a
50d6: 32 61 e0     ld   ($E061),a
50d9: dd 21 e8 e1  ld   ix,$E1E8
50dd: 3a 00 e9     ld   a,($E900)
50e0: a7           and  a
50e1: 28 04        jr   z,$50E7
50e3: dd 21 f0 e1  ld   ix,$E1F0
50e7: cd 67 53     call $5367
50ea: c9           ret
50eb: 00           nop
50ec: 00           nop
50ed: ed 53 62 e0  ld   ($E062),de
50f1: 21 80 d0     ld   hl,$D080
50f4: 11 81 d0     ld   de,$D081
50f7: 01 00 03     ld   bc,$0300
50fa: 36 20        ld   (hl),$20
50fc: ed b0        ldir
50fe: 21 80 d4     ld   hl,$D480
5101: 11 81 d4     ld   de,$D481
5104: 01 00 03     ld   bc,$0300
5107: 36 00        ld   (hl),$00
5109: ed b0        ldir
510b: 21 26 d1     ld   hl,$D126
510e: 11 51 54     ld   de,$5451
5111: 0e 08        ld   c,$08
5113: e5           push hl
5114: 06 13        ld   b,$13
5116: 1a           ld   a,(de)
5117: 77           ld   (hl),a
5118: cb d4        set  2,h
511a: 36 00        ld   (hl),$00
511c: cb 94        res  2,h
511e: 13           inc  de
511f: 23           inc  hl
5120: 10 f4        djnz $5116
5122: e1           pop  hl
5123: d5           push de
5124: 11 20 00     ld   de,$0020
5127: 19           add  hl,de
5128: d1           pop  de
5129: 0d           dec  c
512a: 20 e7        jr   nz,$5113
512c: 21 ef d2     ld   hl,$D2EF
512f: 11 f0 d2     ld   de,$D2F0
5132: 01 03 00     ld   bc,$0003
5135: 36 20        ld   (hl),$20
5137: ed b0        ldir
5139: 21 ef d6     ld   hl,$D6EF
513c: 11 f0 d6     ld   de,$D6F0
513f: 01 03 00     ld   bc,$0003
5142: 36 00        ld   (hl),$00
5144: ed b0        ldir
5146: 21 0f d3     ld   hl,$D30F
5149: 11 10 d3     ld   de,$D310
514c: 01 03 00     ld   bc,$0003
514f: 36 20        ld   (hl),$20
5151: ed b0        ldir
5153: 21 0f d7     ld   hl,$D70F
5156: 11 10 d7     ld   de,$D710
5159: 01 03 00     ld   bc,$0003
515c: 36 00        ld   (hl),$00
515e: ed b0        ldir
5160: 21 2f d3     ld   hl,$D32F
5163: 06 03        ld   b,$03
5165: 36 2d        ld   (hl),$2D
5167: cb d4        set  2,h
5169: 36 00        ld   (hl),$00
516b: cb 94        res  2,h
516d: 23           inc  hl
516e: 10 f5        djnz $5165
5170: 3e 52        ld   a,$52
5172: 32 65 e0     ld   ($E065),a
5175: 3e 01        ld   a,$01
5177: 01 de 51     ld   bc,$51DE
517a: cd f6 00     call $00F6
517d: 3e 02        ld   a,$02
517f: 01 76 52     ld   bc,$5276
5182: cd f6 00     call $00F6
5185: 06 64        ld   b,$64
5187: cd 14 03     call $0314
518a: 3a 65 e0     ld   a,($E065)
518d: a7           and  a
518e: 28 09        jr   z,$5199
5190: 10 f5        djnz $5187
5192: 3e 45        ld   a,$45
5194: 32 61 e0     ld   ($E061),a
5197: 18 ec        jr   $5185
5199: cd 20 03     call $0320
519c: 16 02        ld   d,$02
519e: cd d0 03     call $03D0
51a1: cd 04 03     call $0304
51a4: cd 25 0c     call $0C25
51a7: af           xor  a
51a8: 32 14 e0     ld   ($E014),a
51ab: cd e9 0b     call $0BE9
51ae: 3e 2f        ld   a,$2F
51b0: cd e2 03     call $03E2
51b3: 16 00        ld   d,$00
51b5: 1e 0a        ld   e,$0A
51b7: cd d0 03     call $03D0
51ba: 1c           inc  e
51bb: cd d0 03     call $03D0
51be: 1c           inc  e
51bf: cd d0 03     call $03D0
51c2: 1c           inc  e
51c3: cd d0 03     call $03D0
51c6: 1c           inc  e
51c7: cd d0 03     call $03D0
51ca: 1c           inc  e
51cb: cd d0 03     call $03D0
51ce: 16 04        ld   d,$04
51d0: cd d0 03     call $03D0
51d3: 3e 02        ld   a,$02
51d5: cd 91 03     call $0391
51d8: 3e 06        ld   a,$06
51da: cd 3e 03     call $033E
51dd: c9           ret
51de: 31 80 e3     ld   sp,$E380
51e1: fb           ei
51e2: 3e 58        ld   a,$58
51e4: 32 ec ff     ld   ($FFEC),a
51e7: 3e 21        ld   a,$21
51e9: 32 ed ff     ld   ($FFED),a
51ec: 3e 2c        ld   a,$2C
51ee: 32 ef ff     ld   ($FFEF),a
51f1: 3e 4c        ld   a,$4C
51f3: 32 ee ff     ld   ($FFEE),a
51f6: 16 ff        ld   d,$FF
51f8: cd 00 03     call $0300
51fb: cd 52 53     call $5352
51fe: 5f           ld   e,a
51ff: 7b           ld   a,e
5200: e6 08        and  $08
5202: 28 11        jr   z,$5215
5204: 3a ee ff     ld   a,($FFEE)
5207: d6 10        sub  $10
5209: 32 ee ff     ld   ($FFEE),a
520c: fe 3c        cp   $3C
520e: 20 05        jr   nz,$5215
5210: 3e 7c        ld   a,$7C
5212: 32 ee ff     ld   ($FFEE),a
5215: 7b           ld   a,e
5216: e6 04        and  $04
5218: 28 11        jr   z,$522B
521a: 3a ee ff     ld   a,($FFEE)
521d: c6 10        add  a,$10
521f: 32 ee ff     ld   ($FFEE),a
5222: fe 8c        cp   $8C
5224: 20 05        jr   nz,$522B
5226: 3e 4c        ld   a,$4C
5228: 32 ee ff     ld   ($FFEE),a
522b: 7b           ld   a,e
522c: e6 02        and  $02
522e: 28 11        jr   z,$5241
5230: 3a ef ff     ld   a,($FFEF)
5233: d6 10        sub  $10
5235: 32 ef ff     ld   ($FFEF),a
5238: fe 1c        cp   $1C
523a: 20 05        jr   nz,$5241
523c: 3e bc        ld   a,$BC
523e: 32 ef ff     ld   ($FFEF),a
5241: 7b           ld   a,e
5242: e6 01        and  $01
5244: 28 11        jr   z,$5257
5246: 3a ef ff     ld   a,($FFEF)
5249: c6 10        add  a,$10
524b: 32 ef ff     ld   ($FFEF),a
524e: fe cc        cp   $CC
5250: 20 05        jr   nz,$5257
5252: 3e 2c        ld   a,$2C
5254: 32 ef ff     ld   ($FFEF),a
5257: 7b           ld   a,e
5258: a7           and  a
5259: ca f6 51     jp   z,$51F6
525c: 14           inc  d
525d: 28 06        jr   z,$5265
525f: cd 0c 03     call $030C
5262: c3 f8 51     jp   $51F8
5265: 06 1e        ld   b,$1E
5267: cd 52 53     call $5352
526a: a7           and  a
526b: ca f6 51     jp   z,$51F6
526e: cd 00 03     call $0300
5271: 10 f4        djnz $5267
5273: c3 f8 51     jp   $51F8
5276: 31 c0 e3     ld   sp,$E3C0
5279: fb           ei
527a: 11 0f d3     ld   de,$D30F
527d: 3e 03        ld   a,$03
527f: 32 64 e0     ld   ($E064),a
5282: cd 52 53     call $5352
5285: e6 70        and  $70
5287: ca 23 53     jp   z,$5323
528a: 3a ee ff     ld   a,($FFEE)
528d: c6 04        add  a,$04
528f: 6f           ld   l,a
5290: 26 00        ld   h,$00
5292: 29           add  hl,hl
5293: 29           add  hl,hl
5294: 01 00 d0     ld   bc,$D000
5297: 09           add  hl,bc
5298: 3a ef ff     ld   a,($FFEF)
529b: c6 04        add  a,$04
529d: 0f           rrca
529e: 0f           rrca
529f: 0f           rrca
52a0: 4f           ld   c,a
52a1: 06 00        ld   b,$00
52a3: 09           add  hl,bc
52a4: 7e           ld   a,(hl)
52a5: fe 6e        cp   $6E
52a7: ca 2f 53     jp   z,$532F
52aa: fe 6f        cp   $6F
52ac: ca e1 52     jp   z,$52E1
52af: 3a 64 e0     ld   a,($E064)
52b2: a7           and  a
52b3: ca 13 53     jp   z,$5313
52b6: 01 e0 ff     ld   bc,$FFE0
52b9: 09           add  hl,bc
52ba: eb           ex   de,hl
52bb: 09           add  hl,bc
52bc: 1a           ld   a,(de)
52bd: 77           ld   (hl),a
52be: cb d4        set  2,h
52c0: 36 00        ld   (hl),$00
52c2: cb 94        res  2,h
52c4: 01 20 00     ld   bc,$0020
52c7: 09           add  hl,bc
52c8: eb           ex   de,hl
52c9: 09           add  hl,bc
52ca: eb           ex   de,hl
52cb: 1a           ld   a,(de)
52cc: 77           ld   (hl),a
52cd: cb d4        set  2,h
52cf: 36 00        ld   (hl),$00
52d1: cb 94        res  2,h
52d3: eb           ex   de,hl
52d4: 13           inc  de
52d5: 3a 64 e0     ld   a,($E064)
52d8: 3d           dec  a
52d9: 32 64 e0     ld   ($E064),a
52dc: 20 35        jr   nz,$5313
52de: c3 09 53     jp   $5309
52e1: 3a 64 e0     ld   a,($E064)
52e4: fe 03        cp   $03
52e6: 28 2b        jr   z,$5313
52e8: 3c           inc  a
52e9: 32 64 e0     ld   ($E064),a
52ec: eb           ex   de,hl
52ed: 2b           dec  hl
52ee: 36 20        ld   (hl),$20
52f0: cb d4        set  2,h
52f2: 36 00        ld   (hl),$00
52f4: cb 94        res  2,h
52f6: 11 e0 ff     ld   de,$FFE0
52f9: 19           add  hl,de
52fa: 36 20        ld   (hl),$20
52fc: cb d4        set  2,h
52fe: 36 00        ld   (hl),$00
5300: cb 94        res  2,h
5302: 11 20 00     ld   de,$0020
5305: 19           add  hl,de
5306: eb           ex   de,hl
5307: 18 0a        jr   $5313
5309: 3e bc        ld   a,$BC
530b: 32 ef ff     ld   ($FFEF),a
530e: 3e 7c        ld   a,$7C
5310: 32 ee ff     ld   ($FFEE),a
5313: cd 04 03     call $0304
5316: 3a 61 e0     ld   a,($E061)
5319: a7           and  a
531a: 20 13        jr   nz,$532F
531c: cd 52 53     call $5352
531f: e6 70        and  $70
5321: 20 f0        jr   nz,$5313
5323: cd 04 03     call $0304
5326: 3a 61 e0     ld   a,($E061)
5329: a7           and  a
532a: 20 03        jr   nz,$532F
532c: c3 82 52     jp   $5282
532f: ed 5b 62 e0  ld   de,($E062)
5333: 21 ef d2     ld   hl,$D2EF
5336: 01 04 00     ld   bc,$0004
5339: ed b0        ldir
533b: 21 0f d3     ld   hl,$D30F
533e: 01 04 00     ld   bc,$0004
5341: ed b0        ldir
5343: af           xor  a
5344: 32 65 e0     ld   ($E065),a
5347: 32 ee ff     ld   ($FFEE),a
534a: 3e 01        ld   a,$01
534c: cd 09 01     call $0109
534f: cd 35 01     call $0135
5352: db 04        in   a,($04)
5354: 2f           cpl
5355: e6 80        and  $80
5357: 20 06        jr   nz,$535F
5359: 3a 00 e9     ld   a,($E900)
535c: a7           and  a
535d: 20 04        jr   nz,$5363
535f: db 01        in   a,($01)
5361: 2f           cpl
5362: c9           ret
5363: db 02        in   a,($02)
5365: 2f           cpl
5366: c9           ret
5367: dd e5        push ix
5369: e1           pop  hl
536a: 11 40 e2     ld   de,$E240
536d: cd b2 03     call $03B2
5370: 18 03        jr   $5375
5372: 18 01        jr   $5375
5374: c9           ret
5375: dd e5        push ix
5377: e1           pop  hl
5378: 11 30 e2     ld   de,$E230
537b: cd b2 03     call $03B2
537e: 18 04        jr   $5384
5380: 18 02        jr   $5384
5382: 18 0d        jr   $5391
5384: 21 30 e2     ld   hl,$E230
5387: 11 40 e2     ld   de,$E240
538a: 01 10 00     ld   bc,$0010
538d: ed b0        ldir
538f: 18 16        jr   $53A7
5391: 3e 05        ld   a,$05
5393: 32 60 e0     ld   ($E060),a
5396: dd e5        push ix
5398: e1           pop  hl
5399: 11 40 e2     ld   de,$E240
539c: 01 08 00     ld   bc,$0008
539f: ed b0        ldir
53a1: 11 48 e2     ld   de,$E248
53a4: c3 c5 03     jp   $03C5
53a7: dd e5        push ix
53a9: e1           pop  hl
53aa: 11 20 e2     ld   de,$E220
53ad: cd b2 03     call $03B2
53b0: 18 04        jr   $53B6
53b2: 18 02        jr   $53B6
53b4: 18 0d        jr   $53C3
53b6: 21 20 e2     ld   hl,$E220
53b9: 11 30 e2     ld   de,$E230
53bc: 01 10 00     ld   bc,$0010
53bf: ed b0        ldir
53c1: 18 16        jr   $53D9
53c3: 3e 04        ld   a,$04
53c5: 32 60 e0     ld   ($E060),a
53c8: dd e5        push ix
53ca: e1           pop  hl
53cb: 11 30 e2     ld   de,$E230
53ce: 01 08 00     ld   bc,$0008
53d1: ed b0        ldir
53d3: 11 38 e2     ld   de,$E238
53d6: c3 c5 03     jp   $03C5
53d9: dd e5        push ix
53db: e1           pop  hl
53dc: 11 10 e2     ld   de,$E210
53df: cd b2 03     call $03B2
53e2: 18 04        jr   $53E8
53e4: 18 02        jr   $53E8
53e6: 18 0d        jr   $53F5
53e8: 21 10 e2     ld   hl,$E210
53eb: 11 20 e2     ld   de,$E220
53ee: 01 10 00     ld   bc,$0010
53f1: ed b0        ldir
53f3: 18 16        jr   $540B
53f5: 3e 03        ld   a,$03
53f7: 32 60 e0     ld   ($E060),a
53fa: dd e5        push ix
53fc: e1           pop  hl
53fd: 11 20 e2     ld   de,$E220
5400: 01 08 00     ld   bc,$0008
5403: ed b0        ldir
5405: 11 28 e2     ld   de,$E228
5408: c3 c5 03     jp   $03C5
540b: dd e5        push ix
540d: e1           pop  hl
540e: 11 00 e2     ld   de,$E200
5411: cd b2 03     call $03B2
5414: 18 04        jr   $541A
5416: 18 02        jr   $541A
5418: 18 21        jr   $543B
541a: 21 00 e2     ld   hl,$E200
541d: 11 10 e2     ld   de,$E210
5420: 01 10 00     ld   bc,$0010
5423: ed b0        ldir
5425: 3e 01        ld   a,$01
5427: 32 60 e0     ld   ($E060),a
542a: dd e5        push ix
542c: e1           pop  hl
542d: 11 00 e2     ld   de,$E200
5430: 01 08 00     ld   bc,$0008
5433: ed b0        ldir
5435: 11 08 e2     ld   de,$E208
5438: c3 c5 03     jp   $03C5
543b: 3e 02        ld   a,$02
543d: 32 60 e0     ld   ($E060),a
5440: dd e5        push ix
5442: e1           pop  hl
5443: 11 10 e2     ld   de,$E210
5446: 01 08 00     ld   bc,$0008
5449: ed b0        ldir
544b: 11 18 e2     ld   de,$E218
544e: c3 c5 03     jp   $03C5
5451: 20 20        jr   nz,$5473
5453: 20 20        jr   nz,$5475
5455: 20 20        jr   nz,$5477
5457: 20 20        jr   nz,$5479
5459: 20 20        jr   nz,$547B
545b: 20 20        jr   nz,$547D
545d: 20 20        jr   nz,$547F
545f: 20 20        jr   nz,$5481
5461: 20 20        jr   nz,$5483
5463: 20 41        jr   nz,$54A6
5465: 20 42        jr   nz,$54A9
5467: 20 43        jr   nz,$54AC
5469: 20 44        jr   nz,$54AF
546b: 20 45        jr   nz,$54B2
546d: 20 46        jr   nz,$54B5
546f: 20 47        jr   nz,$54B8
5471: 20 48        jr   nz,$54BB
5473: 20 49        jr   nz,$54BE
5475: 20 4a        jr   nz,$54C1
5477: 20 20        jr   nz,$5499
5479: 20 20        jr   nz,$549B
547b: 20 20        jr   nz,$549D
547d: 20 20        jr   nz,$549F
547f: 20 20        jr   nz,$54A1
5481: 20 20        jr   nz,$54A3
5483: 20 20        jr   nz,$54A5
5485: 20 20        jr   nz,$54A7
5487: 20 20        jr   nz,$54A9
5489: 20 4b        jr   nz,$54D6
548b: 20 4c        jr   nz,$54D9
548d: 20 4d        jr   nz,$54DC
548f: 20 4e        jr   nz,$54DF
5491: 20 4f        jr   nz,$54E2
5493: 20 50        jr   nz,$54E5
5495: 20 51        jr   nz,$54E8
5497: 20 52        jr   nz,$54EB
5499: 20 53        jr   nz,$54EE
549b: 20 54        jr   nz,$54F1
549d: 20 20        jr   nz,$54BF
549f: 20 20        jr   nz,$54C1
54a1: 20 20        jr   nz,$54C3
54a3: 20 20        jr   nz,$54C5
54a5: 20 20        jr   nz,$54C7
54a7: 20 20        jr   nz,$54C9
54a9: 20 20        jr   nz,$54CB
54ab: 20 20        jr   nz,$54CD
54ad: 20 20        jr   nz,$54CF
54af: 20 55        jr   nz,$5506
54b1: 20 56        jr   nz,$5509
54b3: 20 57        jr   nz,$550C
54b5: 20 58        jr   nz,$550F
54b7: 20 59        jr   nz,$5512
54b9: 20 5a        jr   nz,$5515
54bb: 20 2e        jr   nz,$54EB
54bd: 20 20        jr   nz,$54DF
54bf: 20 6d        jr   nz,$552E
54c1: 20 6c        jr   nz,$552F
54c3: 20 20        jr   nz,$54E5
54c5: 20 20        jr   nz,$54E7
54c7: 20 20        jr   nz,$54E9
54c9: 20 20        jr   nz,$54EB
54cb: 20 20        jr   nz,$54ED
54cd: 20 20        jr   nz,$54EF
54cf: 20 20        jr   nz,$54F1
54d1: 20 20        jr   nz,$54F3
54d3: 20 20        jr   nz,$54F5
54d5: 20 21        jr   nz,$54F8
54d7: 20 24        jr   nz,$54FD
54d9: 20 5c        jr   nz,$5537
54db: 20 3f        jr   nz,$551C
54dd: 20 6a        jr   nz,$5549
54df: 20 26        jr   nz,$5507
54e1: 20 2d        jr   nz,$5510
54e3: 20 22        jr   nz,$5507
54e5: 20 6f        jr   nz,$5556
54e7: 20 6e        jr   nz,$5557
54e9: dd 7e 0b     ld   a,(ix+$0b)
54ec: 87           add  a,a
54ed: 6f           ld   l,a
54ee: 26 00        ld   h,$00
54f0: 11 da 56     ld   de,$56DA
54f3: 19           add  hl,de
54f4: 5e           ld   e,(hl)
54f5: 23           inc  hl
54f6: 56           ld   d,(hl)
54f7: 3a 09 e0     ld   a,($E009)
54fa: e6 1f        and  $1F
54fc: 26 00        ld   h,$00
54fe: 6f           ld   l,a
54ff: 19           add  hl,de
5500: 7e           ld   a,(hl)
5501: a7           and  a
5502: c8           ret  z
5503: fd e5        push iy
5505: dd e5        push ix
5507: f5           push af
5508: cd 12 04     call $0412
550b: c3 52 55     jp   $5552
550e: f1           pop  af
550f: 3d           dec  a
5510: 87           add  a,a
5511: 5f           ld   e,a
5512: 16 00        ld   d,$00
5514: 21 58 55     ld   hl,$5558
5517: 19           add  hl,de
5518: 5e           ld   e,(hl)
5519: 23           inc  hl
551a: 56           ld   d,(hl)
551b: eb           ex   de,hl
551c: dd e5        push ix
551e: d1           pop  de
551f: 01 20 00     ld   bc,$0020
5522: ed b0        ldir
5524: fd e5        push iy
5526: e1           pop  hl
5527: dd 74 1a     ld   (ix+$1a),h
552a: dd 75 1b     ld   (ix+$1b),l
552d: dd e5        push ix
552f: fd e1        pop  iy
5531: dd e1        pop  ix
5533: dd 66 01     ld   h,(ix+$01)
5536: dd 6e 02     ld   l,(ix+$02)
5539: 11 08 00     ld   de,$0008
553c: 19           add  hl,de
553d: fd 74 01     ld   (iy+$01),h
5540: fd 75 02     ld   (iy+$02),l
5543: dd 66 03     ld   h,(ix+$03)
5546: dd 6e 04     ld   l,(ix+$04)
5549: fd 74 03     ld   (iy+$03),h
554c: fd 75 04     ld   (iy+$04),l
554f: fd e1        pop  iy
5551: c9           ret
5552: f1           pop  af
5553: dd e1        pop  ix
5555: fd e1        pop  iy
5557: c9           ret
5558: 66           ld   h,(hl)
5559: 55           ld   d,l
555a: 86           add  a,(hl)
555b: 55           ld   d,l
555c: a6           and  (hl)
555d: 55           ld   d,l
555e: c6 55        add  a,$55
5560: e6 55        and  $55
5562: 06 56        ld   b,$56
5564: 26 56        ld   h,$56
5566: 80           add  a,b
5567: 00           nop
5568: 00           nop
5569: 00           nop
556a: 00           nop
556b: 00           nop
556c: 00           nop
556d: 00           nop
556e: 00           nop
556f: 00           nop
5570: 01 00 09     ld   bc,$0900
5573: 03           inc  bc
5574: 00           nop
5575: 00           nop
5576: 06 06        ld   b,$06
5578: 00           nop
5579: 00           nop
557a: 00           nop
557b: 00           nop
557c: 00           nop
557d: 00           nop
557e: a0           and  b
557f: ea 00 00     jp   pe,$0000
5582: d4 56 41     call nc,$4156
5585: 56           ld   d,(hl)
5586: 80           add  a,b
5587: 00           nop
5588: 00           nop
5589: 00           nop
558a: 00           nop
558b: 00           nop
558c: 00           nop
558d: 00           nop
558e: 00           nop
558f: 00           nop
5590: 01 00 09     ld   bc,$0900
5593: 04           inc  b
5594: 00           nop
5595: 00           nop
5596: 06 06        ld   b,$06
5598: 00           nop
5599: 00           nop
559a: 00           nop
559b: 00           nop
559c: 00           nop
559d: 00           nop
559e: a0           and  b
559f: ea 00 00     jp   pe,$0000
55a2: d4 56 56     call nc,$5656
55a5: 56           ld   d,(hl)
55a6: 80           add  a,b
55a7: 00           nop
55a8: 00           nop
55a9: 00           nop
55aa: 00           nop
55ab: 00           nop
55ac: 00           nop
55ad: 00           nop
55ae: 00           nop
55af: 00           nop
55b0: 01 00 09     ld   bc,$0900
55b3: 05           dec  b
55b4: 00           nop
55b5: 00           nop
55b6: 06 06        ld   b,$06
55b8: 00           nop
55b9: 00           nop
55ba: 00           nop
55bb: 00           nop
55bc: 00           nop
55bd: 00           nop
55be: a0           and  b
55bf: ea 00 00     jp   pe,$0000
55c2: d4 56 6b     call nc,$6B56
55c5: 56           ld   d,(hl)
55c6: 80           add  a,b
55c7: 00           nop
55c8: 00           nop
55c9: 00           nop
55ca: 00           nop
55cb: 00           nop
55cc: 00           nop
55cd: 00           nop
55ce: 00           nop
55cf: 00           nop
55d0: 01 00 09     ld   bc,$0900
55d3: 06 00        ld   b,$00
55d5: 00           nop
55d6: 06 06        ld   b,$06
55d8: 00           nop
55d9: 00           nop
55da: 00           nop
55db: 00           nop
55dc: 00           nop
55dd: 00           nop
55de: a0           and  b
55df: ea 00 00     jp   pe,$0000
55e2: d4 56 80     call nc,$8056
55e5: 56           ld   d,(hl)
55e6: 80           add  a,b
55e7: 00           nop
55e8: 00           nop
55e9: 00           nop
55ea: 00           nop
55eb: 00           nop
55ec: 00           nop
55ed: 00           nop
55ee: 00           nop
55ef: 00           nop
55f0: 01 00 09     ld   bc,$0900
55f3: 07           rlca
55f4: 00           nop
55f5: 00           nop
55f6: 06 06        ld   b,$06
55f8: 00           nop
55f9: 00           nop
55fa: 00           nop
55fb: 00           nop
55fc: 00           nop
55fd: 00           nop
55fe: a0           and  b
55ff: ea 00 00     jp   pe,$0000
5602: d4 56 95     call nc,$9556
5605: 56           ld   d,(hl)
5606: 80           add  a,b
5607: 00           nop
5608: 00           nop
5609: 00           nop
560a: 00           nop
560b: 00           nop
560c: 00           nop
560d: 00           nop
560e: 00           nop
560f: 00           nop
5610: 01 00 09     ld   bc,$0900
5613: 08           ex   af,af'
5614: 00           nop
5615: 00           nop
5616: 06 06        ld   b,$06
5618: 00           nop
5619: 00           nop
561a: 00           nop
561b: 00           nop
561c: 00           nop
561d: 00           nop
561e: a0           and  b
561f: ea 00 00     jp   pe,$0000
5622: d4 56 aa     call nc,$AA56
5625: 56           ld   d,(hl)
5626: 80           add  a,b
5627: 00           nop
5628: 00           nop
5629: 00           nop
562a: 00           nop
562b: 00           nop
562c: 00           nop
562d: 00           nop
562e: 00           nop
562f: 00           nop
5630: 01 00 09     ld   bc,$0900
5633: 09           add  hl,bc
5634: 00           nop
5635: 00           nop
5636: 06 06        ld   b,$06
5638: 00           nop
5639: 00           nop
563a: 00           nop
563b: 00           nop
563c: 00           nop
563d: 00           nop
563e: a0           and  b
563f: ea 00 00     jp   pe,$0000
5642: d4 56 bf     call nc,$BF56
5645: 56           ld   d,(hl)
5646: 10 00        djnz $5648
5648: 26 00        ld   h,$00
564a: ff           rst  $38
564b: 10 00        djnz $564D
564d: 26 00        ld   h,$00
564f: 01 08 00     ld   bc,$0008
5652: 26 00        ld   h,$00
5654: 02           ld   (bc),a
5655: c8           ret  z
5656: 00           nop
5657: 26 00        ld   h,$00
5659: 00           nop
565a: fe 10        cp   $10
565c: 01 26 00     ld   bc,$0026
565f: ff           rst  $38
5660: 10 01        djnz $5663
5662: 26 00        ld   h,$00
5664: 01 08 01     ld   bc,$0108
5667: 26 00        ld   h,$00
5669: 02           ld   (bc),a
566a: c8           ret  z
566b: 01 26 00     ld   bc,$0026
566e: 00           nop
566f: fe 10        cp   $10
5671: 02           ld   (bc),a
5672: 26 00        ld   h,$00
5674: ff           rst  $38
5675: 10 02        djnz $5679
5677: 26 00        ld   h,$00
5679: 01 08 02     ld   bc,$0208
567c: 26 00        ld   h,$00
567e: 02           ld   (bc),a
567f: c8           ret  z
5680: 02           ld   (bc),a
5681: 26 00        ld   h,$00
5683: 00           nop
5684: fe 10        cp   $10
5686: 03           inc  bc
5687: 26 00        ld   h,$00
5689: ff           rst  $38
568a: 10 03        djnz $568F
568c: 26 00        ld   h,$00
568e: 01 08 03     ld   bc,$0308
5691: 26 00        ld   h,$00
5693: 02           ld   (bc),a
5694: c8           ret  z
5695: 03           inc  bc
5696: 26 00        ld   h,$00
5698: 00           nop
5699: fe 10        cp   $10
569b: 04           inc  b
569c: 26 00        ld   h,$00
569e: ff           rst  $38
569f: 10 04        djnz $56A5
56a1: 26 00        ld   h,$00
56a3: 01 08 04     ld   bc,$0408
56a6: 26 00        ld   h,$00
56a8: 02           ld   (bc),a
56a9: c8           ret  z
56aa: 04           inc  b
56ab: 26 00        ld   h,$00
56ad: 00           nop
56ae: fe 10        cp   $10
56b0: 05           dec  b
56b1: 26 00        ld   h,$00
56b3: ff           rst  $38
56b4: 10 05        djnz $56BB
56b6: 26 00        ld   h,$00
56b8: 01 08 05     ld   bc,$0508
56bb: 26 00        ld   h,$00
56bd: 02           ld   (bc),a
56be: c8           ret  z
56bf: 05           dec  b
56c0: 26 00        ld   h,$00
56c2: 00           nop
56c3: fe 10        cp   $10
56c5: 06 26        ld   b,$26
56c7: 00           nop
56c8: ff           rst  $38
56c9: 10 06        djnz $56D1
56cb: 26 00        ld   h,$00
56cd: 01 08 06     ld   bc,$0608
56d0: 26 00        ld   h,$00
56d2: 02           ld   (bc),a
56d3: c8           ret  z
56d4: 06 26        ld   b,$26
56d6: 00           nop
56d7: 00           nop
56d8: fe fe        cp   $FE
56da: 92           sub  d
56db: 59           ld   e,c
56dc: 12           ld   (de),a
56dd: 57           ld   d,a
56de: 32 57 52     ld   ($5257),a
56e1: 57           ld   d,a
56e2: 72           ld   (hl),d
56e3: 57           ld   d,a
56e4: 92           sub  d
56e5: 57           ld   d,a
56e6: b2           or   d
56e7: 57           ld   d,a
56e8: d2 57 f2     jp   nc,$F257
56eb: 57           ld   d,a
56ec: 12           ld   (de),a
56ed: 58           ld   e,b
56ee: 32 58 52     ld   ($5258),a
56f1: 58           ld   e,b
56f2: 72           ld   (hl),d
56f3: 58           ld   e,b
56f4: 92           sub  d
56f5: 58           ld   e,b
56f6: b2           or   d
56f7: 58           ld   e,b
56f8: 92           sub  d
56f9: 59           ld   e,c
56fa: 92           sub  d
56fb: 59           ld   e,c
56fc: 92           sub  d
56fd: 59           ld   e,c
56fe: 92           sub  d
56ff: 59           ld   e,c
5700: d2 58 f2     jp   nc,$F258
5703: 58           ld   e,b
5704: 12           ld   (de),a
5705: 59           ld   e,c
5706: 92           sub  d
5707: 59           ld   e,c
5708: 92           sub  d
5709: 59           ld   e,c
570a: 32 59 52     ld   ($5259),a
570d: 59           ld   e,c
570e: 92           sub  d
570f: 59           ld   e,c
5710: 72           ld   (hl),d
5711: 59           ld   e,c
5712: 01 01 01     ld   bc,$0101
5715: 01 01 01     ld   bc,$0101
5718: 01 01 01     ld   bc,$0101
571b: 01 01 01     ld   bc,$0101
571e: 01 01 01     ld   bc,$0101
5721: 01 01 01     ld   bc,$0101
5724: 01 01 01     ld   bc,$0101
5727: 01 01 01     ld   bc,$0101
572a: 01 01 01     ld   bc,$0101
572d: 01 01 01     ld   bc,$0101
5730: 01 01 02     ld   bc,$0201
5733: 01 01 01     ld   bc,$0101
5736: 01 01 01     ld   bc,$0101
5739: 02           ld   (bc),a
573a: 01 01 02     ld   bc,$0201
573d: 01 02 01     ld   bc,$0102
5740: 01 01 01     ld   bc,$0101
5743: 01 02 01     ld   bc,$0102
5746: 02           ld   (bc),a
5747: 01 01 01     ld   bc,$0101
574a: 02           ld   (bc),a
574b: 01 01 01     ld   bc,$0101
574e: 01 01 01     ld   bc,$0101
5751: 02           ld   (bc),a
5752: 03           inc  bc
5753: 03           inc  bc
5754: 03           inc  bc
5755: 03           inc  bc
5756: 03           inc  bc
5757: 03           inc  bc
5758: 03           inc  bc
5759: 03           inc  bc
575a: 02           ld   (bc),a
575b: 03           inc  bc
575c: 02           ld   (bc),a
575d: 03           inc  bc
575e: 02           ld   (bc),a
575f: 03           inc  bc
5760: 02           ld   (bc),a
5761: 03           inc  bc
5762: 03           inc  bc
5763: 03           inc  bc
5764: 03           inc  bc
5765: 03           inc  bc
5766: 03           inc  bc
5767: 02           ld   (bc),a
5768: 03           inc  bc
5769: 02           ld   (bc),a
576a: 02           ld   (bc),a
576b: 03           inc  bc
576c: 02           ld   (bc),a
576d: 03           inc  bc
576e: 02           ld   (bc),a
576f: 03           inc  bc
5770: 02           ld   (bc),a
5771: 03           inc  bc
5772: 02           ld   (bc),a
5773: 03           inc  bc
5774: 01 01 02     ld   bc,$0201
5777: 02           ld   (bc),a
5778: 02           ld   (bc),a
5779: 02           ld   (bc),a
577a: 03           inc  bc
577b: 02           ld   (bc),a
577c: 03           inc  bc
577d: 03           inc  bc
577e: 02           ld   (bc),a
577f: 02           ld   (bc),a
5780: 03           inc  bc
5781: 03           inc  bc
5782: 03           inc  bc
5783: 03           inc  bc
5784: 02           ld   (bc),a
5785: 01 01 03     ld   bc,$0301
5788: 02           ld   (bc),a
5789: 03           inc  bc
578a: 03           inc  bc
578b: 03           inc  bc
578c: 03           inc  bc
578d: 02           ld   (bc),a
578e: 03           inc  bc
578f: 03           inc  bc
5790: 03           inc  bc
5791: 02           ld   (bc),a
5792: 03           inc  bc
5793: 04           inc  b
5794: 05           dec  b
5795: 05           dec  b
5796: 04           inc  b
5797: 00           nop
5798: 03           inc  bc
5799: 04           inc  b
579a: 00           nop
579b: 03           inc  bc
579c: 04           inc  b
579d: 03           inc  bc
579e: 04           inc  b
579f: 03           inc  bc
57a0: 05           dec  b
57a1: 00           nop
57a2: 04           inc  b
57a3: 03           inc  bc
57a4: 04           inc  b
57a5: 03           inc  bc
57a6: 03           inc  bc
57a7: 04           inc  b
57a8: 04           inc  b
57a9: 04           inc  b
57aa: 03           inc  bc
57ab: 04           inc  b
57ac: 04           inc  b
57ad: 04           inc  b
57ae: 04           inc  b
57af: 05           dec  b
57b0: 05           dec  b
57b1: 03           inc  bc
57b2: 03           inc  bc
57b3: 05           dec  b
57b4: 05           dec  b
57b5: 05           dec  b
57b6: 03           inc  bc
57b7: 05           dec  b
57b8: 04           inc  b
57b9: 05           dec  b
57ba: 03           inc  bc
57bb: 05           dec  b
57bc: 05           dec  b
57bd: 05           dec  b
57be: 05           dec  b
57bf: 05           dec  b
57c0: 05           dec  b
57c1: 04           inc  b
57c2: 03           inc  bc
57c3: 06 03        ld   b,$03
57c5: 03           inc  bc
57c6: 05           dec  b
57c7: 05           dec  b
57c8: 05           dec  b
57c9: 05           dec  b
57ca: 03           inc  bc
57cb: 03           inc  bc
57cc: 05           dec  b
57cd: 05           dec  b
57ce: 03           inc  bc
57cf: 05           dec  b
57d0: 05           dec  b
57d1: 05           dec  b
57d2: 05           dec  b
57d3: 04           inc  b
57d4: 03           inc  bc
57d5: 04           inc  b
57d6: 03           inc  bc
57d7: 04           inc  b
57d8: 05           dec  b
57d9: 04           inc  b
57da: 04           inc  b
57db: 03           inc  bc
57dc: 04           inc  b
57dd: 05           dec  b
57de: 04           inc  b
57df: 03           inc  bc
57e0: 04           inc  b
57e1: 03           inc  bc
57e2: 05           dec  b
57e3: 04           inc  b
57e4: 05           dec  b
57e5: 04           inc  b
57e6: 03           inc  bc
57e7: 04           inc  b
57e8: 05           dec  b
57e9: 04           inc  b
57ea: 04           inc  b
57eb: 03           inc  bc
57ec: 04           inc  b
57ed: 03           inc  bc
57ee: 04           inc  b
57ef: 05           dec  b
57f0: 04           inc  b
57f1: 03           inc  bc
57f2: 04           inc  b
57f3: 05           dec  b
57f4: 04           inc  b
57f5: 05           dec  b
57f6: 04           inc  b
57f7: 05           dec  b
57f8: 04           inc  b
57f9: 05           dec  b
57fa: 05           dec  b
57fb: 05           dec  b
57fc: 05           dec  b
57fd: 06 06        ld   b,$06
57ff: 04           inc  b
5800: 06 04        ld   b,$04
5802: 04           inc  b
5803: 06 06        ld   b,$06
5805: 05           dec  b
5806: 06 06        ld   b,$06
5808: 04           inc  b
5809: 05           dec  b
580a: 05           dec  b
580b: 05           dec  b
580c: 05           dec  b
580d: 05           dec  b
580e: 04           inc  b
580f: 04           inc  b
5810: 04           inc  b
5811: 04           inc  b
5812: 03           inc  bc
5813: 02           ld   (bc),a
5814: 03           inc  bc
5815: 02           ld   (bc),a
5816: 03           inc  bc
5817: 02           ld   (bc),a
5818: 03           inc  bc
5819: 02           ld   (bc),a
581a: 02           ld   (bc),a
581b: 03           inc  bc
581c: 02           ld   (bc),a
581d: 03           inc  bc
581e: 02           ld   (bc),a
581f: 03           inc  bc
5820: 02           ld   (bc),a
5821: 03           inc  bc
5822: 03           inc  bc
5823: 02           ld   (bc),a
5824: 03           inc  bc
5825: 02           ld   (bc),a
5826: 03           inc  bc
5827: 02           ld   (bc),a
5828: 03           inc  bc
5829: 02           ld   (bc),a
582a: 02           ld   (bc),a
582b: 03           inc  bc
582c: 02           ld   (bc),a
582d: 03           inc  bc
582e: 02           ld   (bc),a
582f: 03           inc  bc
5830: 02           ld   (bc),a
5831: 03           inc  bc
5832: 03           inc  bc
5833: 04           inc  b
5834: 03           inc  bc
5835: 04           inc  b
5836: 03           inc  bc
5837: 04           inc  b
5838: 03           inc  bc
5839: 04           inc  b
583a: 04           inc  b
583b: 05           dec  b
583c: 04           inc  b
583d: 03           inc  bc
583e: 04           inc  b
583f: 03           inc  bc
5840: 04           inc  b
5841: 05           dec  b
5842: 03           inc  bc
5843: 04           inc  b
5844: 03           inc  bc
5845: 04           inc  b
5846: 03           inc  bc
5847: 04           inc  b
5848: 03           inc  bc
5849: 04           inc  b
584a: 04           inc  b
584b: 03           inc  bc
584c: 04           inc  b
584d: 05           dec  b
584e: 04           inc  b
584f: 05           dec  b
5850: 04           inc  b
5851: 03           inc  bc
5852: 05           dec  b
5853: 05           dec  b
5854: 05           dec  b
5855: 05           dec  b
5856: 05           dec  b
5857: 05           dec  b
5858: 05           dec  b
5859: 05           dec  b
585a: 06 05        ld   b,$05
585c: 05           dec  b
585d: 05           dec  b
585e: 06 05        ld   b,$05
5860: 06 05        ld   b,$05
5862: 05           dec  b
5863: 05           dec  b
5864: 06 05        ld   b,$05
5866: 05           dec  b
5867: 05           dec  b
5868: 05           dec  b
5869: 05           dec  b
586a: 05           dec  b
586b: 05           dec  b
586c: 05           dec  b
586d: 05           dec  b
586e: 05           dec  b
586f: 05           dec  b
5870: 05           dec  b
5871: 05           dec  b
5872: 05           dec  b
5873: 05           dec  b
5874: 05           dec  b
5875: 05           dec  b
5876: 05           dec  b
5877: 05           dec  b
5878: 05           dec  b
5879: 05           dec  b
587a: 05           dec  b
587b: 05           dec  b
587c: 05           dec  b
587d: 05           dec  b
587e: 05           dec  b
587f: 05           dec  b
5880: 05           dec  b
5881: 05           dec  b
5882: 05           dec  b
5883: 05           dec  b
5884: 05           dec  b
5885: 05           dec  b
5886: 05           dec  b
5887: 05           dec  b
5888: 05           dec  b
5889: 05           dec  b
588a: 05           dec  b
588b: 05           dec  b
588c: 05           dec  b
588d: 05           dec  b
588e: 05           dec  b
588f: 05           dec  b
5890: 05           dec  b
5891: 05           dec  b
5892: 06 05        ld   b,$05
5894: 06 05        ld   b,$05
5896: 06 05        ld   b,$05
5898: 06 05        ld   b,$05
589a: 05           dec  b
589b: 05           dec  b
589c: 05           dec  b
589d: 05           dec  b
589e: 06 06        ld   b,$06
58a0: 06 06        ld   b,$06
58a2: 06 05        ld   b,$05
58a4: 06 05        ld   b,$05
58a6: 06 05        ld   b,$05
58a8: 06 05        ld   b,$05
58aa: 05           dec  b
58ab: 05           dec  b
58ac: 05           dec  b
58ad: 05           dec  b
58ae: 06 06        ld   b,$06
58b0: 06 06        ld   b,$06
58b2: 04           inc  b
58b3: 05           dec  b
58b4: 04           inc  b
58b5: 04           inc  b
58b6: 04           inc  b
58b7: 05           dec  b
58b8: 04           inc  b
58b9: 04           inc  b
58ba: 04           inc  b
58bb: 04           inc  b
58bc: 05           dec  b
58bd: 04           inc  b
58be: 04           inc  b
58bf: 04           inc  b
58c0: 04           inc  b
58c1: 05           dec  b
58c2: 04           inc  b
58c3: 04           inc  b
58c4: 03           inc  bc
58c5: 05           dec  b
58c6: 04           inc  b
58c7: 04           inc  b
58c8: 05           dec  b
58c9: 04           inc  b
58ca: 04           inc  b
58cb: 04           inc  b
58cc: 03           inc  bc
58cd: 04           inc  b
58ce: 05           dec  b
58cf: 04           inc  b
58d0: 04           inc  b
58d1: 05           dec  b
58d2: 05           dec  b
58d3: 04           inc  b
58d4: 05           dec  b
58d5: 06 05        ld   b,$05
58d7: 04           inc  b
58d8: 05           dec  b
58d9: 06 05        ld   b,$05
58db: 04           inc  b
58dc: 05           dec  b
58dd: 06 05        ld   b,$05
58df: 04           inc  b
58e0: 05           dec  b
58e1: 06 04        ld   b,$04
58e3: 04           inc  b
58e4: 05           dec  b
58e5: 06 04        ld   b,$04
58e7: 04           inc  b
58e8: 05           dec  b
58e9: 06 04        ld   b,$04
58eb: 04           inc  b
58ec: 05           dec  b
58ed: 06 04        ld   b,$04
58ef: 04           inc  b
58f0: 05           dec  b
58f1: 06 06        ld   b,$06
58f3: 06 06        ld   b,$06
58f5: 06 06        ld   b,$06
58f7: 06 06        ld   b,$06
58f9: 06 06        ld   b,$06
58fb: 06 06        ld   b,$06
58fd: 06 06        ld   b,$06
58ff: 06 06        ld   b,$06
5901: 06 06        ld   b,$06
5903: 06 06        ld   b,$06
5905: 06 06        ld   b,$06
5907: 06 06        ld   b,$06
5909: 06 06        ld   b,$06
590b: 06 06        ld   b,$06
590d: 06 06        ld   b,$06
590f: 06 06        ld   b,$06
5911: 06 06        ld   b,$06
5913: 07           rlca
5914: 06 07        ld   b,$07
5916: 06 07        ld   b,$07
5918: 06 06        ld   b,$06
591a: 06 06        ld   b,$06
591c: 07           rlca
591d: 06 07        ld   b,$07
591f: 07           rlca
5920: 07           rlca
5921: 07           rlca
5922: 06 06        ld   b,$06
5924: 06 07        ld   b,$07
5926: 06 07        ld   b,$07
5928: 06 06        ld   b,$06
592a: 07           rlca
592b: 07           rlca
592c: 06 06        ld   b,$06
592e: 06 06        ld   b,$06
5930: 06 06        ld   b,$06
5932: 00           nop
5933: 01 01 00     ld   bc,$0001
5936: 02           ld   (bc),a
5937: 02           ld   (bc),a
5938: 00           nop
5939: 00           nop
593a: 00           nop
593b: 01 01 00     ld   bc,$0001
593e: 02           ld   (bc),a
593f: 02           ld   (bc),a
5940: 00           nop
5941: 00           nop
5942: 00           nop
5943: 01 01 00     ld   bc,$0001
5946: 02           ld   (bc),a
5947: 02           ld   (bc),a
5948: 00           nop
5949: 00           nop
594a: 00           nop
594b: 01 01 00     ld   bc,$0001
594e: 02           ld   (bc),a
594f: 02           ld   (bc),a
5950: 00           nop
5951: 00           nop
5952: 03           inc  bc
5953: 05           dec  b
5954: 03           inc  bc
5955: 03           inc  bc
5956: 04           inc  b
5957: 03           inc  bc
5958: 03           inc  bc
5959: 05           dec  b
595a: 03           inc  bc
595b: 04           inc  b
595c: 04           inc  b
595d: 03           inc  bc
595e: 03           inc  bc
595f: 03           inc  bc
5960: 05           dec  b
5961: 03           inc  bc
5962: 04           inc  b
5963: 03           inc  bc
5964: 03           inc  bc
5965: 05           dec  b
5966: 03           inc  bc
5967: 05           dec  b
5968: 03           inc  bc
5969: 04           inc  b
596a: 03           inc  bc
596b: 05           dec  b
596c: 03           inc  bc
596d: 03           inc  bc
596e: 04           inc  b
596f: 04           inc  b
5970: 04           inc  b
5971: 03           inc  bc
5972: 04           inc  b
5973: 05           dec  b
5974: 06 05        ld   b,$05
5976: 05           dec  b
5977: 05           dec  b
5978: 05           dec  b
5979: 06 05        ld   b,$05
597b: 05           dec  b
597c: 05           dec  b
597d: 05           dec  b
597e: 06 04        ld   b,$04
5980: 05           dec  b
5981: 06 04        ld   b,$04
5983: 06 05        ld   b,$05
5985: 06 04        ld   b,$04
5987: 05           dec  b
5988: 06 05        ld   b,$05
598a: 05           dec  b
598b: 05           dec  b
598c: 05           dec  b
598d: 05           dec  b
598e: 06 05        ld   b,$05
5990: 05           dec  b
5991: 05           dec  b
5992: 00           nop
5993: 00           nop
5994: 00           nop
5995: 00           nop
5996: 00           nop
5997: 00           nop
5998: 00           nop
5999: 00           nop
599a: 00           nop
599b: 00           nop
599c: 00           nop
599d: 00           nop
599e: 00           nop
599f: 00           nop
59a0: 00           nop
59a1: 00           nop
59a2: 00           nop
59a3: 00           nop
59a4: 00           nop
59a5: 00           nop
59a6: 00           nop
59a7: 00           nop
59a8: 00           nop
59a9: 00           nop
59aa: 00           nop
59ab: 00           nop
59ac: 00           nop
59ad: 00           nop
59ae: 00           nop
59af: 00           nop
59b0: 00           nop
59b1: 00           nop
59b2: 21 02 fe     ld   hl,$FE02
59b5: 11 04 00     ld   de,$0004
59b8: 06 71        ld   b,$71
59ba: 36 00        ld   (hl),$00
59bc: 19           add  hl,de
59bd: 10 fb        djnz $59BA
59bf: 21 20 f5     ld   hl,$F520
59c2: 11 21 f5     ld   de,$F521
59c5: 01 df 08     ld   bc,$08DF
59c8: 36 00        ld   (hl),$00
59ca: ed b0        ldir
59cc: 21 b8 d0     ld   hl,$D0B8
59cf: 11 b9 d0     ld   de,$D0B9
59d2: 01 06 00     ld   bc,$0006
59d5: 36 20        ld   (hl),$20
59d7: ed b0        ldir
59d9: 21 b8 d4     ld   hl,$D4B8
59dc: 11 b9 d4     ld   de,$D4B9
59df: 01 06 00     ld   bc,$0006
59e2: 36 00        ld   (hl),$00
59e4: ed b0        ldir
59e6: 21 d8 d0     ld   hl,$D0D8
59e9: 11 d9 d0     ld   de,$D0D9
59ec: 01 06 00     ld   bc,$0006
59ef: 36 20        ld   (hl),$20
59f1: ed b0        ldir
59f3: 21 d8 d4     ld   hl,$D4D8
59f6: 11 d9 d4     ld   de,$D4D9
59f9: 01 06 00     ld   bc,$0006
59fc: 36 00        ld   (hl),$00
59fe: ed b0        ldir
5a00: 3a a1 f3     ld   a,($F3A1)
5a03: 87           add  a,a
5a04: 5f           ld   e,a
5a05: 16 00        ld   d,$00
5a07: 21 b6 5d     ld   hl,$5DB6
5a0a: 19           add  hl,de
5a0b: 46           ld   b,(hl)
5a0c: 50           ld   d,b
5a0d: 23           inc  hl
5a0e: 5e           ld   e,(hl)
5a0f: cd 88 5d     call $5D88
5a12: 3e 04        ld   a,$04
5a14: d3 01        out  ($01),a
5a16: cd c6 5d     call $5DC6
5a19: 3a e3 e0     ld   a,($E0E3)
5a1c: d3 01        out  ($01),a
5a1e: cd fd 03     call $03FD
5a21: 3a a1 f3     ld   a,($F3A1)
5a24: 5f           ld   e,a
5a25: 16 00        ld   d,$00
5a27: 21 30 5a     ld   hl,$5A30
5a2a: 19           add  hl,de
5a2b: 7e           ld   a,(hl)
5a2c: cd e2 03     call $03E2
5a2f: c9           ret
5a30: 29           add  hl,hl
5a31: 29           add  hl,hl
5a32: 2a 29 29     ld   hl,($2929)
5a35: 2a 29 2b     ld   hl,($2B29)
5a38: af           xor  a
5a39: 32 15 e9     ld   ($E915),a
5a3c: 32 18 e9     ld   ($E918),a
5a3f: 3e 01        ld   a,$01
5a41: 32 2f e0     ld   ($E02F),a
5a44: 3e 01        ld   a,$01
5a46: cd 09 01     call $0109
5a49: 3e 03        ld   a,$03
5a4b: cd 09 01     call $0109
5a4e: c9           ret
5a4f: cd fd 03     call $03FD
5a52: 06 32        ld   b,$32
5a54: 3a a1 f3     ld   a,($F3A1)
5a57: fe 07        cp   $07
5a59: 38 02        jr   c,$5A5D
5a5b: 06 33        ld   b,$33
5a5d: 78           ld   a,b
5a5e: cd e2 03     call $03E2
5a61: 21 02 fe     ld   hl,$FE02
5a64: 11 04 00     ld   de,$0004
5a67: 06 71        ld   b,$71
5a69: 36 00        ld   (hl),$00
5a6b: 19           add  hl,de
5a6c: 10 fb        djnz $5A69
5a6e: 21 20 f5     ld   hl,$F520
5a71: 11 21 f5     ld   de,$F521
5a74: 01 df 08     ld   bc,$08DF
5a77: 36 00        ld   (hl),$00
5a79: ed b0        ldir
5a7b: af           xor  a
5a7c: 32 0d e9     ld   ($E90D),a
5a7f: 3a 0e e9     ld   a,($E90E)
5a82: a7           and  a
5a83: 20 05        jr   nz,$5A8A
5a85: 3e 01        ld   a,$01
5a87: 32 0e e9     ld   ($E90E),a
5a8a: dd 21 00 f4  ld   ix,$F400
5a8e: dd 7e 18     ld   a,(ix+$18)
5a91: dd b6 12     or   (ix+$12)
5a94: c2 2b 19     jp   nz,$192B
5a97: dd 7e 19     ld   a,(ix+$19)
5a9a: a7           and  a
5a9b: 28 0f        jr   z,$5AAC
5a9d: af           xor  a
5a9e: 32 04 e9     ld   ($E904),a
5aa1: 32 03 e9     ld   ($E903),a
5aa4: 3e 04        ld   a,$04
5aa6: 32 e8 e0     ld   ($E0E8),a
5aa9: c3 2b 19     jp   $192B
5aac: af           xor  a
5aad: 32 2f e0     ld   ($E02F),a
5ab0: 32 0e e9     ld   ($E90E),a
5ab3: 32 c6 ff     ld   ($FFC6),a
5ab6: 32 d6 ff     ld   ($FFD6),a
5ab9: 32 da ff     ld   ($FFDA),a
5abc: 32 de ff     ld   ($FFDE),a
5abf: 32 e2 ff     ld   ($FFE2),a
5ac2: 32 e6 ff     ld   ($FFE6),a
5ac5: 32 ea ff     ld   ($FFEA),a
5ac8: fd 21 ec ff  ld   iy,$FFEC
5acc: 21 10 5d     ld   hl,$5D10
5acf: 3a ad f3     ld   a,($F3AD)
5ad2: a7           and  a
5ad3: 20 0e        jr   nz,$5AE3
5ad5: 3e 02        ld   a,$02
5ad7: 32 ad f3     ld   ($F3AD),a
5ada: cd 00 03     call $0300
5add: cd 3c 19     call $193C
5ae0: 21 14 5d     ld   hl,$5D14
5ae3: 7e           ld   a,(hl)
5ae4: fe 40        cp   $40
5ae6: ca 12 5b     jp   z,$5B12
5ae9: fd 77 04     ld   (iy+$04),a
5aec: 3c           inc  a
5aed: fd 77 00     ld   (iy+$00),a
5af0: c6 07        add  a,$07
5af2: fd 77 0c     ld   (iy+$0c),a
5af5: 3c           inc  a
5af6: fd 77 08     ld   (iy+$08),a
5af9: 23           inc  hl
5afa: 7e           ld   a,(hl)
5afb: f6 08        or   $08
5afd: fd 77 01     ld   (iy+$01),a
5b00: fd 77 05     ld   (iy+$05),a
5b03: fd 77 09     ld   (iy+$09),a
5b06: fd 77 0d     ld   (iy+$0d),a
5b09: 23           inc  hl
5b0a: 7e           ld   a,(hl)
5b0b: cd 47 03     call $0347
5b0e: 23           inc  hl
5b0f: c3 e3 5a     jp   $5AE3
5b12: fd 36 04 94  ld   (iy+$04),$94
5b16: fd 36 00 95  ld   (iy+$00),$95
5b1a: fd 36 0c 9c  ld   (iy+$0c),$9C
5b1e: fd 36 08 9d  ld   (iy+$08),$9D
5b22: 3a ac f3     ld   a,($F3AC)
5b25: 5f           ld   e,a
5b26: 16 00        ld   d,$00
5b28: 21 63 5d     ld   hl,$5D63
5b2b: 19           add  hl,de
5b2c: 7e           ld   a,(hl)
5b2d: 32 d4 ff     ld   ($FFD4),a
5b30: fd 7e 03     ld   a,(iy+$03)
5b33: 32 d7 ff     ld   ($FFD7),a
5b36: fd 7e 02     ld   a,(iy+$02)
5b39: c6 08        add  a,$08
5b3b: 32 d6 ff     ld   ($FFD6),a
5b3e: 06 28        ld   b,$28
5b40: 3a ac f3     ld   a,($F3AC)
5b43: fe 04        cp   $04
5b45: 20 02        jr   nz,$5B49
5b47: 06 2e        ld   b,$2E
5b49: 78           ld   a,b
5b4a: 32 d5 ff     ld   ($FFD5),a
5b4d: 3e 14        ld   a,$14
5b4f: cd 47 03     call $0347
5b52: fd 36 04 96  ld   (iy+$04),$96
5b56: fd 36 00 97  ld   (iy+$00),$97
5b5a: fd 36 0c 9e  ld   (iy+$0c),$9E
5b5e: fd 36 08 9f  ld   (iy+$08),$9F
5b62: 3a ac f3     ld   a,($F3AC)
5b65: 5f           ld   e,a
5b66: 16 00        ld   d,$00
5b68: 21 68 5d     ld   hl,$5D68
5b6b: 19           add  hl,de
5b6c: 7e           ld   a,(hl)
5b6d: 32 d4 ff     ld   ($FFD4),a
5b70: 3e 79        ld   a,$79
5b72: 32 d8 ff     ld   ($FFD8),a
5b75: fd 7e 03     ld   a,(iy+$03)
5b78: 32 d7 ff     ld   ($FFD7),a
5b7b: 32 db ff     ld   ($FFDB),a
5b7e: fd 7e 02     ld   a,(iy+$02)
5b81: c6 f8        add  a,$F8
5b83: 32 d6 ff     ld   ($FFD6),a
5b86: c6 f8        add  a,$F8
5b88: 32 da ff     ld   ($FFDA),a
5b8b: af           xor  a
5b8c: 32 d9 ff     ld   ($FFD9),a
5b8f: 06 28        ld   b,$28
5b91: 3a ac f3     ld   a,($F3AC)
5b94: fe 04        cp   $04
5b96: 20 02        jr   nz,$5B9A
5b98: 06 2e        ld   b,$2E
5b9a: 78           ld   a,b
5b9b: 32 d5 ff     ld   ($FFD5),a
5b9e: 3a 09 e0     ld   a,($E009)
5ba1: e6 0f        and  $0F
5ba3: 32 70 e0     ld   ($E070),a
5ba6: d3 07        out  ($07),a
5ba8: cd 20 03     call $0320
5bab: e5           push hl
5bac: 21 af 5b     ld   hl,$5BAF
5baf: d5           push de
5bb0: 3a 70 e0     ld   a,($E070)
5bb3: 5f           ld   e,a
5bb4: 16 00        ld   d,$00
5bb6: 19           add  hl,de
5bb7: 56           ld   d,(hl)
5bb8: db 07        in   a,($07)
5bba: ba           cp   d
5bbb: 00           nop
5bbc: 00           nop
5bbd: d1           pop  de
5bbe: e1           pop  hl
5bbf: 3a a1 f3     ld   a,($F3A1)
5bc2: fe 07        cp   $07
5bc4: ca 98 7b     jp   z,$7B98
5bc7: af           xor  a
5bc8: 32 da ff     ld   ($FFDA),a
5bcb: 3e 54        ld   a,$54
5bcd: fd 36 04 54  ld   (iy+$04),$54
5bd1: fd 36 00 55  ld   (iy+$00),$55
5bd5: fd 36 0c 5c  ld   (iy+$0c),$5C
5bd9: fd 36 08 5d  ld   (iy+$08),$5D
5bdd: 3a ac f3     ld   a,($F3AC)
5be0: 5f           ld   e,a
5be1: 16 00        ld   d,$00
5be3: 21 63 5d     ld   hl,$5D63
5be6: 19           add  hl,de
5be7: 7e           ld   a,(hl)
5be8: 32 d4 ff     ld   ($FFD4),a
5beb: fd 7e 03     ld   a,(iy+$03)
5bee: 32 d7 ff     ld   ($FFD7),a
5bf1: fd 7e 02     ld   a,(iy+$02)
5bf4: c6 10        add  a,$10
5bf6: 32 d6 ff     ld   ($FFD6),a
5bf9: 06 28        ld   b,$28
5bfb: 3a ac f3     ld   a,($F3AC)
5bfe: fe 04        cp   $04
5c00: 20 02        jr   nz,$5C04
5c02: 06 2e        ld   b,$2E
5c04: 78           ld   a,b
5c05: 32 d5 ff     ld   ($FFD5),a
5c08: cd 1c 03     call $031C
5c0b: e5           push hl
5c0c: c5           push bc
5c0d: 21 4e 0b     ld   hl,$0B4E
5c10: 06 21        ld   b,$21
5c12: af           xor  a
5c13: 86           add  a,(hl)
5c14: 23           inc  hl
5c15: 10 fc        djnz $5C13
5c17: fe 6a        cp   $6A
5c19: 00           nop
5c1a: 00           nop
5c1b: c1           pop  bc
5c1c: e1           pop  hl
5c1d: 3e 56        ld   a,$56
5c1f: fd 36 04 56  ld   (iy+$04),$56
5c23: fd 36 00 57  ld   (iy+$00),$57
5c27: fd 36 0c 5e  ld   (iy+$0c),$5E
5c2b: fd 36 08 5f  ld   (iy+$08),$5F
5c2f: 3a ac f3     ld   a,($F3AC)
5c32: 5f           ld   e,a
5c33: 16 00        ld   d,$00
5c35: 21 63 5d     ld   hl,$5D63
5c38: 19           add  hl,de
5c39: 7e           ld   a,(hl)
5c3a: 32 d4 ff     ld   ($FFD4),a
5c3d: 06 28        ld   b,$28
5c3f: 3a ac f3     ld   a,($F3AC)
5c42: fe 04        cp   $04
5c44: 20 02        jr   nz,$5C48
5c46: 06 2e        ld   b,$2E
5c48: 78           ld   a,b
5c49: 32 d5 ff     ld   ($FFD5),a
5c4c: 3e 1d        ld   a,$1D
5c4e: cd e2 03     call $03E2
5c51: 06 1b        ld   b,$1B
5c53: fd 7e 02     ld   a,(iy+$02)
5c56: d6 06        sub  $06
5c58: fd 77 02     ld   (iy+$02),a
5c5b: fd 77 06     ld   (iy+$06),a
5c5e: 32 d6 ff     ld   ($FFD6),a
5c61: c6 10        add  a,$10
5c63: fd 77 0a     ld   (iy+$0a),a
5c66: fd 77 0e     ld   (iy+$0e),a
5c69: cd 00 03     call $0300
5c6c: 10 e5        djnz $5C53
5c6e: 3e 02        ld   a,$02
5c70: cd 09 01     call $0109
5c73: 3e 04        ld   a,$04
5c75: cd 09 01     call $0109
5c78: 3e 06        ld   a,$06
5c7a: cd 65 03     call $0365
5c7d: 3e 00        ld   a,$00
5c7f: cd 6f 03     call $036F
5c82: 21 00 00     ld   hl,$0000
5c85: 22 30 e0     ld   ($E030),hl
5c88: 22 32 e0     ld   ($E032),hl
5c8b: af           xor  a
5c8c: 32 14 e0     ld   ($E014),a
5c8f: cd ed 5d     call $5DED
5c92: 3e 04        ld   a,$04
5c94: cd 4b 03     call $034B
5c97: 3a a1 f3     ld   a,($F3A1)
5c9a: 87           add  a,a
5c9b: 5f           ld   e,a
5c9c: 16 00        ld   d,$00
5c9e: 21 3c 92     ld   hl,$923C
5ca1: 19           add  hl,de
5ca2: 5e           ld   e,(hl)
5ca3: 23           inc  hl
5ca4: 56           ld   d,(hl)
5ca5: eb           ex   de,hl
5ca6: 11 00 c0     ld   de,$C000
5ca9: 01 00 02     ld   bc,$0200
5cac: ed b0        ldir
5cae: 3e 06        ld   a,$06
5cb0: cd 4b 03     call $034B
5cb3: 21 b8 d0     ld   hl,$D0B8
5cb6: 11 0c b2     ld   de,$B20C
5cb9: cd 97 05     call $0597
5cbc: 3a a1 f3     ld   a,($F3A1)
5cbf: c6 1d        add  a,$1D
5cc1: 5f           ld   e,a
5cc2: 16 00        ld   d,$00
5cc4: cd d0 03     call $03D0
5cc7: 3e 06        ld   a,$06
5cc9: cd e2 03     call $03E2
5ccc: 3a a1 f3     ld   a,($F3A1)
5ccf: 5f           ld   e,a
5cd0: 16 00        ld   d,$00
5cd2: 21 1a 5e     ld   hl,$5E1A
5cd5: 19           add  hl,de
5cd6: 7e           ld   a,(hl)
5cd7: cd af 4f     call $4FAF
5cda: 3a a1 f3     ld   a,($F3A1)
5cdd: 87           add  a,a
5cde: 5f           ld   e,a
5cdf: 16 00        ld   d,$00
5ce1: 21 22 5e     ld   hl,$5E22
5ce4: 19           add  hl,de
5ce5: 5e           ld   e,(hl)
5ce6: 23           inc  hl
5ce7: 56           ld   d,(hl)
5ce8: 2a a7 f3     ld   hl,($F3A7)
5ceb: 19           add  hl,de
5cec: 22 a7 f3     ld   ($F3A7),hl
5cef: 3e 02        ld   a,$02
5cf1: cd 91 03     call $0391
5cf4: cd 2c 03     call $032C
5cf7: e5           push hl
5cf8: c5           push bc
5cf9: 21 b4 0a     ld   hl,$0AB4
5cfc: 06 21        ld   b,$21
5cfe: af           xor  a
5cff: 86           add  a,(hl)
5d00: 23           inc  hl
5d01: 10 fc        djnz $5CFF
5d03: fe 65        cp   $65
5d05: 00           nop
5d06: 00           nop
5d07: c1           pop  bc
5d08: e1           pop  hl
5d09: 21 a1 f3     ld   hl,$F3A1
5d0c: 34           inc  (hl)
5d0d: c3 df 1e     jp   $1EDF
5d10: 94           sub  h
5d11: 00           nop
5d12: 01 40 c0     ld   bc,$C040
5d15: 40           ld   b,b
5d16: 02           ld   (bc),a
5d17: ed           db   $ed
5d18: 00           nop
5d19: 02           ld   (bc),a
5d1a: c0           ret  nz
5d1b: 40           ld   b,b
5d1c: 02           ld   (bc),a
5d1d: ed           db   $ed
5d1e: 00           nop
5d1f: 02           ld   (bc),a
5d20: c0           ret  nz
5d21: 40           ld   b,b
5d22: 02           ld   (bc),a
5d23: ed           db   $ed
5d24: 00           nop
5d25: 02           ld   (bc),a
5d26: c0           ret  nz
5d27: 40           ld   b,b
5d28: 02           ld   (bc),a
5d29: ed           db   $ed
5d2a: 00           nop
5d2b: 02           ld   (bc),a
5d2c: c0           ret  nz
5d2d: 40           ld   b,b
5d2e: 02           ld   (bc),a
5d2f: ed           db   $ed
5d30: 00           nop
5d31: 02           ld   (bc),a
5d32: c0           ret  nz
5d33: 40           ld   b,b
5d34: 02           ld   (bc),a
5d35: ed           db   $ed
5d36: 00           nop
5d37: 02           ld   (bc),a
5d38: c0           ret  nz
5d39: 40           ld   b,b
5d3a: 02           ld   (bc),a
5d3b: ed           db   $ed
5d3c: 00           nop
5d3d: 02           ld   (bc),a
5d3e: c0           ret  nz
5d3f: 40           ld   b,b
5d40: 02           ld   (bc),a
5d41: ed           db   $ed
5d42: 00           nop
5d43: 02           ld   (bc),a
5d44: c0           ret  nz
5d45: 40           ld   b,b
5d46: 02           ld   (bc),a
5d47: ed           db   $ed
5d48: 00           nop
5d49: 02           ld   (bc),a
5d4a: c0           ret  nz
5d4b: 40           ld   b,b
5d4c: 02           ld   (bc),a
5d4d: ed           db   $ed
5d4e: 00           nop
5d4f: 02           ld   (bc),a
5d50: c0           ret  nz
5d51: 40           ld   b,b
5d52: 02           ld   (bc),a
5d53: ed           db   $ed
5d54: 00           nop
5d55: 02           ld   (bc),a
5d56: c0           ret  nz
5d57: 40           ld   b,b
5d58: 02           ld   (bc),a
5d59: ed           db   $ed
5d5a: 00           nop
5d5b: 02           ld   (bc),a
5d5c: c2 00 28     jp   nz,$2800
5d5f: 94           sub  h
5d60: 00           nop
5d61: 01 40 5a     ld   bc,$5A40
5d64: 5c           ld   e,h
5d65: 5e           ld   e,(hl)
5d66: 57           ld   d,a
5d67: 56           ld   d,(hl)
5d68: 59           ld   e,c
5d69: 5b           ld   e,e
5d6a: 5d           ld   e,l
5d6b: 5f           ld   e,a
5d6c: 55           ld   d,l
5d6d: 3a a1 f3     ld   a,($F3A1)
5d70: 87           add  a,a
5d71: 5f           ld   e,a
5d72: 16 00        ld   d,$00
5d74: 21 b6 5d     ld   hl,$5DB6
5d77: 19           add  hl,de
5d78: 56           ld   d,(hl)
5d79: 23           inc  hl
5d7a: 5e           ld   e,(hl)
5d7b: dd 7e 15     ld   a,(ix+$15)
5d7e: a7           and  a
5d7f: 47           ld   b,a
5d80: 20 06        jr   nz,$5D88
5d82: 42           ld   b,d
5d83: 21 c7 d0     ld   hl,$D0C7
5d86: 18 1b        jr   $5DA3
5d88: 21 c7 d0     ld   hl,$D0C7
5d8b: c5           push bc
5d8c: 36 80        ld   (hl),$80
5d8e: cb d4        set  2,h
5d90: 73           ld   (hl),e
5d91: cb 94        res  2,h
5d93: 23           inc  hl
5d94: 36 81        ld   (hl),$81
5d96: cb d4        set  2,h
5d98: 73           ld   (hl),e
5d99: cb 94        res  2,h
5d9b: 23           inc  hl
5d9c: 10 ee        djnz $5D8C
5d9e: c1           pop  bc
5d9f: 7a           ld   a,d
5da0: 90           sub  b
5da1: c8           ret  z
5da2: 47           ld   b,a
5da3: 36 82        ld   (hl),$82
5da5: cb d4        set  2,h
5da7: 73           ld   (hl),e
5da8: cb 94        res  2,h
5daa: 23           inc  hl
5dab: 36 83        ld   (hl),$83
5dad: cb d4        set  2,h
5daf: 73           ld   (hl),e
5db0: cb 94        res  2,h
5db2: 23           inc  hl
5db3: 10 ee        djnz $5DA3
5db5: c9           ret
5db6: 02           ld   (bc),a
5db7: 29           add  hl,hl
5db8: 02           ld   (bc),a
5db9: 29           add  hl,hl
5dba: 03           inc  bc
5dbb: 29           add  hl,hl
5dbc: 03           inc  bc
5dbd: 29           add  hl,hl
5dbe: 05           dec  b
5dbf: 29           add  hl,hl
5dc0: 06 2a        ld   b,$2A
5dc2: 06 2a        ld   b,$2A
5dc4: 08           ex   af,af'
5dc5: 2a 3a a1     ld   hl,($A13A)
5dc8: f3           di
5dc9: 87           add  a,a
5dca: 5f           ld   e,a
5dcb: 16 00        ld   d,$00
5dcd: 21 90 8d     ld   hl,$8D90
5dd0: 19           add  hl,de
5dd1: 5e           ld   e,(hl)
5dd2: 23           inc  hl
5dd3: 56           ld   d,(hl)
5dd4: eb           ex   de,hl
5dd5: 7e           ld   a,(hl)
5dd6: cd 6f 03     call $036F
5dd9: 23           inc  hl
5dda: 5e           ld   e,(hl)
5ddb: 23           inc  hl
5ddc: 56           ld   d,(hl)
5ddd: 13           inc  de
5dde: 23           inc  hl
5ddf: 7a           ld   a,d
5de0: b3           or   e
5de1: c8           ret  z
5de2: 1b           dec  de
5de3: 7e           ld   a,(hl)
5de4: 12           ld   (de),a
5de5: 23           inc  hl
5de6: 13           inc  de
5de7: 7e           ld   a,(hl)
5de8: 12           ld   (de),a
5de9: 23           inc  hl
5dea: c3 da 5d     jp   $5DDA
5ded: 3a 14 e0     ld   a,($E014)
5df0: e6 02        and  $02
5df2: c2 15 5e     jp   nz,$5E15
5df5: 3e 06        ld   a,$06
5df7: cd 4b 03     call $034B
5dfa: cd 42 80     call $8042
5dfd: db 00        in   a,($00)
5dff: e6 04        and  $04
5e01: 20 0c        jr   nz,$5E0F
5e03: d3 02        out  ($02),a
5e05: 2a 12 e0     ld   hl,($E012)
5e08: 11 fa ff     ld   de,$FFFA
5e0b: 19           add  hl,de
5e0c: 22 12 e0     ld   ($E012),hl
5e0f: cd 00 03     call $0300
5e12: c3 ed 5d     jp   $5DED
5e15: af           xor  a
5e16: 32 14 e0     ld   ($E014),a
5e19: c9           ret
5e1a: 2d           dec  l
5e1b: 37           scf
5e1c: 41           ld   b,c
5e1d: 4b           ld   c,e
5e1e: 50           ld   d,b
5e1f: 55           ld   d,l
5e20: 5f           ld   e,a
5e21: 5f           ld   e,a
5e22: 2c           inc  l
5e23: 01 f4 01     ld   bc,$01F4
5e26: 20 03        jr   nz,$5E2B
5e28: b0           or   b
5e29: 04           inc  b
5e2a: 40           ld   b,b
5e2b: 06 60        ld   b,$60
5e2d: 09           add  hl,bc
5e2e: c0           ret  nz
5e2f: 12           ld   (de),a
5e30: c0           ret  nz
5e31: 12           ld   (de),a
5e32: 2a 27 e9     ld   hl,($E927)
5e35: 7e           ld   a,(hl)
5e36: a7           and  a
5e37: c0           ret  nz
5e38: cd cb 5e     call $5ECB
5e3b: dd 36 0b 21  ld   (ix+$0b),$21
5e3f: dd 36 0d 2c  ld   (ix+$0d),$2C
5e43: c9           ret
5e44: 2a 27 e9     ld   hl,($E927)
5e47: 7e           ld   a,(hl)
5e48: a7           and  a
5e49: c0           ret  nz
5e4a: cd cb 5e     call $5ECB
5e4d: dd 36 0b 22  ld   (ix+$0b),$22
5e51: dd 36 0d 2d  ld   (ix+$0d),$2D
5e55: c9           ret
5e56: 2a 27 e9     ld   hl,($E927)
5e59: 7e           ld   a,(hl)
5e5a: a7           and  a
5e5b: c0           ret  nz
5e5c: cd cb 5e     call $5ECB
5e5f: dd 36 0b 23  ld   (ix+$0b),$23
5e63: dd 36 0d 2e  ld   (ix+$0d),$2E
5e67: c9           ret
5e68: 2a 27 e9     ld   hl,($E927)
5e6b: 7e           ld   a,(hl)
5e6c: a7           and  a
5e6d: c0           ret  nz
5e6e: cd cb 5e     call $5ECB
5e71: dd 36 0b 24  ld   (ix+$0b),$24
5e75: dd 36 0d 2f  ld   (ix+$0d),$2F
5e79: c9           ret
5e7a: 2a 27 e9     ld   hl,($E927)
5e7d: 7e           ld   a,(hl)
5e7e: a7           and  a
5e7f: c0           ret  nz
5e80: cd cb 5e     call $5ECB
5e83: dd 36 0b 25  ld   (ix+$0b),$25
5e87: dd 36 0d 30  ld   (ix+$0d),$30
5e8b: c9           ret
5e8c: 2a 27 e9     ld   hl,($E927)
5e8f: 7e           ld   a,(hl)
5e90: a7           and  a
5e91: c0           ret  nz
5e92: cd cb 5e     call $5ECB
5e95: dd 36 0b 26  ld   (ix+$0b),$26
5e99: dd 36 0d 31  ld   (ix+$0d),$31
5e9d: c9           ret
5e9e: 2a 27 e9     ld   hl,($E927)
5ea1: 7e           ld   a,(hl)
5ea2: a7           and  a
5ea3: c0           ret  nz
5ea4: cd cb 5e     call $5ECB
5ea7: dd 36 0b 27  ld   (ix+$0b),$27
5eab: dd 36 0d 32  ld   (ix+$0d),$32
5eaf: c9           ret
5eb0: 2a 27 e9     ld   hl,($E927)
5eb3: 7e           ld   a,(hl)
5eb4: a7           and  a
5eb5: c0           ret  nz
5eb6: 23           inc  hl
5eb7: 7e           ld   a,(hl)
5eb8: a7           and  a
5eb9: 28 02        jr   z,$5EBD
5ebb: 35           dec  (hl)
5ebc: c9           ret
5ebd: 36 08        ld   (hl),$08
5ebf: cd cb 5e     call $5ECB
5ec2: dd 36 0b 28  ld   (ix+$0b),$28
5ec6: dd 36 0d 33  ld   (ix+$0d),$33
5eca: c9           ret
5ecb: cd 3b 04     call $043B
5ece: e1           pop  hl
5ecf: c9           ret
5ed0: 00           nop
5ed1: 21 31 5f     ld   hl,$5F31
5ed4: 01 30 00     ld   bc,$0030
5ed7: ed b0        ldir
5ed9: fd e5        push iy
5edb: e1           pop  hl
5edc: dd 74 1a     ld   (ix+$1a),h
5edf: dd 75 1b     ld   (ix+$1b),l
5ee2: 2a 27 e9     ld   hl,($E927)
5ee5: 3e 01        ld   a,$01
5ee7: b6           or   (hl)
5ee8: 77           ld   (hl),a
5ee9: dd 75 18     ld   (ix+$18),l
5eec: dd 74 19     ld   (ix+$19),h
5eef: 2a 23 e9     ld   hl,($E923)
5ef2: dd 74 01     ld   (ix+$01),h
5ef5: dd 75 02     ld   (ix+$02),l
5ef8: 2a 25 e9     ld   hl,($E925)
5efb: dd 74 03     ld   (ix+$03),h
5efe: dd 75 04     ld   (ix+$04),l
5f01: c9           ret
5f02: dd 7e 0b     ld   a,(ix+$0b)
5f05: fe 28        cp   $28
5f07: 28 0a        jr   z,$5F13
5f09: dd 6e 18     ld   l,(ix+$18)
5f0c: dd 66 19     ld   h,(ix+$19)
5f0f: 3e 02        ld   a,$02
5f11: b6           or   (hl)
5f12: 77           ld   (hl),a
5f13: 3e 0b        ld   a,$0B
5f15: dd 77 0c     ld   (ix+$0c),a
5f18: dd 36 0d 00  ld   (ix+$0d),$00
5f1c: 21 67 5f     ld   hl,$5F67
5f1f: dd 75 1e     ld   (ix+$1e),l
5f22: dd 74 1f     ld   (ix+$1f),h
5f25: dd 36 0a 01  ld   (ix+$0a),$01
5f29: 3e 01        ld   a,$01
5f2b: cd 09 01     call $0109
5f2e: c3 72 5f     jp   $5F72
5f31: 80           add  a,b
5f32: 00           nop
5f33: 00           nop
5f34: 00           nop
5f35: 00           nop
5f36: 00           nop
5f37: 00           nop
5f38: 00           nop
5f39: 00           nop
5f3a: 00           nop
5f3b: 01 00 09     ld   bc,$0900
5f3e: 00           nop
5f3f: 00           nop
5f40: 00           nop
5f41: 0c           inc  c
5f42: 0c           inc  c
5f43: 00           nop
5f44: 00           nop
5f45: 00           nop
5f46: 00           nop
5f47: 00           nop
5f48: 00           nop
5f49: 00           nop
5f4a: 00           nop
5f4b: 00           nop
5f4c: 00           nop
5f4d: 64           ld   h,h
5f4e: 5f           ld   e,a
5f4f: 5c           ld   e,h
5f50: 5f           ld   e,a
5f51: 00           nop
5f52: 00           nop
5f53: 00           nop
5f54: 00           nop
5f55: 00           nop
5f56: 00           nop
5f57: 00           nop
5f58: 00           nop
5f59: 00           nop
5f5a: 00           nop
5f5b: 00           nop
5f5c: 00           nop
5f5d: 00           nop
5f5e: 00           nop
5f5f: 00           nop
5f60: 00           nop
5f61: c8           ret  z
5f62: 00           nop
5f63: 64           ld   h,h
5f64: 00           nop
5f65: 00           nop
5f66: ff           rst  $38
5f67: 61           ld   h,c
5f68: 5f           ld   e,a
5f69: 00           nop
5f6a: 02           ld   (bc),a
5f6b: 5f           ld   e,a
5f6c: 64           ld   h,h
5f6d: 04           inc  b
5f6e: 64           ld   h,h
5f6f: 00           nop
5f70: 00           nop
5f71: fe 3e        cp   $3E
5f73: 01 cd 09     ld   bc,$09CD
5f76: 01 dd 36     ld   bc,$36DD
5f79: 00           nop
5f7a: 40           ld   b,b
5f7b: dd 66 1a     ld   h,(ix+$1a)
5f7e: dd 6e 1b     ld   l,(ix+$1b)
5f81: e5           push hl
5f82: fd e1        pop  iy
5f84: 21 ef 60     ld   hl,$60EF
5f87: 7e           ld   a,(hl)
5f88: fe 2f        cp   $2F
5f8a: ca ab 5f     jp   z,$5FAB
5f8d: fe 40        cp   $40
5f8f: ca c2 5f     jp   z,$5FC2
5f92: fd 77 00     ld   (iy+$00),a
5f95: 3c           inc  a
5f96: fd 77 04     ld   (iy+$04),a
5f99: c6 07        add  a,$07
5f9b: fd 77 08     ld   (iy+$08),a
5f9e: 3c           inc  a
5f9f: fd 77 0c     ld   (iy+$0c),a
5fa2: 23           inc  hl
5fa3: 7e           ld   a,(hl)
5fa4: cd 47 03     call $0347
5fa7: 23           inc  hl
5fa8: c3 87 5f     jp   $5F87
5fab: e5           push hl
5fac: 3e 3d        ld   a,$3D
5fae: cd e2 03     call $03E2
5fb1: 21 19 61     ld   hl,$6119
5fb4: cd 46 69     call $6946
5fb7: 21 99 61     ld   hl,$6199
5fba: cd 46 69     call $6946
5fbd: e1           pop  hl
5fbe: 23           inc  hl
5fbf: c3 87 5f     jp   $5F87
5fc2: dd 7e 0b     ld   a,(ix+$0b)
5fc5: d6 21        sub  $21
5fc7: 21 cd 5f     ld   hl,$5FCD
5fca: c3 08 04     jp   $0408
5fcd: dd           db   $dd
5fce: 5f           ld   e,a
5fcf: 08           ex   af,af'
5fd0: 60           ld   h,b
5fd1: 25           dec  h
5fd2: 60           ld   h,b
5fd3: 4b           ld   c,e
5fd4: 60           ld   h,b
5fd5: 78           ld   a,b
5fd6: 60           ld   h,b
5fd7: 97           sub  a
5fd8: 60           ld   h,b
5fd9: a8           xor  b
5fda: 60           ld   h,b
5fdb: 08           ex   af,af'
5fdc: 60           ld   h,b
5fdd: 3e 3d        ld   a,$3D
5fdf: cd e2 03     call $03E2
5fe2: 21 d7 61     ld   hl,$61D7
5fe5: cd 46 69     call $6946
5fe8: 21 15 62     ld   hl,$6215
5feb: cd 46 69     call $6946
5fee: cd 20 03     call $0320
5ff1: 2a a7 f3     ld   hl,($F3A7)
5ff4: 11 64 00     ld   de,$0064
5ff7: 19           add  hl,de
5ff8: 22 a7 f3     ld   ($F3A7),hl
5ffb: 3e 1e        ld   a,$1E
5ffd: cd af 4f     call $4FAF
6000: 3e 06        ld   a,$06
6002: cd e2 03     call $03E2
6005: c3 c7 60     jp   $60C7
6008: 21 00 d1     ld   hl,$D100
600b: 11 01 d1     ld   de,$D101
600e: 01 7f 00     ld   bc,$007F
6011: 36 20        ld   (hl),$20
6013: ed b0        ldir
6015: 21 00 d5     ld   hl,$D500
6018: 11 01 d5     ld   de,$D501
601b: 01 7f 00     ld   bc,$007F
601e: 36 00        ld   (hl),$00
6020: ed b0        ldir
6022: c3 a7 63     jp   $63A7
6025: 3e 3d        ld   a,$3D
6027: cd e2 03     call $03E2
602a: 21 1f 62     ld   hl,$621F
602d: cd 46 69     call $6946
6030: 21 5d 62     ld   hl,$625D
6033: cd 46 69     call $6946
6036: cd 20 03     call $0320
6039: 3a b6 f3     ld   a,($F3B6)
603c: 32 0e f4     ld   ($F40E),a
603f: af           xor  a
6040: 32 21 f4     ld   ($F421),a
6043: 3e 12        ld   a,$12
6045: cd e2 03     call $03E2
6048: c3 c7 60     jp   $60C7
604b: 3e 3d        ld   a,$3D
604d: cd e2 03     call $03E2
6050: 21 a5 62     ld   hl,$62A5
6053: cd 46 69     call $6946
6056: 21 e3 62     ld   hl,$62E3
6059: cd 46 69     call $6946
605c: cd 20 03     call $0320
605f: 3e 05        ld   a,$05
6061: cd e2 03     call $03E2
6064: 11 30 00     ld   de,$0030
6067: 2a b1 f3     ld   hl,($F3B1)
606a: 19           add  hl,de
606b: 7d           ld   a,l
606c: d6 60        sub  $60
606e: 38 02        jr   c,$6072
6070: 24           inc  h
6071: 6f           ld   l,a
6072: 22 b1 f3     ld   ($F3B1),hl
6075: c3 c7 60     jp   $60C7
6078: 3e 3d        ld   a,$3D
607a: cd e2 03     call $03E2
607d: 21 67 62     ld   hl,$6267
6080: cd 46 69     call $6946
6083: cd 20 03     call $0320
6086: 3e 3d        ld   a,$3D
6088: cd e2 03     call $03E2
608b: 21 ed 62     ld   hl,$62ED
608e: cd 46 69     call $6946
6091: cd 20 03     call $0320
6094: c3 c7 60     jp   $60C7
6097: 3e 3d        ld   a,$3D
6099: cd e2 03     call $03E2
609c: 21 2b 63     ld   hl,$632B
609f: cd 46 69     call $6946
60a2: cd 20 03     call $0320
60a5: c3 c7 60     jp   $60C7
60a8: 3e 3d        ld   a,$3D
60aa: cd e2 03     call $03E2
60ad: 21 67 62     ld   hl,$6267
60b0: cd 46 69     call $6946
60b3: cd 20 03     call $0320
60b6: 3e 3d        ld   a,$3D
60b8: cd e2 03     call $03E2
60bb: 21 69 63     ld   hl,$6369
60be: cd 46 69     call $6946
60c1: cd 20 03     call $0320
60c4: c3 c7 60     jp   $60C7
60c7: cd 1c 03     call $031C
60ca: 21 00 d1     ld   hl,$D100
60cd: 11 01 d1     ld   de,$D101
60d0: 01 7f 00     ld   bc,$007F
60d3: 36 20        ld   (hl),$20
60d5: ed b0        ldir
60d7: 21 00 d5     ld   hl,$D500
60da: 11 01 d5     ld   de,$D501
60dd: 01 7f 00     ld   bc,$007F
60e0: 36 00        ld   (hl),$00
60e2: ed b0        ldir
60e4: 3e 01        ld   a,$01
60e6: 01 20 2b     ld   bc,$2B20
60e9: cd f6 00     call $00F6
60ec: c3 2b 19     jp   $192B
60ef: 00           nop
60f0: 04           inc  b
60f1: 02           ld   (bc),a
60f2: 04           inc  b
60f3: 00           nop
60f4: 04           inc  b
60f5: 02           ld   (bc),a
60f6: 04           inc  b
60f7: 00           nop
60f8: 04           inc  b
60f9: 02           ld   (bc),a
60fa: 04           inc  b
60fb: 00           nop
60fc: 04           inc  b
60fd: 02           ld   (bc),a
60fe: 04           inc  b
60ff: 00           nop
6100: 04           inc  b
6101: 02           ld   (bc),a
6102: 04           inc  b
6103: 00           nop
6104: 04           inc  b
6105: 02           ld   (bc),a
6106: 04           inc  b
6107: 00           nop
6108: 04           inc  b
6109: 02           ld   (bc),a
610a: 04           inc  b
610b: 02           ld   (bc),a
610c: 14           inc  d
610d: 2f           cpl
610e: 04           inc  b
610f: 14           inc  d
6110: 10 08        djnz $611A
6112: 12           ld   (de),a
6113: 18 10        jr   $6125
6115: 08           ex   af,af'
6116: 04           inc  b
6117: 1e 40        ld   e,$40
6119: 01 d1 a1     ld   bc,$A1D1
611c: f5           push af
611d: f6 f6        or   $F6
611f: f6 f6        or   $F6
6121: f6 f6        or   $F6
6123: f6 f6        or   $F6
6125: f6 f6        or   $F6
6127: f6 f6        or   $F6
6129: f6 f6        or   $F6
612b: f6 f6        or   $F6
612d: f6 f6        or   $F6
612f: f6 f6        or   $F6
6131: f6 f6        or   $F6
6133: f6 f6        or   $F6
6135: f6 f6        or   $F6
6137: f6 f6        or   $F6
6139: f7           rst  $30
613a: 40           ld   b,b
613b: fc fd fd     call m,$FDFD
613e: fd           db   $fd
613f: fd           db   $fd
6140: fd           db   $fd
6141: fd           db   $fd
6142: fd           db   $fd
6143: fd           db   $fd
6144: fd           db   $fd
6145: fd           db   $fd
6146: fd           db   $fd
6147: fd           db   $fd
6148: fd           db   $fd
6149: fd           db   $fd
614a: fd           db   $fd
614b: fd           db   $fd
614c: fd           db   $fd
614d: fd           db   $fd
614e: fd           db   $fd
614f: fd           db   $fd
6150: fd           db   $fd
6151: fd           db   $fd
6152: fd           db   $fd
6153: fd           db   $fd
6154: fd           db   $fd
6155: fd           db   $fd
6156: fd           db   $fd
6157: fd           db   $fd
6158: f8           ret  m
6159: 40           ld   b,b
615a: fc fd fd     call m,$FDFD
615d: fd           db   $fd
615e: fd           db   $fd
615f: fd           db   $fd
6160: fd           db   $fd
6161: fd           db   $fd
6162: fd           db   $fd
6163: fd           db   $fd
6164: fd           db   $fd
6165: fd           db   $fd
6166: fd           db   $fd
6167: fd           db   $fd
6168: fd           db   $fd
6169: fd           db   $fd
616a: fd           db   $fd
616b: fd           db   $fd
616c: fd           db   $fd
616d: fd           db   $fd
616e: fd           db   $fd
616f: fd           db   $fd
6170: fd           db   $fd
6171: fd           db   $fd
6172: fd           db   $fd
6173: fd           db   $fd
6174: fd           db   $fd
6175: fd           db   $fd
6176: fd           db   $fd
6177: f8           ret  m
6178: 40           ld   b,b
6179: fb           ei
617a: fa fa fa     jp   m,$FAFA
617d: fa fa fa     jp   m,$FAFA
6180: fa fa fa     jp   m,$FAFA
6183: fa fa fa     jp   m,$FAFA
6186: fa fa fa     jp   m,$FAFA
6189: fa fa fa     jp   m,$FAFA
618c: fa fa fa     jp   m,$FAFA
618f: fa fa fa     jp   m,$FAFA
6192: fa fa fa     jp   m,$FAFA
6195: fa f9 40     jp   m,$40F9
6198: ff           rst  $38
6199: 22 d1 93     ld   ($93D1),hl
619c: 53           ld   d,e
619d: 67           ld   h,a
619e: 60           ld   h,b
619f: 6d           ld   l,l
61a0: 6a           ld   l,d
61a1: 7a           ld   a,d
61a2: 78           ld   a,b
61a3: 6e           ld   l,(hl)
61a4: 74           ld   (hl),h
61a5: 7b           ld   a,e
61a6: 7a           ld   a,d
61a7: 48           ld   c,b
61a8: 7a           ld   a,d
61a9: 60           ld   h,b
61aa: 6c           ld   l,h
61ab: 7a           ld   a,d
61ac: 68           ld   l,b
61ad: 6d           ld   l,l
61ae: 7a           ld   a,d
61af: 63           ld   h,e
61b0: 64           ld   h,h
61b1: 61           ld   h,c
61b2: 73           ld   (hl),e
61b3: 7a           ld   a,d
61b4: 7a           ld   a,d
61b5: 7a           ld   a,d
61b6: 7a           ld   a,d
61b7: 7a           ld   a,d
61b8: 40           ld   b,b
61b9: 7a           ld   a,d
61ba: 7a           ld   a,d
61bb: 7a           ld   a,d
61bc: 7a           ld   a,d
61bd: 7a           ld   a,d
61be: 7a           ld   a,d
61bf: 7a           ld   a,d
61c0: 7a           ld   a,d
61c1: 7a           ld   a,d
61c2: 7a           ld   a,d
61c3: 7a           ld   a,d
61c4: 7a           ld   a,d
61c5: 7a           ld   a,d
61c6: 7a           ld   a,d
61c7: 7a           ld   a,d
61c8: 7a           ld   a,d
61c9: 7a           ld   a,d
61ca: 7a           ld   a,d
61cb: 7a           ld   a,d
61cc: 7a           ld   a,d
61cd: 7a           ld   a,d
61ce: 73           ld   (hl),e
61cf: 6e           ld   l,(hl)
61d0: 7a           ld   a,d
61d1: 78           ld   a,b
61d2: 6e           ld   l,(hl)
61d3: 74           ld   (hl),h
61d4: 5c           ld   e,h
61d5: 40           ld   b,b
61d6: ff           rst  $38
61d7: 22 d1 93     ld   ($93D1),hl
61da: 7a           ld   a,d
61db: 7a           ld   a,d
61dc: 7a           ld   a,d
61dd: 4f           ld   c,a
61de: 6b           ld   l,e
61df: 64           ld   h,h
61e0: 60           ld   h,b
61e1: 72           ld   (hl),d
61e2: 64           ld   h,h
61e3: 7a           ld   a,d
61e4: 60           ld   h,b
61e5: 62           ld   h,d
61e6: 62           ld   h,d
61e7: 64           ld   h,h
61e8: 6f           ld   l,a
61e9: 73           ld   (hl),e
61ea: 7a           ld   a,d
61eb: 72           ld   (hl),d
61ec: 6e           ld   l,(hl)
61ed: 6c           ld   l,h
61ee: 64           ld   h,h
61ef: 7a           ld   a,d
61f0: 79           ld   a,c
61f1: 64           ld   h,h
61f2: 6d           ld   l,l
61f3: 6d           ld   l,l
61f4: 78           ld   a,b
61f5: 7a           ld   a,d
61f6: 40           ld   b,b
61f7: 7a           ld   a,d
61f8: 7a           ld   a,d
61f9: 7a           ld   a,d
61fa: 7a           ld   a,d
61fb: 7a           ld   a,d
61fc: 7a           ld   a,d
61fd: 7a           ld   a,d
61fe: 7a           ld   a,d
61ff: 7a           ld   a,d
6200: 7a           ld   a,d
6201: 7a           ld   a,d
6202: 7a           ld   a,d
6203: 7a           ld   a,d
6204: 7a           ld   a,d
6205: 7a           ld   a,d
6206: 7a           ld   a,d
6207: 7a           ld   a,d
6208: 7a           ld   a,d
6209: 7a           ld   a,d
620a: 7a           ld   a,d
620b: 7a           ld   a,d
620c: 7a           ld   a,d
620d: 62           ld   h,d
620e: 6e           ld   l,(hl)
620f: 68           ld   l,b
6210: 6d           ld   l,l
6211: 72           ld   (hl),d
6212: 5a           ld   e,d
6213: 40           ld   b,b
6214: ff           rst  $38
6215: 22 d1 ae     ld   ($AED1),hl
6218: 42           ld   b,d
6219: 43           ld   b,e
621a: 40           ld   b,b
621b: 52           ld   d,d
621c: 53           ld   d,e
621d: 40           ld   b,b
621e: ff           rst  $38
621f: 22 d1 93     ld   ($93D1),hl
6222: 7a           ld   a,d
6223: 7a           ld   a,d
6224: 7a           ld   a,d
6225: 4f           ld   c,a
6226: 6b           ld   l,e
6227: 64           ld   h,h
6228: 60           ld   h,b
6229: 72           ld   (hl),d
622a: 64           ld   h,h
622b: 7a           ld   a,d
622c: 60           ld   h,b
622d: 62           ld   h,d
622e: 62           ld   h,d
622f: 64           ld   h,h
6230: 6f           ld   l,a
6231: 73           ld   (hl),e
6232: 7a           ld   a,d
6233: 73           ld   (hl),e
6234: 67           ld   h,a
6235: 68           ld   l,b
6236: 72           ld   (hl),d
6237: 7a           ld   a,d
6238: 7a           ld   a,d
6239: 7a           ld   a,d
623a: 7a           ld   a,d
623b: 7a           ld   a,d
623c: 7a           ld   a,d
623d: 7a           ld   a,d
623e: 40           ld   b,b
623f: 7a           ld   a,d
6240: 7a           ld   a,d
6241: 7a           ld   a,d
6242: 7a           ld   a,d
6243: 7a           ld   a,d
6244: 7a           ld   a,d
6245: 7a           ld   a,d
6246: 7a           ld   a,d
6247: 6f           ld   l,a
6248: 6e           ld   l,(hl)
6249: 71           ld   (hl),c
624a: 73           ld   (hl),e
624b: 68           ld   l,b
624c: 6e           ld   l,(hl)
624d: 6d           ld   l,l
624e: 7a           ld   a,d
624f: 6e           ld   l,(hl)
6250: 65           ld   h,l
6251: 7a           ld   a,d
6252: 75           ld   (hl),l
6253: 68           ld   l,b
6254: 73           ld   (hl),e
6255: 60           ld   h,b
6256: 6b           ld   l,e
6257: 68           ld   l,b
6258: 73           ld   (hl),e
6259: 78           ld   a,b
625a: 5a           ld   e,d
625b: 40           ld   b,b
625c: ff           rst  $38
625d: 22 d1 2c     ld   ($2CD1),hl
6260: 85           add  a,l
6261: 86           add  a,(hl)
6262: 40           ld   b,b
6263: 95           sub  l
6264: 96           sub  (hl)
6265: 40           ld   b,b
6266: ff           rst  $38
6267: 22 d1 93     ld   ($93D1),hl
626a: 7a           ld   a,d
626b: 7a           ld   a,d
626c: 7a           ld   a,d
626d: 7a           ld   a,d
626e: 7a           ld   a,d
626f: 7a           ld   a,d
6270: 7a           ld   a,d
6271: 7a           ld   a,d
6272: 7a           ld   a,d
6273: 7a           ld   a,d
6274: 7a           ld   a,d
6275: 7a           ld   a,d
6276: 7a           ld   a,d
6277: 7a           ld   a,d
6278: 7a           ld   a,d
6279: 7a           ld   a,d
627a: 7a           ld   a,d
627b: 7a           ld   a,d
627c: 7a           ld   a,d
627d: 7a           ld   a,d
627e: 7a           ld   a,d
627f: 7a           ld   a,d
6280: 7a           ld   a,d
6281: 7a           ld   a,d
6282: 7a           ld   a,d
6283: 7a           ld   a,d
6284: 7a           ld   a,d
6285: 7a           ld   a,d
6286: 40           ld   b,b
6287: 7a           ld   a,d
6288: 7a           ld   a,d
6289: 7a           ld   a,d
628a: 47           ld   b,a
628b: 64           ld   h,h
628c: 71           ld   (hl),c
628d: 64           ld   h,h
628e: 7a           ld   a,d
628f: 68           ld   l,b
6290: 72           ld   (hl),d
6291: 7a           ld   a,d
6292: 72           ld   (hl),d
6293: 6e           ld   l,(hl)
6294: 6c           ld   l,h
6295: 64           ld   h,h
6296: 7a           ld   a,d
6297: 60           ld   h,b
6298: 63           ld   h,e
6299: 75           ld   (hl),l
629a: 68           ld   l,b
629b: 62           ld   h,d
629c: 64           ld   h,h
629d: 5a           ld   e,d
629e: 5a           ld   e,d
629f: 5a           ld   e,d
62a0: 7a           ld   a,d
62a1: 7a           ld   a,d
62a2: 7a           ld   a,d
62a3: 40           ld   b,b
62a4: ff           rst  $38
62a5: 22 d1 93     ld   ($93D1),hl
62a8: 7a           ld   a,d
62a9: 7a           ld   a,d
62aa: 7a           ld   a,d
62ab: 7a           ld   a,d
62ac: 7a           ld   a,d
62ad: 7a           ld   a,d
62ae: 7a           ld   a,d
62af: 7a           ld   a,d
62b0: 7a           ld   a,d
62b1: 7a           ld   a,d
62b2: 7a           ld   a,d
62b3: 7a           ld   a,d
62b4: 7a           ld   a,d
62b5: 7a           ld   a,d
62b6: 7a           ld   a,d
62b7: 7a           ld   a,d
62b8: 7a           ld   a,d
62b9: 7a           ld   a,d
62ba: 7a           ld   a,d
62bb: 7a           ld   a,d
62bc: 7a           ld   a,d
62bd: 7a           ld   a,d
62be: 7a           ld   a,d
62bf: 7a           ld   a,d
62c0: 7a           ld   a,d
62c1: 7a           ld   a,d
62c2: 7a           ld   a,d
62c3: 7a           ld   a,d
62c4: 40           ld   b,b
62c5: 7a           ld   a,d
62c6: 7a           ld   a,d
62c7: 7a           ld   a,d
62c8: 4f           ld   c,a
62c9: 6b           ld   l,e
62ca: 64           ld   h,h
62cb: 60           ld   h,b
62cc: 72           ld   (hl),d
62cd: 64           ld   h,h
62ce: 7a           ld   a,d
62cf: 60           ld   h,b
62d0: 62           ld   h,d
62d1: 62           ld   h,d
62d2: 64           ld   h,h
62d3: 6f           ld   l,a
62d4: 73           ld   (hl),e
62d5: 7a           ld   a,d
62d6: 6c           ld   l,h
62d7: 6e           ld   l,(hl)
62d8: 71           ld   (hl),c
62d9: 64           ld   h,h
62da: 7a           ld   a,d
62db: 73           ld   (hl),e
62dc: 68           ld   l,b
62dd: 6c           ld   l,h
62de: 64           ld   h,h
62df: 5a           ld   e,d
62e0: 7a           ld   a,d
62e1: 40           ld   b,b
62e2: ff           rst  $38
62e3: 22 d1 af     ld   ($AFD1),hl
62e6: 44           ld   b,h
62e7: 45           ld   b,l
62e8: 40           ld   b,b
62e9: 54           ld   d,h
62ea: 55           ld   d,l
62eb: 40           ld   b,b
62ec: ff           rst  $38
62ed: 22 d1 93     ld   ($93D1),hl
62f0: 52           ld   d,d
62f1: 6f           ld   l,a
62f2: 68           ld   l,b
62f3: 6d           ld   l,l
62f4: 6d           ld   l,l
62f5: 68           ld   l,b
62f6: 6d           ld   l,l
62f7: 66           ld   h,(hl)
62f8: 7a           ld   a,d
62f9: 52           ld   d,d
62fa: 62           ld   h,d
62fb: 74           ld   (hl),h
62fc: 6b           ld   l,e
62fd: 6b           ld   l,e
62fe: 7a           ld   a,d
62ff: 62           ld   h,d
6300: 60           ld   h,b
6301: 6d           ld   l,l
6302: 7c           ld   a,h
6303: 73           ld   (hl),e
6304: 7a           ld   a,d
6305: 61           ld   h,c
6306: 64           ld   h,h
6307: 7a           ld   a,d
6308: 7a           ld   a,d
6309: 7a           ld   a,d
630a: 7a           ld   a,d
630b: 7a           ld   a,d
630c: 40           ld   b,b
630d: 7a           ld   a,d
630e: 7a           ld   a,d
630f: 7a           ld   a,d
6310: 7a           ld   a,d
6311: 7a           ld   a,d
6312: 7a           ld   a,d
6313: 7a           ld   a,d
6314: 7a           ld   a,d
6315: 7a           ld   a,d
6316: 7a           ld   a,d
6317: 7a           ld   a,d
6318: 7a           ld   a,d
6319: 7a           ld   a,d
631a: 7a           ld   a,d
631b: 7a           ld   a,d
631c: 7a           ld   a,d
631d: 7a           ld   a,d
631e: 7a           ld   a,d
631f: 63           ld   h,e
6320: 64           ld   h,h
6321: 72           ld   (hl),d
6322: 73           ld   (hl),e
6323: 71           ld   (hl),c
6324: 6e           ld   l,(hl)
6325: 78           ld   a,b
6326: 64           ld   h,h
6327: 63           ld   h,e
6328: 5a           ld   e,d
6329: 40           ld   b,b
632a: ff           rst  $38
632b: 22 d1 93     ld   ($93D1),hl
632e: 7a           ld   a,d
632f: 7a           ld   a,d
6330: 7a           ld   a,d
6331: 7a           ld   a,d
6332: 7a           ld   a,d
6333: 7a           ld   a,d
6334: 7a           ld   a,d
6335: 7a           ld   a,d
6336: 7a           ld   a,d
6337: 7a           ld   a,d
6338: 7a           ld   a,d
6339: 7a           ld   a,d
633a: 7a           ld   a,d
633b: 7a           ld   a,d
633c: 7a           ld   a,d
633d: 7a           ld   a,d
633e: 7a           ld   a,d
633f: 7a           ld   a,d
6340: 7a           ld   a,d
6341: 7a           ld   a,d
6342: 7a           ld   a,d
6343: 7a           ld   a,d
6344: 7a           ld   a,d
6345: 7a           ld   a,d
6346: 7a           ld   a,d
6347: 7a           ld   a,d
6348: 7a           ld   a,d
6349: 7a           ld   a,d
634a: 40           ld   b,b
634b: 4f           ld   c,a
634c: 6b           ld   l,e
634d: 64           ld   h,h
634e: 60           ld   h,b
634f: 72           ld   (hl),d
6350: 64           ld   h,h
6351: 7a           ld   a,d
6352: 60           ld   h,b
6353: 62           ld   h,d
6354: 62           ld   h,d
6355: 64           ld   h,h
6356: 6f           ld   l,a
6357: 73           ld   (hl),e
6358: 7a           ld   a,d
6359: 6c           ld   l,h
635a: 78           ld   a,b
635b: 7a           ld   a,d
635c: 66           ld   h,(hl)
635d: 71           ld   (hl),c
635e: 60           ld   h,b
635f: 73           ld   (hl),e
6360: 68           ld   l,b
6361: 73           ld   (hl),e
6362: 74           ld   (hl),h
6363: 63           ld   h,e
6364: 64           ld   h,h
6365: 5a           ld   e,d
6366: 7a           ld   a,d
6367: 40           ld   b,b
6368: ff           rst  $38
6369: 22 d1 93     ld   ($93D1),hl
636c: 53           ld   d,e
636d: 6e           ld   l,(hl)
636e: 7a           ld   a,d
636f: 68           ld   l,b
6370: 6d           ld   l,l
6371: 62           ld   h,d
6372: 71           ld   (hl),c
6373: 64           ld   h,h
6374: 60           ld   h,b
6375: 72           ld   (hl),d
6376: 64           ld   h,h
6377: 7a           ld   a,d
6378: 78           ld   a,b
6379: 6e           ld   l,(hl)
637a: 74           ld   (hl),h
637b: 71           ld   (hl),c
637c: 7a           ld   a,d
637d: 64           ld   h,h
637e: 60           ld   h,b
637f: 71           ld   (hl),c
6380: 6d           ld   l,l
6381: 68           ld   l,b
6382: 6d           ld   l,l
6383: 66           ld   h,(hl)
6384: 72           ld   (hl),d
6385: 7d           ld   a,l
6386: 7a           ld   a,d
6387: 7a           ld   a,d
6388: 40           ld   b,b
6389: 7a           ld   a,d
638a: 7a           ld   a,d
638b: 7a           ld   a,d
638c: 7a           ld   a,d
638d: 7a           ld   a,d
638e: 7a           ld   a,d
638f: 7a           ld   a,d
6390: 7a           ld   a,d
6391: 72           ld   (hl),d
6392: 64           ld   h,h
6393: 64           ld   h,h
6394: 6a           ld   l,d
6395: 7a           ld   a,d
6396: 67           ld   h,a
6397: 68           ld   l,b
6398: 63           ld   h,e
6399: 63           ld   h,e
639a: 64           ld   h,h
639b: 6d           ld   l,l
639c: 7a           ld   a,d
639d: 72           ld   (hl),d
639e: 78           ld   a,b
639f: 6c           ld   l,h
63a0: 61           ld   h,c
63a1: 6e           ld   l,(hl)
63a2: 6b           ld   l,e
63a3: 72           ld   (hl),d
63a4: 5a           ld   e,d
63a5: 40           ld   b,b
63a6: ff           rst  $38
63a7: af           xor  a
63a8: 32 0a e9     ld   ($E90A),a
63ab: 32 0b e9     ld   ($E90B),a
63ae: cd fd 03     call $03FD
63b1: 3e 80        ld   a,$80
63b3: cd 5b 03     call $035B
63b6: 3e 06        ld   a,$06
63b8: cd 65 03     call $0365
63bb: 16 03        ld   d,$03
63bd: cd d0 03     call $03D0
63c0: cd 04 03     call $0304
63c3: 21 80 e1     ld   hl,$E180
63c6: 11 81 e1     ld   de,$E181
63c9: 01 1f 00     ld   bc,$001F
63cc: 36 00        ld   (hl),$00
63ce: ed b0        ldir
63d0: 21 40 f4     ld   hl,$F440
63d3: 11 41 f4     ld   de,$F441
63d6: 01 bf 09     ld   bc,$09BF
63d9: 36 00        ld   (hl),$00
63db: ed b0        ldir
63dd: 21 a0 ea     ld   hl,$EAA0
63e0: 06 c0        ld   b,$C0
63e2: 7e           ld   a,(hl)
63e3: f6 01        or   $01
63e5: ee 01        xor  $01
63e7: 77           ld   (hl),a
63e8: 23           inc  hl
63e9: 23           inc  hl
63ea: 23           inc  hl
63eb: 23           inc  hl
63ec: 10 f4        djnz $63E2
63ee: 3e 02        ld   a,$02
63f0: cd 09 01     call $0109
63f3: 3e 04        ld   a,$04
63f5: cd 09 01     call $0109
63f8: 3e 01        ld   a,$01
63fa: cd 09 01     call $0109
63fd: 21 a1 d0     ld   hl,$D0A1
6400: 11 a2 d0     ld   de,$D0A2
6403: 01 04 00     ld   bc,$0004
6406: 36 20        ld   (hl),$20
6408: ed b0        ldir
640a: 2a 30 e0     ld   hl,($E030)
640d: 22 38 e0     ld   ($E038),hl
6410: 2a 32 e0     ld   hl,($E032)
6413: 22 3a e0     ld   ($E03A),hl
6416: 3a a1 f3     ld   a,($F3A1)
6419: 87           add  a,a
641a: 87           add  a,a
641b: 5f           ld   e,a
641c: 16 00        ld   d,$00
641e: 21 e3 69     ld   hl,$69E3
6421: 19           add  hl,de
6422: 56           ld   d,(hl)
6423: 23           inc  hl
6424: 5e           ld   e,(hl)
6425: ed 53 30 e0  ld   ($E030),de
6429: 23           inc  hl
642a: 56           ld   d,(hl)
642b: 23           inc  hl
642c: 5e           ld   e,(hl)
642d: ed 53 32 e0  ld   ($E032),de
6431: 21 03 6a     ld   hl,$6A03
6434: cd 46 69     call $6946
6437: 21 83 6a     ld   hl,$6A83
643a: cd 46 69     call $6946
643d: 21 7f 6b     ld   hl,$6B7F
6440: cd 46 69     call $6946
6443: 21 83 6c     ld   hl,$6C83
6446: 11 28 fe     ld   de,$FE28
6449: 01 28 00     ld   bc,$0028
644c: ed b0        ldir
644e: 21 bf 6c     ld   hl,$6CBF
6451: cd bc 69     call $69BC
6454: 21 82 6d     ld   hl,$6D82
6457: cd bc 69     call $69BC
645a: 3a ac f3     ld   a,($F3AC)
645d: a7           and  a
645e: c4 e2 68     call nz,$68E2
6461: 3a ad f3     ld   a,($F3AD)
6464: cb 3f        srl  a
6466: c4 f9 68     call nz,$68F9
6469: af           xor  a
646a: 32 26 e0     ld   ($E026),a
646d: 32 27 e0     ld   ($E027),a
6470: 3e 2c        ld   a,$2C
6472: cd e2 03     call $03E2
6475: 3e 80        ld   a,$80
6477: cd 86 03     call $0386
647a: 3e 06        ld   a,$06
647c: cd 91 03     call $0391
647f: 21 8b 6b     ld   hl,$6B8B
6482: cd 46 69     call $6946
6485: cd 24 03     call $0324
6488: cd 87 69     call $6987
648b: 3e 52        ld   a,$52
648d: 32 0a e9     ld   ($E90A),a
6490: 3e 01        ld   a,$01
6492: 01 94 65     ld   bc,$6594
6495: cd f6 00     call $00F6
6498: 3e 02        ld   a,$02
649a: 01 3a 66     ld   bc,$663A
649d: cd f6 00     call $00F6
64a0: fd 21 ac fe  ld   iy,$FEAC
64a4: 21 a3 d0     ld   hl,$D0A3
64a7: 0e 20        ld   c,$20
64a9: 06 05        ld   b,$05
64ab: cd 10 03     call $0310
64ae: 3a 0a e9     ld   a,($E90A)
64b1: a7           and  a
64b2: 28 24        jr   z,$64D8
64b4: 10 f5        djnz $64AB
64b6: 79           ld   a,c
64b7: d6 01        sub  $01
64b9: 27           daa
64ba: 4f           ld   c,a
64bb: fe 99        cp   $99
64bd: 28 11        jr   z,$64D0
64bf: 57           ld   d,a
64c0: 0f           rrca
64c1: 0f           rrca
64c2: 0f           rrca
64c3: 0f           rrca
64c4: e6 0f        and  $0F
64c6: 77           ld   (hl),a
64c7: 7a           ld   a,d
64c8: e6 0f        and  $0F
64ca: 23           inc  hl
64cb: 77           ld   (hl),a
64cc: 2b           dec  hl
64cd: c3 a9 64     jp   $64A9
64d0: 3e 45        ld   a,$45
64d2: 32 0b e9     ld   ($E90B),a
64d5: c3 a9 64     jp   $64A9
64d8: 21 45 6c     ld   hl,$6C45
64db: cd 46 69     call $6946
64de: cd 24 03     call $0324
64e1: 3e 80        ld   a,$80
64e3: cd 5b 03     call $035B
64e6: 3e 06        ld   a,$06
64e8: cd 65 03     call $0365
64eb: 2a 38 e0     ld   hl,($E038)
64ee: 22 30 e0     ld   ($E030),hl
64f1: 2a 3a e0     ld   hl,($E03A)
64f4: 22 32 e0     ld   ($E032),hl
64f7: af           xor  a
64f8: 32 05 e9     ld   ($E905),a
64fb: 32 24 f4     ld   ($F424),a
64fe: 32 25 f4     ld   ($F425),a
6501: 21 e0 d0     ld   hl,$D0E0
6504: 11 e1 d0     ld   de,$D0E1
6507: 01 7f 02     ld   bc,$027F
650a: 36 20        ld   (hl),$20
650c: ed b0        ldir
650e: 21 e0 d4     ld   hl,$D4E0
6511: 11 e1 d4     ld   de,$D4E1
6514: 01 7f 02     ld   bc,$027F
6517: 36 00        ld   (hl),$00
6519: ed b0        ldir
651b: 21 a2 d0     ld   hl,$D0A2
651e: 11 a3 d0     ld   de,$D0A3
6521: 01 04 00     ld   bc,$0004
6524: 36 20        ld   (hl),$20
6526: ed b0        ldir
6528: 16 03        ld   d,$03
652a: cd d0 03     call $03D0
652d: cd 04 03     call $0304
6530: cd 60 26     call $2660
6533: 3a 15 e9     ld   a,($E915)
6536: a7           and  a
6537: c4 5c 19     call nz,$195C
653a: 3e 06        ld   a,$06
653c: cd 91 03     call $0391
653f: 3e 80        ld   a,$80
6541: cd 86 03     call $0386
6544: cd fd 03     call $03FD
6547: 3a a1 f3     ld   a,($F3A1)
654a: c6 21        add  a,$21
654c: cd e2 03     call $03E2
654f: 3a a1 f3     ld   a,($F3A1)
6552: 21 58 65     ld   hl,$6558
6555: c3 08 04     jp   $0408
6558: 70           ld   (hl),b
6559: 65           ld   h,l
655a: 70           ld   (hl),b
655b: 65           ld   h,l
655c: 70           ld   (hl),b
655d: 65           ld   h,l
655e: 68           ld   l,b
655f: 65           ld   h,l
6560: 70           ld   (hl),b
6561: 65           ld   h,l
6562: 70           ld   (hl),b
6563: 65           ld   h,l
6564: 70           ld   (hl),b
6565: 65           ld   h,l
6566: 68           ld   l,b
6567: 65           ld   h,l
6568: 3e 02        ld   a,$02
656a: 01 93 27     ld   bc,$2793
656d: cd f6 00     call $00F6
6570: 3e 04        ld   a,$04
6572: 01 12 2a     ld   bc,$2A12
6575: cd f6 00     call $00F6
6578: 16 00        ld   d,$00
657a: 1e 10        ld   e,$10
657c: cd d0 03     call $03D0
657f: cd 20 03     call $0320
6582: 16 01        ld   d,$01
6584: 1e 10        ld   e,$10
6586: cd d0 03     call $03D0
6589: 3e 01        ld   a,$01
658b: 01 20 2b     ld   bc,$2B20
658e: cd f6 00     call $00F6
6591: c3 2b 19     jp   $192B
6594: 31 80 e3     ld   sp,$E380
6597: fb           ei
6598: cd 28 68     call $6828
659b: 16 ff        ld   d,$FF
659d: cd 00 03     call $0300
65a0: cd 31 69     call $6931
65a3: 5f           ld   e,a
65a4: 7b           ld   a,e
65a5: e6 08        and  $08
65a7: 28 16        jr   z,$65BF
65a9: 3a 26 e0     ld   a,($E026)
65ac: fe 05        cp   $05
65ae: 28 0f        jr   z,$65BF
65b0: 3a 27 e0     ld   a,($E027)
65b3: 3d           dec  a
65b4: 32 27 e0     ld   ($E027),a
65b7: fe ff        cp   $FF
65b9: 20 04        jr   nz,$65BF
65bb: 3c           inc  a
65bc: 32 27 e0     ld   ($E027),a
65bf: 7b           ld   a,e
65c0: e6 04        and  $04
65c2: 28 0f        jr   z,$65D3
65c4: 3a 27 e0     ld   a,($E027)
65c7: 3c           inc  a
65c8: 32 27 e0     ld   ($E027),a
65cb: fe 02        cp   $02
65cd: 20 04        jr   nz,$65D3
65cf: 3d           dec  a
65d0: 32 27 e0     ld   ($E027),a
65d3: 7b           ld   a,e
65d4: e6 02        and  $02
65d6: 28 0f        jr   z,$65E7
65d8: 3a 26 e0     ld   a,($E026)
65db: 3d           dec  a
65dc: 32 26 e0     ld   ($E026),a
65df: fe ff        cp   $FF
65e1: 20 04        jr   nz,$65E7
65e3: 3c           inc  a
65e4: 32 26 e0     ld   ($E026),a
65e7: 7b           ld   a,e
65e8: e6 01        and  $01
65ea: 28 2a        jr   z,$6616
65ec: 3a 27 e0     ld   a,($E027)
65ef: fe 01        cp   $01
65f1: 28 13        jr   z,$6606
65f3: 3a 26 e0     ld   a,($E026)
65f6: 3c           inc  a
65f7: 32 26 e0     ld   ($E026),a
65fa: fe 05        cp   $05
65fc: c2 16 66     jp   nz,$6616
65ff: 3d           dec  a
6600: 32 26 e0     ld   ($E026),a
6603: c3 16 66     jp   $6616
6606: 3a 26 e0     ld   a,($E026)
6609: 3c           inc  a
660a: 32 26 e0     ld   ($E026),a
660d: fe 06        cp   $06
660f: c2 16 66     jp   nz,$6616
6612: 3d           dec  a
6613: 32 26 e0     ld   ($E026),a
6616: d5           push de
6617: cd 28 68     call $6828
661a: d1           pop  de
661b: 7b           ld   a,e
661c: a7           and  a
661d: ca 9b 65     jp   z,$659B
6620: 14           inc  d
6621: 28 06        jr   z,$6629
6623: cd 0c 03     call $030C
6626: c3 9d 65     jp   $659D
6629: 06 1e        ld   b,$1E
662b: cd 31 69     call $6931
662e: a7           and  a
662f: ca 9b 65     jp   z,$659B
6632: cd 00 03     call $0300
6635: 10 f4        djnz $662B
6637: c3 9d 65     jp   $659D
663a: 31 c0 e3     ld   sp,$E3C0
663d: fb           ei
663e: cd 31 69     call $6931
6641: e6 70        and  $70
6643: ca fe 67     jp   z,$67FE
6646: 3a 27 e0     ld   a,($E027)
6649: 87           add  a,a
664a: 47           ld   b,a
664b: 87           add  a,a
664c: 80           add  a,b
664d: 47           ld   b,a
664e: 3a 26 e0     ld   a,($E026)
6651: 80           add  a,b
6652: 5f           ld   e,a
6653: 16 00        ld   d,$00
6655: 21 75 6e     ld   hl,$6E75
6658: 19           add  hl,de
6659: 7e           ld   a,(hl)
665a: 21 60 66     ld   hl,$6660
665d: c3 08 04     jp   $0408
6660: fe 67        cp   $67
6662: 78           ld   a,b
6663: 66           ld   h,(hl)
6664: 7c           ld   a,h
6665: 66           ld   h,(hl)
6666: 80           add  a,b
6667: 66           ld   h,(hl)
6668: 84           add  a,h
6669: 66           ld   h,(hl)
666a: e0           ret  po
666b: 66           ld   h,(hl)
666c: e4 66 e8     call po,$E866
666f: 66           ld   h,(hl)
6670: ec 66 4c     call pe,$4C66
6673: 67           ld   h,a
6674: 87           add  a,a
6675: 67           ld   h,a
6676: 0a           ld   a,(bc)
6677: 68           ld   l,b
6678: 0e 01        ld   c,$01
667a: 18 0a        jr   $6686
667c: 0e 02        ld   c,$02
667e: 18 06        jr   $6686
6680: 0e 03        ld   c,$03
6682: 18 02        jr   $6686
6684: 0e 04        ld   c,$04
6686: 3a 22 e0     ld   a,($E022)
6689: 87           add  a,a
668a: 47           ld   b,a
668b: 87           add  a,a
668c: 87           add  a,a
668d: 80           add  a,b
668e: 5f           ld   e,a
668f: 16 00        ld   d,$00
6691: 21 81 6e     ld   hl,$6E81
6694: 19           add  hl,de
6695: 79           ld   a,c
6696: 87           add  a,a
6697: 5f           ld   e,a
6698: 16 00        ld   d,$00
669a: 19           add  hl,de
669b: 5e           ld   e,(hl)
669c: 23           inc  hl
669d: 56           ld   d,(hl)
669e: 2a a7 f3     ld   hl,($F3A7)
66a1: a7           and  a
66a2: ed 52        sbc  hl,de
66a4: 30 09        jr   nc,$66AF
66a6: 21 c9 6b     ld   hl,$6BC9
66a9: cd 46 69     call $6946
66ac: c3 fe 67     jp   $67FE
66af: 3a ac f3     ld   a,($F3AC)
66b2: b9           cp   c
66b3: d2 fe 67     jp   nc,$67FE
66b6: 22 a7 f3     ld   ($F3A7),hl
66b9: 79           ld   a,c
66ba: 32 ac f3     ld   ($F3AC),a
66bd: 3a 22 e0     ld   a,($E022)
66c0: 47           ld   b,a
66c1: 87           add  a,a
66c2: 87           add  a,a
66c3: 80           add  a,b
66c4: 5f           ld   e,a
66c5: 16 00        ld   d,$00
66c7: 21 21 6f     ld   hl,$6F21
66ca: 19           add  hl,de
66cb: 06 00        ld   b,$00
66cd: 09           add  hl,bc
66ce: 7e           ld   a,(hl)
66cf: cd d1 4f     call $4FD1
66d2: cd b2 24     call $24B2
66d5: cd f3 25     call $25F3
66d8: 3e 12        ld   a,$12
66da: cd e2 03     call $03E2
66dd: c3 eb 67     jp   $67EB
66e0: 0e 01        ld   c,$01
66e2: 18 0a        jr   $66EE
66e4: 0e 02        ld   c,$02
66e6: 18 06        jr   $66EE
66e8: 0e 03        ld   c,$03
66ea: 18 02        jr   $66EE
66ec: 0e 04        ld   c,$04
66ee: 3a 22 e0     ld   a,($E022)
66f1: 87           add  a,a
66f2: 47           ld   b,a
66f3: 87           add  a,a
66f4: 87           add  a,a
66f5: 80           add  a,b
66f6: 5f           ld   e,a
66f7: 16 00        ld   d,$00
66f9: 21 d1 6e     ld   hl,$6ED1
66fc: 19           add  hl,de
66fd: 79           ld   a,c
66fe: 87           add  a,a
66ff: 5f           ld   e,a
6700: 16 00        ld   d,$00
6702: 19           add  hl,de
6703: 5e           ld   e,(hl)
6704: 23           inc  hl
6705: 56           ld   d,(hl)
6706: 2a a7 f3     ld   hl,($F3A7)
6709: a7           and  a
670a: ed 52        sbc  hl,de
670c: 30 09        jr   nc,$6717
670e: 21 c9 6b     ld   hl,$6BC9
6711: cd 46 69     call $6946
6714: c3 fe 67     jp   $67FE
6717: 41           ld   b,c
6718: cb 21        sla  c
671a: 3a ad f3     ld   a,($F3AD)
671d: b9           cp   c
671e: d2 fe 67     jp   nc,$67FE
6721: 22 a7 f3     ld   ($F3A7),hl
6724: 79           ld   a,c
6725: 32 ad f3     ld   ($F3AD),a
6728: 48           ld   c,b
6729: 3a 22 e0     ld   a,($E022)
672c: 47           ld   b,a
672d: 87           add  a,a
672e: 87           add  a,a
672f: 80           add  a,b
6730: 5f           ld   e,a
6731: 16 00        ld   d,$00
6733: 21 49 6f     ld   hl,$6F49
6736: 19           add  hl,de
6737: 06 00        ld   b,$00
6739: 09           add  hl,bc
673a: 7e           ld   a,(hl)
673b: cd d1 4f     call $4FD1
673e: cd b2 24     call $24B2
6741: cd f3 25     call $25F3
6744: 3e 12        ld   a,$12
6746: cd e2 03     call $03E2
6749: c3 eb 67     jp   $67EB
674c: 3a ab f3     ld   a,($F3AB)
674f: fe 63        cp   $63
6751: 28 14        jr   z,$6767
6753: 2a a7 f3     ld   hl,($F3A7)
6756: 11 1e 00     ld   de,$001E
6759: a7           and  a
675a: ed 52        sbc  hl,de
675c: 30 12        jr   nc,$6770
675e: 21 c9 6b     ld   hl,$6BC9
6761: cd 46 69     call $6946
6764: c3 fe 67     jp   $67FE
6767: 21 07 6c     ld   hl,$6C07
676a: cd 46 69     call $6946
676d: c3 fe 67     jp   $67FE
6770: 22 a7 f3     ld   ($F3A7),hl
6773: 3e 0f        ld   a,$0F
6775: cd d1 4f     call $4FD1
6778: 21 ab f3     ld   hl,$F3AB
677b: 34           inc  (hl)
677c: cd 05 50     call $5005
677f: 3e 12        ld   a,$12
6781: cd e2 03     call $03E2
6784: c3 eb 67     jp   $67EB
6787: 3a b0 f3     ld   a,($F3B0)
678a: fe 63        cp   $63
678c: 28 14        jr   z,$67A2
678e: 2a a7 f3     ld   hl,($F3A7)
6791: 11 96 00     ld   de,$0096
6794: a7           and  a
6795: ed 52        sbc  hl,de
6797: 30 12        jr   nc,$67AB
6799: 21 c9 6b     ld   hl,$6BC9
679c: cd 46 69     call $6946
679f: c3 fe 67     jp   $67FE
67a2: 21 07 6c     ld   hl,$6C07
67a5: cd 46 69     call $6946
67a8: c3 fe 67     jp   $67FE
67ab: 22 a7 f3     ld   ($F3A7),hl
67ae: 3e 23        ld   a,$23
67b0: cd d1 4f     call $4FD1
67b3: 3e 12        ld   a,$12
67b5: cd e2 03     call $03E2
67b8: 3a 15 e9     ld   a,($E915)
67bb: 47           ld   b,a
67bc: 3a 28 e0     ld   a,($E028)
67bf: b0           or   b
67c0: 28 22        jr   z,$67E4
67c2: af           xor  a
67c3: 32 15 e9     ld   ($E915),a
67c6: 32 18 e9     ld   ($E918),a
67c9: 32 28 e0     ld   ($E028),a
67cc: 32 21 f4     ld   ($F421),a
67cf: 3e 03        ld   a,$03
67d1: cd 09 01     call $0109
67d4: 21 90 d0     ld   hl,$D090
67d7: 11 91 d0     ld   de,$D091
67da: 01 07 00     ld   bc,$0007
67dd: 36 20        ld   (hl),$20
67df: ed b0        ldir
67e1: c3 eb 67     jp   $67EB
67e4: 21 b0 f3     ld   hl,$F3B0
67e7: 34           inc  (hl)
67e8: cd f3 4f     call $4FF3
67eb: cd 9a 68     call $689A
67ee: cd 04 03     call $0304
67f1: 3a 0b e9     ld   a,($E90B)
67f4: a7           and  a
67f5: 20 13        jr   nz,$680A
67f7: cd 31 69     call $6931
67fa: e6 70        and  $70
67fc: 20 f0        jr   nz,$67EE
67fe: cd 04 03     call $0304
6801: 3a 0b e9     ld   a,($E90B)
6804: a7           and  a
6805: 20 03        jr   nz,$680A
6807: c3 3e 66     jp   $663E
680a: af           xor  a
680b: 32 0a e9     ld   ($E90A),a
680e: fd 77 02     ld   (iy+$02),a
6811: fd 77 06     ld   (iy+$06),a
6814: fd 77 0a     ld   (iy+$0a),a
6817: fd 77 0e     ld   (iy+$0e),a
681a: fd 77 12     ld   (iy+$12),a
681d: fd 77 16     ld   (iy+$16),a
6820: 3e 01        ld   a,$01
6822: cd 09 01     call $0109
6825: cd 35 01     call $0135
6828: 3a 27 e0     ld   a,($E027)
682b: 87           add  a,a
682c: 47           ld   b,a
682d: 87           add  a,a
682e: 80           add  a,b
682f: 47           ld   b,a
6830: 3a 26 e0     ld   a,($E026)
6833: 80           add  a,b
6834: 6f           ld   l,a
6835: 26 00        ld   h,$00
6837: 29           add  hl,hl
6838: 29           add  hl,hl
6839: 11 45 6e     ld   de,$6E45
683c: 19           add  hl,de
683d: fd 36 01 21  ld   (iy+$01),$21
6841: fd 36 05 21  ld   (iy+$05),$21
6845: fd 36 09 21  ld   (iy+$09),$21
6849: fd 36 0d 21  ld   (iy+$0d),$21
684d: fd 36 11 21  ld   (iy+$11),$21
6851: fd 36 15 21  ld   (iy+$15),$21
6855: fd 36 00 48  ld   (iy+$00),$48
6859: fd 36 04 49  ld   (iy+$04),$49
685d: fd 36 08 4a  ld   (iy+$08),$4A
6861: fd 36 0c 50  ld   (iy+$0c),$50
6865: fd 36 10 51  ld   (iy+$10),$51
6869: fd 36 14 52  ld   (iy+$14),$52
686d: 7e           ld   a,(hl)
686e: fd 77 03     ld   (iy+$03),a
6871: fd 77 0f     ld   (iy+$0f),a
6874: 23           inc  hl
6875: 86           add  a,(hl)
6876: fd 77 07     ld   (iy+$07),a
6879: fd 77 13     ld   (iy+$13),a
687c: 86           add  a,(hl)
687d: fd 77 0b     ld   (iy+$0b),a
6880: fd 77 17     ld   (iy+$17),a
6883: 23           inc  hl
6884: 7e           ld   a,(hl)
6885: fd 77 02     ld   (iy+$02),a
6888: fd 77 06     ld   (iy+$06),a
688b: fd 77 0a     ld   (iy+$0a),a
688e: 23           inc  hl
688f: 86           add  a,(hl)
6890: fd 77 0e     ld   (iy+$0e),a
6893: fd 77 12     ld   (iy+$12),a
6896: fd 77 16     ld   (iy+$16),a
6899: c9           ret
689a: 3e 01        ld   a,$01
689c: cd 09 01     call $0109
689f: 06 08        ld   b,$08
68a1: fd 36 01 22  ld   (iy+$01),$22
68a5: fd 36 05 22  ld   (iy+$05),$22
68a9: fd 36 09 22  ld   (iy+$09),$22
68ad: fd 36 0d 22  ld   (iy+$0d),$22
68b1: fd 36 11 22  ld   (iy+$11),$22
68b5: fd 36 15 22  ld   (iy+$15),$22
68b9: cd 00 03     call $0300
68bc: fd 36 01 21  ld   (iy+$01),$21
68c0: fd 36 05 21  ld   (iy+$05),$21
68c4: fd 36 09 21  ld   (iy+$09),$21
68c8: fd 36 0d 21  ld   (iy+$0d),$21
68cc: fd 36 11 21  ld   (iy+$11),$21
68d0: fd 36 15 21  ld   (iy+$15),$21
68d4: cd 00 03     call $0300
68d7: 10 c8        djnz $68A1
68d9: 3e 01        ld   a,$01
68db: 01 94 65     ld   bc,$6594
68de: cd f6 00     call $00F6
68e1: c9           ret
68e2: 47           ld   b,a
68e3: c5           push bc
68e4: 05           dec  b
68e5: 78           ld   a,b
68e6: 87           add  a,a
68e7: 5f           ld   e,a
68e8: 16 00        ld   d,$00
68ea: 21 af 6c     ld   hl,$6CAF
68ed: 19           add  hl,de
68ee: 5e           ld   e,(hl)
68ef: 23           inc  hl
68f0: 56           ld   d,(hl)
68f1: eb           ex   de,hl
68f2: cd 10 69     call $6910
68f5: c1           pop  bc
68f6: 10 eb        djnz $68E3
68f8: c9           ret
68f9: 47           ld   b,a
68fa: c5           push bc
68fb: 05           dec  b
68fc: 78           ld   a,b
68fd: 87           add  a,a
68fe: 5f           ld   e,a
68ff: 16 00        ld   d,$00
6901: 21 b7 6c     ld   hl,$6CB7
6904: 19           add  hl,de
6905: 5e           ld   e,(hl)
6906: 23           inc  hl
6907: 56           ld   d,(hl)
6908: eb           ex   de,hl
6909: cd 10 69     call $6910
690c: c1           pop  bc
690d: 10 eb        djnz $68FA
690f: c9           ret
6910: 11 ab 6c     ld   de,$6CAB
6913: 06 02        ld   b,$02
6915: c5           push bc
6916: 1a           ld   a,(de)
6917: 77           ld   (hl),a
6918: cb d4        set  2,h
691a: 36 20        ld   (hl),$20
691c: cb 94        res  2,h
691e: 23           inc  hl
691f: 13           inc  de
6920: 1a           ld   a,(de)
6921: 77           ld   (hl),a
6922: cb d4        set  2,h
6924: 36 20        ld   (hl),$20
6926: cb 94        res  2,h
6928: 01 1f 00     ld   bc,$001F
692b: 09           add  hl,bc
692c: 13           inc  de
692d: c1           pop  bc
692e: 10 e5        djnz $6915
6930: c9           ret
6931: db 04        in   a,($04)
6933: 2f           cpl
6934: e6 80        and  $80
6936: 20 06        jr   nz,$693E
6938: 3a 00 e9     ld   a,($E900)
693b: a7           and  a
693c: 20 04        jr   nz,$6942
693e: db 01        in   a,($01)
6940: 2f           cpl
6941: c9           ret
6942: db 02        in   a,($02)
6944: 2f           cpl
6945: c9           ret
6946: 5e           ld   e,(hl)
6947: 23           inc  hl
6948: 56           ld   d,(hl)
6949: 23           inc  hl
694a: 4e           ld   c,(hl)
694b: 23           inc  hl
694c: eb           ex   de,hl
694d: e5           push hl
694e: 1a           ld   a,(de)
694f: fe 40        cp   $40
6951: 20 0f        jr   nz,$6962
6953: e1           pop  hl
6954: d5           push de
6955: 11 20 00     ld   de,$0020
6958: 19           add  hl,de
6959: d1           pop  de
695a: e5           push hl
695b: 13           inc  de
695c: 1a           ld   a,(de)
695d: fe ff        cp   $FF
695f: ca 6d 69     jp   z,$696D
6962: 77           ld   (hl),a
6963: cb d4        set  2,h
6965: 71           ld   (hl),c
6966: cb 94        res  2,h
6968: 23           inc  hl
6969: 13           inc  de
696a: c3 4e 69     jp   $694E
696d: e1           pop  hl
696e: 3a 0a e9     ld   a,($E90A)
6971: a7           and  a
6972: c8           ret  z
6973: 3e 01        ld   a,$01
6975: cd 09 01     call $0109
6978: cd 20 03     call $0320
697b: cd 87 69     call $6987
697e: 3e 01        ld   a,$01
6980: 01 94 65     ld   bc,$6594
6983: cd f6 00     call $00F6
6986: c9           ret
6987: 21 22 d2     ld   hl,$D222
698a: 11 23 d2     ld   de,$D223
698d: 01 1b 00     ld   bc,$001B
6990: 36 fd        ld   (hl),$FD
6992: ed b0        ldir
6994: 21 22 d6     ld   hl,$D622
6997: 11 23 d6     ld   de,$D623
699a: 01 1b 00     ld   bc,$001B
699d: 36 01        ld   (hl),$01
699f: ed b0        ldir
69a1: 21 42 d2     ld   hl,$D242
69a4: 11 43 d2     ld   de,$D243
69a7: 01 1b 00     ld   bc,$001B
69aa: 36 fd        ld   (hl),$FD
69ac: ed b0        ldir
69ae: 21 42 d6     ld   hl,$D642
69b1: 11 43 d6     ld   de,$D643
69b4: 01 1b 00     ld   bc,$001B
69b7: 36 01        ld   (hl),$01
69b9: ed b0        ldir
69bb: c9           ret
69bc: 5e           ld   e,(hl)
69bd: 23           inc  hl
69be: 56           ld   d,(hl)
69bf: 23           inc  hl
69c0: 4e           ld   c,(hl)
69c1: 23           inc  hl
69c2: eb           ex   de,hl
69c3: e5           push hl
69c4: d5           push de
69c5: 3a 22 e0     ld   a,($E022)
69c8: 87           add  a,a
69c9: 87           add  a,a
69ca: 87           add  a,a
69cb: 57           ld   d,a
69cc: 87           add  a,a
69cd: 82           add  a,d
69ce: 6f           ld   l,a
69cf: 26 00        ld   h,$00
69d1: d1           pop  de
69d2: 19           add  hl,de
69d3: eb           ex   de,hl
69d4: e1           pop  hl
69d5: 06 18        ld   b,$18
69d7: 1a           ld   a,(de)
69d8: 77           ld   (hl),a
69d9: cb d4        set  2,h
69db: 71           ld   (hl),c
69dc: cb 94        res  2,h
69de: 13           inc  de
69df: 23           inc  hl
69e0: 10 f5        djnz $69D7
69e2: c9           ret
69e3: 00           nop
69e4: 07           rlca
69e5: 00           nop
69e6: 00           nop
69e7: 00           nop
69e8: 04           inc  b
69e9: 40           ld   b,b
69ea: 01 c0 02     ld   bc,$02C0
69ed: c0           ret  nz
69ee: 04           inc  b
69ef: 80           add  a,b
69f0: 06 00        ld   b,$00
69f2: 03           inc  bc
69f3: 80           add  a,b
69f4: 01 00 00     ld   bc,$0000
69f7: 80           add  a,b
69f8: 05           dec  b
69f9: e0           ret  po
69fa: 01 80 06     ld   bc,$0680
69fd: 00           nop
69fe: 03           inc  bc
69ff: 00           nop
6a00: 00           nop
6a01: 00           nop
6a02: 00           nop
6a03: 01 d2 a1     ld   bc,$A1D2
6a06: 75           ld   (hl),l
6a07: 76           halt
6a08: 76           halt
6a09: 76           halt
6a0a: 76           halt
6a0b: 76           halt
6a0c: 76           halt
6a0d: 76           halt
6a0e: 76           halt
6a0f: 76           halt
6a10: 76           halt
6a11: 76           halt
6a12: 76           halt
6a13: 76           halt
6a14: 76           halt
6a15: 76           halt
6a16: 76           halt
6a17: 76           halt
6a18: 76           halt
6a19: 76           halt
6a1a: 76           halt
6a1b: 76           halt
6a1c: 76           halt
6a1d: 76           halt
6a1e: 76           halt
6a1f: 76           halt
6a20: 76           halt
6a21: 76           halt
6a22: 76           halt
6a23: 77           ld   (hl),a
6a24: 40           ld   b,b
6a25: 7c           ld   a,h
6a26: fd           db   $fd
6a27: fd           db   $fd
6a28: fd           db   $fd
6a29: fd           db   $fd
6a2a: fd           db   $fd
6a2b: fd           db   $fd
6a2c: fd           db   $fd
6a2d: fd           db   $fd
6a2e: fd           db   $fd
6a2f: fd           db   $fd
6a30: fd           db   $fd
6a31: fd           db   $fd
6a32: fd           db   $fd
6a33: fd           db   $fd
6a34: fd           db   $fd
6a35: fd           db   $fd
6a36: fd           db   $fd
6a37: fd           db   $fd
6a38: fd           db   $fd
6a39: fd           db   $fd
6a3a: fd           db   $fd
6a3b: fd           db   $fd
6a3c: fd           db   $fd
6a3d: fd           db   $fd
6a3e: fd           db   $fd
6a3f: fd           db   $fd
6a40: fd           db   $fd
6a41: fd           db   $fd
6a42: 78           ld   a,b
6a43: 40           ld   b,b
6a44: 7c           ld   a,h
6a45: fd           db   $fd
6a46: fd           db   $fd
6a47: fd           db   $fd
6a48: fd           db   $fd
6a49: fd           db   $fd
6a4a: fd           db   $fd
6a4b: fd           db   $fd
6a4c: fd           db   $fd
6a4d: fd           db   $fd
6a4e: fd           db   $fd
6a4f: fd           db   $fd
6a50: fd           db   $fd
6a51: fd           db   $fd
6a52: fd           db   $fd
6a53: fd           db   $fd
6a54: fd           db   $fd
6a55: fd           db   $fd
6a56: fd           db   $fd
6a57: fd           db   $fd
6a58: fd           db   $fd
6a59: fd           db   $fd
6a5a: fd           db   $fd
6a5b: fd           db   $fd
6a5c: fd           db   $fd
6a5d: fd           db   $fd
6a5e: fd           db   $fd
6a5f: fd           db   $fd
6a60: fd           db   $fd
6a61: 78           ld   a,b
6a62: 40           ld   b,b
6a63: ad           xor  l
6a64: ae           xor  (hl)
6a65: ae           xor  (hl)
6a66: ae           xor  (hl)
6a67: ae           xor  (hl)
6a68: ae           xor  (hl)
6a69: ae           xor  (hl)
6a6a: ae           xor  (hl)
6a6b: ae           xor  (hl)
6a6c: ae           xor  (hl)
6a6d: ae           xor  (hl)
6a6e: ae           xor  (hl)
6a6f: ae           xor  (hl)
6a70: ae           xor  (hl)
6a71: ae           xor  (hl)
6a72: ae           xor  (hl)
6a73: ae           xor  (hl)
6a74: ae           xor  (hl)
6a75: ae           xor  (hl)
6a76: ae           xor  (hl)
6a77: ae           xor  (hl)
6a78: ae           xor  (hl)
6a79: ae           xor  (hl)
6a7a: ae           xor  (hl)
6a7b: ae           xor  (hl)
6a7c: ae           xor  (hl)
6a7d: ae           xor  (hl)
6a7e: ae           xor  (hl)
6a7f: ae           xor  (hl)
6a80: af           xor  a
6a81: 40           ld   b,b
6a82: ff           rst  $38
6a83: 61           ld   h,c
6a84: d2 a1 bd     jp   nc,$BDA1
6a87: be           cp   (hl)
6a88: be           cp   (hl)
6a89: be           cp   (hl)
6a8a: be           cp   (hl)
6a8b: be           cp   (hl)
6a8c: be           cp   (hl)
6a8d: be           cp   (hl)
6a8e: be           cp   (hl)
6a8f: be           cp   (hl)
6a90: be           cp   (hl)
6a91: be           cp   (hl)
6a92: be           cp   (hl)
6a93: be           cp   (hl)
6a94: be           cp   (hl)
6a95: be           cp   (hl)
6a96: be           cp   (hl)
6a97: be           cp   (hl)
6a98: be           cp   (hl)
6a99: be           cp   (hl)
6a9a: be           cp   (hl)
6a9b: be           cp   (hl)
6a9c: be           cp   (hl)
6a9d: be           cp   (hl)
6a9e: be           cp   (hl)
6a9f: be           cp   (hl)
6aa0: be           cp   (hl)
6aa1: be           cp   (hl)
6aa2: be           cp   (hl)
6aa3: bf           cp   a
6aa4: 40           ld   b,b
6aa5: 7c           ld   a,h
6aa6: ac           xor  h
6aa7: ac           xor  h
6aa8: ac           xor  h
6aa9: ac           xor  h
6aaa: ac           xor  h
6aab: ac           xor  h
6aac: ac           xor  h
6aad: ac           xor  h
6aae: ac           xor  h
6aaf: ac           xor  h
6ab0: ac           xor  h
6ab1: ac           xor  h
6ab2: ac           xor  h
6ab3: ac           xor  h
6ab4: ac           xor  h
6ab5: ac           xor  h
6ab6: ac           xor  h
6ab7: ac           xor  h
6ab8: ac           xor  h
6ab9: ac           xor  h
6aba: ac           xor  h
6abb: ac           xor  h
6abc: ac           xor  h
6abd: ac           xor  h
6abe: ac           xor  h
6abf: ac           xor  h
6ac0: ac           xor  h
6ac1: ac           xor  h
6ac2: 78           ld   a,b
6ac3: 40           ld   b,b
6ac4: 7c           ld   a,h
6ac5: ac           xor  h
6ac6: ac           xor  h
6ac7: ac           xor  h
6ac8: ac           xor  h
6ac9: ac           xor  h
6aca: ac           xor  h
6acb: ac           xor  h
6acc: ac           xor  h
6acd: ac           xor  h
6ace: ac           xor  h
6acf: ac           xor  h
6ad0: ac           xor  h
6ad1: ac           xor  h
6ad2: ac           xor  h
6ad3: ac           xor  h
6ad4: ac           xor  h
6ad5: ac           xor  h
6ad6: ac           xor  h
6ad7: ac           xor  h
6ad8: ac           xor  h
6ad9: ac           xor  h
6ada: ac           xor  h
6adb: ac           xor  h
6adc: ac           xor  h
6add: ac           xor  h
6ade: ac           xor  h
6adf: ac           xor  h
6ae0: ac           xor  h
6ae1: 78           ld   a,b
6ae2: 40           ld   b,b
6ae3: 7c           ld   a,h
6ae4: ac           xor  h
6ae5: ac           xor  h
6ae6: ac           xor  h
6ae7: ac           xor  h
6ae8: ac           xor  h
6ae9: ac           xor  h
6aea: ac           xor  h
6aeb: ac           xor  h
6aec: ac           xor  h
6aed: ac           xor  h
6aee: ac           xor  h
6aef: ac           xor  h
6af0: ac           xor  h
6af1: ac           xor  h
6af2: ac           xor  h
6af3: ac           xor  h
6af4: ac           xor  h
6af5: ac           xor  h
6af6: ac           xor  h
6af7: ac           xor  h
6af8: ac           xor  h
6af9: ac           xor  h
6afa: ac           xor  h
6afb: ac           xor  h
6afc: ac           xor  h
6afd: ac           xor  h
6afe: ac           xor  h
6aff: ac           xor  h
6b00: 78           ld   a,b
6b01: 40           ld   b,b
6b02: 7c           ld   a,h
6b03: ac           xor  h
6b04: ac           xor  h
6b05: ac           xor  h
6b06: ac           xor  h
6b07: ac           xor  h
6b08: ac           xor  h
6b09: ac           xor  h
6b0a: ac           xor  h
6b0b: ac           xor  h
6b0c: ac           xor  h
6b0d: ac           xor  h
6b0e: ac           xor  h
6b0f: ac           xor  h
6b10: ac           xor  h
6b11: ac           xor  h
6b12: ac           xor  h
6b13: ac           xor  h
6b14: ac           xor  h
6b15: ac           xor  h
6b16: ac           xor  h
6b17: ac           xor  h
6b18: ac           xor  h
6b19: ac           xor  h
6b1a: ac           xor  h
6b1b: ac           xor  h
6b1c: ac           xor  h
6b1d: ac           xor  h
6b1e: ac           xor  h
6b1f: 78           ld   a,b
6b20: 40           ld   b,b
6b21: 7c           ld   a,h
6b22: ac           xor  h
6b23: ac           xor  h
6b24: ac           xor  h
6b25: ac           xor  h
6b26: ac           xor  h
6b27: ac           xor  h
6b28: ac           xor  h
6b29: ac           xor  h
6b2a: ac           xor  h
6b2b: ac           xor  h
6b2c: ac           xor  h
6b2d: ac           xor  h
6b2e: ac           xor  h
6b2f: ac           xor  h
6b30: ac           xor  h
6b31: ac           xor  h
6b32: ac           xor  h
6b33: ac           xor  h
6b34: ac           xor  h
6b35: ac           xor  h
6b36: ac           xor  h
6b37: ac           xor  h
6b38: ac           xor  h
6b39: ac           xor  h
6b3a: ac           xor  h
6b3b: ac           xor  h
6b3c: ac           xor  h
6b3d: ac           xor  h
6b3e: 78           ld   a,b
6b3f: 40           ld   b,b
6b40: 7c           ld   a,h
6b41: ac           xor  h
6b42: ac           xor  h
6b43: ac           xor  h
6b44: ac           xor  h
6b45: ac           xor  h
6b46: ac           xor  h
6b47: ac           xor  h
6b48: ac           xor  h
6b49: ac           xor  h
6b4a: ac           xor  h
6b4b: ac           xor  h
6b4c: ac           xor  h
6b4d: ac           xor  h
6b4e: ac           xor  h
6b4f: ac           xor  h
6b50: ac           xor  h
6b51: ac           xor  h
6b52: ac           xor  h
6b53: ac           xor  h
6b54: ac           xor  h
6b55: ac           xor  h
6b56: ac           xor  h
6b57: ac           xor  h
6b58: ac           xor  h
6b59: ac           xor  h
6b5a: ac           xor  h
6b5b: ac           xor  h
6b5c: ac           xor  h
6b5d: 78           ld   a,b
6b5e: 40           ld   b,b
6b5f: 7b           ld   a,e
6b60: 7a           ld   a,d
6b61: 7a           ld   a,d
6b62: 7a           ld   a,d
6b63: 7a           ld   a,d
6b64: 7a           ld   a,d
6b65: 7a           ld   a,d
6b66: 7a           ld   a,d
6b67: 7a           ld   a,d
6b68: 7a           ld   a,d
6b69: 7a           ld   a,d
6b6a: 7a           ld   a,d
6b6b: 7a           ld   a,d
6b6c: 7a           ld   a,d
6b6d: 7a           ld   a,d
6b6e: 7a           ld   a,d
6b6f: 7a           ld   a,d
6b70: 7a           ld   a,d
6b71: 7a           ld   a,d
6b72: 7a           ld   a,d
6b73: 7a           ld   a,d
6b74: 7a           ld   a,d
6b75: 7a           ld   a,d
6b76: 7a           ld   a,d
6b77: 7a           ld   a,d
6b78: 7a           ld   a,d
6b79: 7a           ld   a,d
6b7a: 7a           ld   a,d
6b7b: 7a           ld   a,d
6b7c: 79           ld   a,c
6b7d: 40           ld   b,b
6b7e: ff           rst  $38
6b7f: 1b           dec  de
6b80: d3 20        out  ($20),a
6b82: 89           adc  a,c
6b83: 8a           adc  a,d
6b84: 8b           adc  a,e
6b85: 40           ld   b,b
6b86: 99           sbc  a,c
6b87: 9a           sbc  a,d
6b88: 9b           sbc  a,e
6b89: 40           ld   b,b
6b8a: ff           rst  $38
6b8b: 22 d2 93     ld   ($93D2),hl
6b8e: 4c           ld   c,h
6b8f: 60           ld   h,b
6b90: 78           ld   a,b
6b91: 61           ld   h,c
6b92: 64           ld   h,h
6b93: 7b           ld   a,e
6b94: 7a           ld   a,d
6b95: 48           ld   c,b
6b96: 7a           ld   a,d
6b97: 62           ld   h,d
6b98: 60           ld   h,b
6b99: 6d           ld   l,l
6b9a: 7a           ld   a,d
6b9b: 72           ld   (hl),d
6b9c: 64           ld   h,h
6b9d: 6b           ld   l,e
6b9e: 6b           ld   l,e
6b9f: 7a           ld   a,d
6ba0: 78           ld   a,b
6ba1: 6e           ld   l,(hl)
6ba2: 74           ld   (hl),h
6ba3: 7a           ld   a,d
6ba4: 7a           ld   a,d
6ba5: 7a           ld   a,d
6ba6: 7a           ld   a,d
6ba7: 7a           ld   a,d
6ba8: 7a           ld   a,d
6ba9: 7a           ld   a,d
6baa: 40           ld   b,b
6bab: 7a           ld   a,d
6bac: 7a           ld   a,d
6bad: 7a           ld   a,d
6bae: 7a           ld   a,d
6baf: 7a           ld   a,d
6bb0: 7a           ld   a,d
6bb1: 7a           ld   a,d
6bb2: 7a           ld   a,d
6bb3: 7a           ld   a,d
6bb4: 7a           ld   a,d
6bb5: 7a           ld   a,d
6bb6: 7a           ld   a,d
6bb7: 7a           ld   a,d
6bb8: 7a           ld   a,d
6bb9: 7a           ld   a,d
6bba: 7a           ld   a,d
6bbb: 72           ld   (hl),d
6bbc: 6e           ld   l,(hl)
6bbd: 6c           ld   l,h
6bbe: 64           ld   h,h
6bbf: 73           ld   (hl),e
6bc0: 67           ld   h,a
6bc1: 68           ld   l,b
6bc2: 6d           ld   l,l
6bc3: 66           ld   h,(hl)
6bc4: 5a           ld   e,d
6bc5: 5a           ld   e,d
6bc6: 5a           ld   e,d
6bc7: 40           ld   b,b
6bc8: ff           rst  $38
6bc9: 22 d2 93     ld   ($93D2),hl
6bcc: 52           ld   d,d
6bcd: 6e           ld   l,(hl)
6bce: 71           ld   (hl),c
6bcf: 71           ld   (hl),c
6bd0: 78           ld   a,b
6bd1: 7b           ld   a,e
6bd2: 7a           ld   a,d
6bd3: 78           ld   a,b
6bd4: 6e           ld   l,(hl)
6bd5: 74           ld   (hl),h
6bd6: 7a           ld   a,d
6bd7: 63           ld   h,e
6bd8: 6e           ld   l,(hl)
6bd9: 6d           ld   l,l
6bda: 7c           ld   a,h
6bdb: 73           ld   (hl),e
6bdc: 7a           ld   a,d
6bdd: 67           ld   h,a
6bde: 60           ld   h,b
6bdf: 75           ld   (hl),l
6be0: 64           ld   h,h
6be1: 7a           ld   a,d
6be2: 64           ld   h,h
6be3: 6d           ld   l,l
6be4: 6e           ld   l,(hl)
6be5: 74           ld   (hl),h
6be6: 66           ld   h,(hl)
6be7: 67           ld   h,a
6be8: 40           ld   b,b
6be9: 7a           ld   a,d
6bea: 7a           ld   a,d
6beb: 7a           ld   a,d
6bec: 7a           ld   a,d
6bed: 7a           ld   a,d
6bee: 7a           ld   a,d
6bef: 7a           ld   a,d
6bf0: 7a           ld   a,d
6bf1: 79           ld   a,c
6bf2: 64           ld   h,h
6bf3: 6d           ld   l,l
6bf4: 6d           ld   l,l
6bf5: 78           ld   a,b
6bf6: 7a           ld   a,d
6bf7: 65           ld   h,l
6bf8: 6e           ld   l,(hl)
6bf9: 71           ld   (hl),c
6bfa: 7a           ld   a,d
6bfb: 73           ld   (hl),e
6bfc: 67           ld   h,a
6bfd: 60           ld   h,b
6bfe: 73           ld   (hl),e
6bff: 7a           ld   a,d
6c00: 68           ld   l,b
6c01: 73           ld   (hl),e
6c02: 64           ld   h,h
6c03: 6c           ld   l,h
6c04: 5a           ld   e,d
6c05: 40           ld   b,b
6c06: ff           rst  $38
6c07: 22 d2 93     ld   ($93D2),hl
6c0a: 7a           ld   a,d
6c0b: 7a           ld   a,d
6c0c: 7a           ld   a,d
6c0d: 7a           ld   a,d
6c0e: 7a           ld   a,d
6c0f: 7a           ld   a,d
6c10: 7a           ld   a,d
6c11: 7a           ld   a,d
6c12: 7a           ld   a,d
6c13: 7a           ld   a,d
6c14: 7a           ld   a,d
6c15: 7a           ld   a,d
6c16: 7a           ld   a,d
6c17: 7a           ld   a,d
6c18: 7a           ld   a,d
6c19: 7a           ld   a,d
6c1a: 7a           ld   a,d
6c1b: 7a           ld   a,d
6c1c: 7a           ld   a,d
6c1d: 7a           ld   a,d
6c1e: 7a           ld   a,d
6c1f: 7a           ld   a,d
6c20: 7a           ld   a,d
6c21: 7a           ld   a,d
6c22: 7a           ld   a,d
6c23: 7a           ld   a,d
6c24: 7a           ld   a,d
6c25: 7a           ld   a,d
6c26: 40           ld   b,b
6c27: 58           ld   e,b
6c28: 6e           ld   l,(hl)
6c29: 74           ld   (hl),h
6c2a: 7a           ld   a,d
6c2b: 62           ld   h,d
6c2c: 60           ld   h,b
6c2d: 6d           ld   l,l
6c2e: 7c           ld   a,h
6c2f: 73           ld   (hl),e
6c30: 7a           ld   a,d
6c31: 62           ld   h,d
6c32: 60           ld   h,b
6c33: 71           ld   (hl),c
6c34: 71           ld   (hl),c
6c35: 78           ld   a,b
6c36: 7a           ld   a,d
6c37: 68           ld   l,b
6c38: 73           ld   (hl),e
6c39: 7a           ld   a,d
6c3a: 60           ld   h,b
6c3b: 6d           ld   l,l
6c3c: 78           ld   a,b
6c3d: 7a           ld   a,d
6c3e: 6c           ld   l,h
6c3f: 6e           ld   l,(hl)
6c40: 71           ld   (hl),c
6c41: 64           ld   h,h
6c42: 5a           ld   e,d
6c43: 40           ld   b,b
6c44: ff           rst  $38
6c45: 22 d2 93     ld   ($93D2),hl
6c48: 7a           ld   a,d
6c49: 7a           ld   a,d
6c4a: 7a           ld   a,d
6c4b: 7a           ld   a,d
6c4c: 7a           ld   a,d
6c4d: 7a           ld   a,d
6c4e: 7a           ld   a,d
6c4f: 7a           ld   a,d
6c50: 7a           ld   a,d
6c51: 7a           ld   a,d
6c52: 7a           ld   a,d
6c53: 7a           ld   a,d
6c54: 7a           ld   a,d
6c55: 7a           ld   a,d
6c56: 7a           ld   a,d
6c57: 7a           ld   a,d
6c58: 7a           ld   a,d
6c59: 7a           ld   a,d
6c5a: 7a           ld   a,d
6c5b: 7a           ld   a,d
6c5c: 7a           ld   a,d
6c5d: 7a           ld   a,d
6c5e: 7a           ld   a,d
6c5f: 7a           ld   a,d
6c60: 7a           ld   a,d
6c61: 7a           ld   a,d
6c62: 7a           ld   a,d
6c63: 7a           ld   a,d
6c64: 40           ld   b,b
6c65: 7a           ld   a,d
6c66: 7a           ld   a,d
6c67: 7a           ld   a,d
6c68: 7a           ld   a,d
6c69: 7a           ld   a,d
6c6a: 7a           ld   a,d
6c6b: 7a           ld   a,d
6c6c: 46           ld   b,(hl)
6c6d: 4e           ld   c,(hl)
6c6e: 4e           ld   c,(hl)
6c6f: 43           ld   b,e
6c70: 7a           ld   a,d
6c71: 4b           ld   c,e
6c72: 54           ld   d,h
6c73: 42           ld   b,d
6c74: 4a           ld   c,d
6c75: 5c           ld   e,h
6c76: 7a           ld   a,d
6c77: 7a           ld   a,d
6c78: 7a           ld   a,d
6c79: 7a           ld   a,d
6c7a: 7a           ld   a,d
6c7b: 7a           ld   a,d
6c7c: 7a           ld   a,d
6c7d: 7a           ld   a,d
6c7e: 7a           ld   a,d
6c7f: 7a           ld   a,d
6c80: 7a           ld   a,d
6c81: 40           ld   b,b
6c82: ff           rst  $38
6c83: 1c           inc  e
6c84: 26 a0        ld   h,$A0
6c86: 18 1d        jr   $6CA5
6c88: 26 a0        ld   h,$A0
6c8a: 38 1e        jr   c,$6CAA
6c8c: 26 a0        ld   h,$A0
6c8e: 60           ld   h,b
6c8f: 1f           rra
6c90: 26 a0        ld   h,$A0
6c92: 88           adc  a,b
6c93: 18 26        jr   $6CBB
6c95: b8           cp   b
6c96: 18 19        jr   $6CB1
6c98: 26 b8        ld   h,$B8
6c9a: 38 1a        jr   c,$6CB6
6c9c: 26 b8        ld   h,$B8
6c9e: 60           ld   h,b
6c9f: 1b           dec  de
6ca0: 26 b8        ld   h,$B8
6ca2: 88           adc  a,b
6ca3: 07           rlca
6ca4: 26 a0        ld   h,$A0
6ca6: b8           cp   b
6ca7: 09           add  hl,bc
6ca8: 26 b8        ld   h,$B8
6caa: b8           cp   b
6cab: 87           add  a,a
6cac: 88           adc  a,b
6cad: 97           sub  a
6cae: 98           sbc  a,b
6caf: 83           add  a,e
6cb0: d2 87 d2     jp   nc,$D287
6cb3: 8c           adc  a,h
6cb4: d2 91 d2     jp   nc,$D291
6cb7: e3           ex   (sp),hl
6cb8: d2 e7 d2     jp   nc,$D2E7
6cbb: ec d2 f1     call pe,$F1D2
6cbe: d2 c3 d2     jp   nc,$D2C3
6cc1: 00           nop
6cc2: 31 30 30     ld   sp,$3030
6cc5: 20 31        jr   nz,$6CF8
6cc7: 30 30        jr   nc,$6CF9
6cc9: 30 20        jr   nc,$6CEB
6ccb: 32 34 30     ld   ($3034),a
6cce: 30 20        jr   nc,$6CF0
6cd0: 20 39        jr   nz,$6D0B
6cd2: 36 30        ld   (hl),$30
6cd4: 30 20        jr   nc,$6CF6
6cd6: 20 33        jr   nz,$6D0B
6cd8: 30 20        jr   nc,$6CFA
6cda: 31 30 30     ld   sp,$3030
6cdd: 20 31        jr   nz,$6D10
6cdf: 32 30 30     ld   ($3030),a
6ce2: 20 32        jr   nz,$6D16
6ce4: 34           inc  (hl)
6ce5: 30 30        jr   nc,$6D17
6ce7: 20 20        jr   nz,$6D09
6ce9: 39           add  hl,sp
6cea: 36 30        ld   (hl),$30
6cec: 30 20        jr   nc,$6D0E
6cee: 20 33        jr   nz,$6D23
6cf0: 30 20        jr   nc,$6D12
6cf2: 31 35 30     ld   sp,$3035
6cf5: 20 31        jr   nz,$6D28
6cf7: 30 30        jr   nc,$6D29
6cf9: 30 20        jr   nc,$6D1B
6cfb: 33           inc  sp
6cfc: 32 30 30     ld   ($3030),a
6cff: 20 20        jr   nz,$6D21
6d01: 39           add  hl,sp
6d02: 36 30        ld   (hl),$30
6d04: 30 20        jr   nc,$6D26
6d06: 20 33        jr   nz,$6D3B
6d08: 30 20        jr   nc,$6D2A
6d0a: 31 35 30     ld   sp,$3035
6d0d: 20 31        jr   nz,$6D40
6d0f: 36 30        ld   (hl),$30
6d11: 30 20        jr   nc,$6D33
6d13: 33           inc  sp
6d14: 32 30 30     ld   ($3030),a
6d17: 20 20        jr   nz,$6D39
6d19: 39           add  hl,sp
6d1a: 36 30        ld   (hl),$30
6d1c: 30 20        jr   nc,$6D3E
6d1e: 20 33        jr   nz,$6D53
6d20: 30 20        jr   nc,$6D42
6d22: 32 30 30     ld   ($3030),a
6d25: 20 31        jr   nz,$6D58
6d27: 32 30 30     ld   ($3030),a
6d2a: 20 34        jr   nz,$6D60
6d2c: 38 30        jr   c,$6D5E
6d2e: 30 20        jr   nc,$6D50
6d30: 31 32 38     ld   sp,$3832
6d33: 30 30        jr   nc,$6D65
6d35: 20 20        jr   nz,$6D57
6d37: 33           inc  sp
6d38: 30 20        jr   nc,$6D5A
6d3a: 32 30 30     ld   ($3030),a
6d3d: 20 31        jr   nz,$6D70
6d3f: 36 30        ld   (hl),$30
6d41: 30 20        jr   nc,$6D63
6d43: 34           inc  (hl)
6d44: 38 30        jr   c,$6D76
6d46: 30 20        jr   nc,$6D68
6d48: 31 32 38     ld   sp,$3832
6d4b: 30 30        jr   nc,$6D7D
6d4d: 20 20        jr   nz,$6D6F
6d4f: 33           inc  sp
6d50: 30 20        jr   nc,$6D72
6d52: 33           inc  sp
6d53: 30 30        jr   nc,$6D85
6d55: 20 31        jr   nz,$6D88
6d57: 36 30        ld   (hl),$30
6d59: 30 20        jr   nc,$6D7B
6d5b: 36 34        ld   (hl),$34
6d5d: 30 30        jr   nc,$6D8F
6d5f: 20 31        jr   nz,$6D92
6d61: 32 38 30     ld   ($3038),a
6d64: 30 20        jr   nc,$6D86
6d66: 20 33        jr   nz,$6D9B
6d68: 30 20        jr   nc,$6D8A
6d6a: 34           inc  (hl)
6d6b: 30 30        jr   nc,$6D9D
6d6d: 20 32        jr   nz,$6DA1
6d6f: 34           inc  (hl)
6d70: 30 30        jr   nc,$6DA2
6d72: 20 36        jr   nz,$6DAA
6d74: 34           inc  (hl)
6d75: 30 30        jr   nc,$6DA7
6d77: 20 31        jr   nz,$6DAA
6d79: 32 38 30     ld   ($3038),a
6d7c: 30 20        jr   nc,$6D9E
6d7e: 20 33        jr   nz,$6DB3
6d80: 30 20        jr   nc,$6DA2
6d82: 23           inc  hl
6d83: d3 00        out  ($00),a
6d85: 20 38        jr   nz,$6DBF
6d87: 30 20        jr   nc,$6DA9
6d89: 20 33        jr   nz,$6DBE
6d8b: 30 30        jr   nc,$6DBD
6d8d: 20 20        jr   nz,$6DAF
6d8f: 38 30        jr   c,$6DC1
6d91: 30 20        jr   nc,$6DB3
6d93: 20 31        jr   nz,$6DC6
6d95: 36 30        ld   (hl),$30
6d97: 30 20        jr   nc,$6DB9
6d99: 31 35 30     ld   sp,$3035
6d9c: 20 20        jr   nz,$6DBE
6d9e: 38 30        jr   c,$6DD0
6da0: 20 20        jr   nz,$6DC2
6da2: 33           inc  sp
6da3: 30 30        jr   nc,$6DD5
6da5: 20 20        jr   nz,$6DC7
6da7: 38 30        jr   c,$6DD9
6da9: 30 20        jr   nc,$6DCB
6dab: 20 32        jr   nz,$6DDF
6dad: 34           inc  (hl)
6dae: 30 30        jr   nc,$6DE0
6db0: 20 31        jr   nz,$6DE3
6db2: 35           dec  (hl)
6db3: 30 20        jr   nc,$6DD5
6db5: 31 30 30     ld   sp,$3030
6db8: 20 20        jr   nz,$6DDA
6dba: 34           inc  (hl)
6dbb: 30 30        jr   nc,$6DED
6dbd: 20 20        jr   nz,$6DDF
6dbf: 38 30        jr   c,$6DF1
6dc1: 30 20        jr   nc,$6DE3
6dc3: 20 32        jr   nz,$6DF7
6dc5: 34           inc  (hl)
6dc6: 30 30        jr   nc,$6DF8
6dc8: 20 31        jr   nz,$6DFB
6dca: 35           dec  (hl)
6dcb: 30 20        jr   nc,$6DED
6dcd: 31 30 30     ld   sp,$3030
6dd0: 20 20        jr   nz,$6DF2
6dd2: 34           inc  (hl)
6dd3: 30 30        jr   nc,$6E05
6dd5: 20 31        jr   nz,$6E08
6dd7: 30 30        jr   nc,$6E09
6dd9: 30 20        jr   nc,$6DFB
6ddb: 20 32        jr   nz,$6E0F
6ddd: 34           inc  (hl)
6dde: 30 30        jr   nc,$6E10
6de0: 20 31        jr   nz,$6E13
6de2: 35           dec  (hl)
6de3: 30 20        jr   nc,$6E05
6de5: 31 35 30     ld   sp,$3035
6de8: 20 20        jr   nz,$6E0A
6dea: 35           dec  (hl)
6deb: 30 30        jr   nc,$6E1D
6ded: 20 31        jr   nz,$6E20
6def: 32 30 30     ld   ($3030),a
6df2: 20 20        jr   nz,$6E14
6df4: 32 34 30     ld   ($3034),a
6df7: 30 20        jr   nc,$6E19
6df9: 31 35 30     ld   sp,$3035
6dfc: 20 31        jr   nz,$6E2F
6dfe: 35           dec  (hl)
6dff: 30 20        jr   nc,$6E21
6e01: 20 35        jr   nz,$6E38
6e03: 30 30        jr   nc,$6E35
6e05: 20 31        jr   nz,$6E38
6e07: 32 30 30     ld   ($3030),a
6e0a: 20 20        jr   nz,$6E2C
6e0c: 33           inc  sp
6e0d: 32 30 30     ld   ($3030),a
6e10: 20 31        jr   nz,$6E43
6e12: 35           dec  (hl)
6e13: 30 20        jr   nc,$6E35
6e15: 32 30 30     ld   ($3030),a
6e18: 20 20        jr   nz,$6E3A
6e1a: 36 30        ld   (hl),$30
6e1c: 30 20        jr   nc,$6E3E
6e1e: 31 36 30     ld   sp,$3036
6e21: 30 20        jr   nc,$6E43
6e23: 20 33        jr   nz,$6E58
6e25: 32 30 30     ld   ($3030),a
6e28: 20 31        jr   nz,$6E5B
6e2a: 35           dec  (hl)
6e2b: 30 20        jr   nc,$6E4D
6e2d: 32 30 30     ld   ($3030),a
6e30: 20 20        jr   nz,$6E52
6e32: 36 30        ld   (hl),$30
6e34: 30 20        jr   nc,$6E56
6e36: 31 36 30     ld   sp,$3036
6e39: 30 20        jr   nc,$6E5B
6e3b: 20 34        jr   nz,$6E71
6e3d: 38 30        jr   c,$6E6F
6e3f: 30 20        jr   nc,$6E61
6e41: 31 35 30     ld   sp,$3035
6e44: 20 17        jr   nz,$6E5D
6e46: 0b           dec  bc
6e47: 9f           sbc  a,a
6e48: 10 37        djnz $6E81
6e4a: 0e 9f        ld   c,$9F
6e4c: 10 5f        djnz $6EAD
6e4e: 0e 9f        ld   c,$9F
6e50: 10 87        djnz $6DD9
6e52: 10 9f        djnz $6DF3
6e54: 10 b7        djnz $6E0D
6e56: 0b           dec  bc
6e57: 9f           sbc  a,a
6e58: 10 ff        djnz $6E59
6e5a: ff           rst  $38
6e5b: ff           rst  $38
6e5c: ff           rst  $38
6e5d: 17           rla
6e5e: 0b           dec  bc
6e5f: b7           or   a
6e60: 10 37        djnz $6E99
6e62: 0e b7        ld   c,$B7
6e64: 10 5f        djnz $6EC5
6e66: 0e b7        ld   c,$B7
6e68: 10 87        djnz $6DF1
6e6a: 10 b7        djnz $6E23
6e6c: 10 b7        djnz $6E25
6e6e: 0b           dec  bc
6e6f: b7           or   a
6e70: 10 d4        djnz $6E46
6e72: 0a           ld   a,(bc)
6e73: bc           cp   h
6e74: 0c           inc  c
6e75: 01 02 03     ld   bc,$0302
6e78: 04           inc  b
6e79: 09           add  hl,bc
6e7a: 00           nop
6e7b: 05           dec  b
6e7c: 06 07        ld   b,$07
6e7e: 08           ex   af,af'
6e7f: 0a           ld   a,(bc)
6e80: 0b           dec  bc
6e81: 32 00 64     ld   ($6400),a
6e84: 00           nop
6e85: e8           ret  pe
6e86: 03           inc  bc
6e87: 60           ld   h,b
6e88: 09           add  hl,bc
6e89: 80           add  a,b
6e8a: 25           dec  h
6e8b: 32 00 64     ld   ($6400),a
6e8e: 00           nop
6e8f: b0           or   b
6e90: 04           inc  b
6e91: 60           ld   h,b
6e92: 09           add  hl,bc
6e93: 80           add  a,b
6e94: 25           dec  h
6e95: 32 00 96     ld   ($9600),a
6e98: 00           nop
6e99: e8           ret  pe
6e9a: 03           inc  bc
6e9b: 80           add  a,b
6e9c: 0c           inc  c
6e9d: 80           add  a,b
6e9e: 25           dec  h
6e9f: 32 00 96     ld   ($9600),a
6ea2: 00           nop
6ea3: 40           ld   b,b
6ea4: 06 80        ld   b,$80
6ea6: 0c           inc  c
6ea7: 80           add  a,b
6ea8: 25           dec  h
6ea9: 32 00 c8     ld   ($C800),a
6eac: 00           nop
6ead: b0           or   b
6eae: 04           inc  b
6eaf: c0           ret  nz
6eb0: 12           ld   (de),a
6eb1: 00           nop
6eb2: 32 32 00     ld   ($0032),a
6eb5: c8           ret  z
6eb6: 00           nop
6eb7: 40           ld   b,b
6eb8: 06 c0        ld   b,$C0
6eba: 12           ld   (de),a
6ebb: 00           nop
6ebc: 32 32 00     ld   ($0032),a
6ebf: 2c           inc  l
6ec0: 01 40 06     ld   bc,$0640
6ec3: 00           nop
6ec4: 19           add  hl,de
6ec5: 00           nop
6ec6: 32 32 00     ld   ($0032),a
6ec9: 90           sub  b
6eca: 01 60 09     ld   bc,$0960
6ecd: 00           nop
6ece: 19           add  hl,de
6ecf: 00           nop
6ed0: 32 32 00     ld   ($0032),a
6ed3: 50           ld   d,b
6ed4: 00           nop
6ed5: 2c           inc  l
6ed6: 01 20 03     ld   bc,$0320
6ed9: 40           ld   b,b
6eda: 06 32        ld   b,$32
6edc: 00           nop
6edd: 50           ld   d,b
6ede: 00           nop
6edf: 2c           inc  l
6ee0: 01 20 03     ld   bc,$0320
6ee3: 60           ld   h,b
6ee4: 09           add  hl,bc
6ee5: 32 00 64     ld   ($6400),a
6ee8: 00           nop
6ee9: 90           sub  b
6eea: 01 20 03     ld   bc,$0320
6eed: 60           ld   h,b
6eee: 09           add  hl,bc
6eef: 32 00 64     ld   ($6400),a
6ef2: 00           nop
6ef3: 90           sub  b
6ef4: 01 e8 03     ld   bc,$03E8
6ef7: 60           ld   h,b
6ef8: 09           add  hl,bc
6ef9: 32 00 96     ld   ($9600),a
6efc: 00           nop
6efd: f4 01 b0     call p,$B001
6f00: 04           inc  b
6f01: 60           ld   h,b
6f02: 09           add  hl,bc
6f03: 32 00 96     ld   ($9600),a
6f06: 00           nop
6f07: f4 01 b0     call p,$B001
6f0a: 04           inc  b
6f0b: 80           add  a,b
6f0c: 0c           inc  c
6f0d: 32 00 c8     ld   ($C800),a
6f10: 00           nop
6f11: 58           ld   e,b
6f12: 02           ld   (bc),a
6f13: 40           ld   b,b
6f14: 06 80        ld   b,$80
6f16: 0c           inc  c
6f17: 32 00 c8     ld   ($C800),a
6f1a: 00           nop
6f1b: 58           ld   e,b
6f1c: 02           ld   (bc),a
6f1d: 40           ld   b,b
6f1e: 06 c0        ld   b,$C0
6f20: 12           ld   (de),a
6f21: 14           inc  d
6f22: 1e 46        ld   e,$46
6f24: 55           ld   d,l
6f25: 69           ld   l,c
6f26: 14           inc  d
6f27: 1e 4b        ld   e,$4B
6f29: 55           ld   d,l
6f2a: 69           ld   l,c
6f2b: 14           inc  d
6f2c: 23           inc  hl
6f2d: 46           ld   b,(hl)
6f2e: 5a           ld   e,d
6f2f: 69           ld   l,c
6f30: 14           inc  d
6f31: 23           inc  hl
6f32: 50           ld   d,b
6f33: 5a           ld   e,d
6f34: 69           ld   l,c
6f35: 14           inc  d
6f36: 28 4b        jr   z,$6F83
6f38: 5f           ld   e,a
6f39: 73           ld   (hl),e
6f3a: 14           inc  d
6f3b: 28 50        jr   z,$6F8D
6f3d: 5f           ld   e,a
6f3e: 73           ld   (hl),e
6f3f: 14           inc  d
6f40: 2d           dec  l
6f41: 50           ld   d,b
6f42: 64           ld   h,h
6f43: 73           ld   (hl),e
6f44: 14           inc  d
6f45: 32 55 64     ld   ($6455),a
6f48: 73           ld   (hl),e
6f49: 14           inc  d
6f4a: 19           add  hl,de
6f4b: 2d           dec  l
6f4c: 41           ld   b,c
6f4d: 50           ld   d,b
6f4e: 14           inc  d
6f4f: 19           add  hl,de
6f50: 2d           dec  l
6f51: 41           ld   b,c
6f52: 55           ld   d,l
6f53: 14           inc  d
6f54: 1e 32        ld   e,$32
6f56: 41           ld   b,c
6f57: 55           ld   d,l
6f58: 14           inc  d
6f59: 1e 32        ld   e,$32
6f5b: 46           ld   b,(hl)
6f5c: 55           ld   d,l
6f5d: 14           inc  d
6f5e: 23           inc  hl
6f5f: 37           scf
6f60: 4b           ld   c,e
6f61: 55           ld   d,l
6f62: 14           inc  d
6f63: 23           inc  hl
6f64: 37           scf
6f65: 4b           ld   c,e
6f66: 5a           ld   e,d
6f67: 14           inc  d
6f68: 28 3c        jr   z,$6FA6
6f6a: 50           ld   d,b
6f6b: 5a           ld   e,d
6f6c: 14           inc  d
6f6d: 28 3c        jr   z,$6FAB
6f6f: 50           ld   d,b
6f70: 5f           ld   e,a
6f71: 2a 27 e9     ld   hl,($E927)
6f74: 7e           ld   a,(hl)
6f75: a7           and  a
6f76: c0           ret  nz
6f77: cd 12 04     call $0412
6f7a: c9           ret
6f7b: 00           nop
6f7c: 00           nop
6f7d: 21 ae 6f     ld   hl,$6FAE
6f80: 01 20 00     ld   bc,$0020
6f83: ed b0        ldir
6f85: fd e5        push iy
6f87: e1           pop  hl
6f88: dd 74 1a     ld   (ix+$1a),h
6f8b: dd 75 1b     ld   (ix+$1b),l
6f8e: 2a 27 e9     ld   hl,($E927)
6f91: 3e 01        ld   a,$01
6f93: b6           or   (hl)
6f94: 77           ld   (hl),a
6f95: dd 75 18     ld   (ix+$18),l
6f98: dd 74 19     ld   (ix+$19),h
6f9b: 2a 23 e9     ld   hl,($E923)
6f9e: dd 74 01     ld   (ix+$01),h
6fa1: dd 75 02     ld   (ix+$02),l
6fa4: 2a 25 e9     ld   hl,($E925)
6fa7: dd 74 03     ld   (ix+$03),h
6faa: dd 75 04     ld   (ix+$04),l
6fad: c9           ret
6fae: 80           add  a,b
6faf: 00           nop
6fb0: 00           nop
6fb1: 00           nop
6fb2: 00           nop
6fb3: 00           nop
6fb4: 00           nop
6fb5: 00           nop
6fb6: 00           nop
6fb7: 00           nop
6fb8: 01 00 09     ld   bc,$0900
6fbb: 22 00 00     ld   ($0000),hl
6fbe: 06 06        ld   b,$06
6fc0: 00           nop
6fc1: 00           nop
6fc2: 00           nop
6fc3: 00           nop
6fc4: 00           nop
6fc5: 00           nop
6fc6: 00           nop
6fc7: 00           nop
6fc8: 00           nop
6fc9: 00           nop
6fca: d1           pop  de
6fcb: 6f           ld   l,a
6fcc: c9           ret
6fcd: 6f           ld   l,a
6fce: c8           ret  z
6fcf: ed           db   $ed
6fd0: 00           nop
6fd1: 00           nop
6fd2: 00           nop
6fd3: ff           rst  $38
6fd4: ce 6f        adc  a,$6F
6fd6: fe 3e        cp   $3E
6fd8: 01 cd 09     ld   bc,$09CD
6fdb: 01 cd 20     ld   bc,$20CD
6fde: 03           inc  bc
6fdf: 3e 80        ld   a,$80
6fe1: cd 5b 03     call $035B
6fe4: 3e 06        ld   a,$06
6fe6: cd 65 03     call $0365
6fe9: 16 03        ld   d,$03
6feb: cd d0 03     call $03D0
6fee: cd 04 03     call $0304
6ff1: 21 80 e1     ld   hl,$E180
6ff4: 11 81 e1     ld   de,$E181
6ff7: 01 1f 00     ld   bc,$001F
6ffa: 36 00        ld   (hl),$00
6ffc: ed b0        ldir
6ffe: 21 40 f4     ld   hl,$F440
7001: 11 41 f4     ld   de,$F441
7004: 01 bf 09     ld   bc,$09BF
7007: 36 00        ld   (hl),$00
7009: ed b0        ldir
700b: af           xor  a
700c: 32 05 e9     ld   ($E905),a
700f: 32 24 f4     ld   ($F424),a
7012: 32 25 f4     ld   ($F425),a
7015: 21 a0 ea     ld   hl,$EAA0
7018: 06 c0        ld   b,$C0
701a: 7e           ld   a,(hl)
701b: f6 01        or   $01
701d: ee 01        xor  $01
701f: 77           ld   (hl),a
7020: 23           inc  hl
7021: 23           inc  hl
7022: 23           inc  hl
7023: 23           inc  hl
7024: 10 f4        djnz $701A
7026: 3e 02        ld   a,$02
7028: cd 09 01     call $0109
702b: 3e 04        ld   a,$04
702d: cd 09 01     call $0109
7030: 3a b7 f3     ld   a,($F3B7)
7033: a7           and  a
7034: 20 4a        jr   nz,$7080
7036: 21 30 71     ld   hl,$7130
7039: 3a a1 f3     ld   a,($F3A1)
703c: 5f           ld   e,a
703d: 16 00        ld   d,$00
703f: 19           add  hl,de
7040: 7e           ld   a,(hl)
7041: 2a 30 e0     ld   hl,($E030)
7044: 84           add  a,h
7045: 67           ld   h,a
7046: 22 38 e0     ld   ($E038),hl
7049: 2a 32 e0     ld   hl,($E032)
704c: 22 3a e0     ld   ($E03A),hl
704f: 3a a1 f3     ld   a,($F3A1)
7052: 87           add  a,a
7053: 87           add  a,a
7054: 5f           ld   e,a
7055: 16 00        ld   d,$00
7057: 21 10 71     ld   hl,$7110
705a: 19           add  hl,de
705b: 56           ld   d,(hl)
705c: 23           inc  hl
705d: 5e           ld   e,(hl)
705e: ed 53 30 e0  ld   ($E030),de
7062: 23           inc  hl
7063: 56           ld   d,(hl)
7064: 23           inc  hl
7065: 5e           ld   e,(hl)
7066: ed 53 32 e0  ld   ($E032),de
706a: 3e 01        ld   a,$01
706c: 32 b7 f3     ld   ($F3B7),a
706f: 16 00        ld   d,$00
7071: 1e 1c        ld   e,$1C
7073: cd d0 03     call $03D0
7076: cd fd 03     call $03FD
7079: 3e 2d        ld   a,$2D
707b: cd e2 03     call $03E2
707e: 18 17        jr   $7097
7080: 2a 38 e0     ld   hl,($E038)
7083: 22 30 e0     ld   ($E030),hl
7086: 2a 3a e0     ld   hl,($E03A)
7089: 22 32 e0     ld   ($E032),hl
708c: cd fd 03     call $03FD
708f: 3a a1 f3     ld   a,($F3A1)
7092: c6 21        add  a,$21
7094: cd e2 03     call $03E2
7097: 3e 80        ld   a,$80
7099: cd 86 03     call $0386
709c: cd 20 03     call $0320
709f: 3e 80        ld   a,$80
70a1: cd 5b 03     call $035B
70a4: 21 e0 d0     ld   hl,$D0E0
70a7: 11 e1 d0     ld   de,$D0E1
70aa: 01 7f 02     ld   bc,$027F
70ad: 36 20        ld   (hl),$20
70af: ed b0        ldir
70b1: 21 e0 d4     ld   hl,$D4E0
70b4: 11 e1 d4     ld   de,$D4E1
70b7: 01 7f 02     ld   bc,$027F
70ba: 36 00        ld   (hl),$00
70bc: ed b0        ldir
70be: cd 60 26     call $2660
70c1: 3e 06        ld   a,$06
70c3: cd 91 03     call $0391
70c6: 3e 80        ld   a,$80
70c8: cd 86 03     call $0386
70cb: 3a a1 f3     ld   a,($F3A1)
70ce: 21 d4 70     ld   hl,$70D4
70d1: c3 08 04     jp   $0408
70d4: ec 70 ec     call pe,$EC70
70d7: 70           ld   (hl),b
70d8: ec 70 e4     call pe,$E470
70db: 70           ld   (hl),b
70dc: ec 70 ec     call pe,$EC70
70df: 70           ld   (hl),b
70e0: ec 70 e4     call pe,$E470
70e3: 70           ld   (hl),b
70e4: 3e 02        ld   a,$02
70e6: 01 93 27     ld   bc,$2793
70e9: cd f6 00     call $00F6
70ec: 3e 04        ld   a,$04
70ee: 01 12 2a     ld   bc,$2A12
70f1: cd f6 00     call $00F6
70f4: 16 00        ld   d,$00
70f6: 1e 10        ld   e,$10
70f8: cd d0 03     call $03D0
70fb: cd 20 03     call $0320
70fe: 16 01        ld   d,$01
7100: 1e 10        ld   e,$10
7102: cd d0 03     call $03D0
7105: 3e 01        ld   a,$01
7107: 01 20 2b     ld   bc,$2B20
710a: cd f6 00     call $00F6
710d: c3 2b 19     jp   $192B
7110: 10 00        djnz $7112
7112: 50           ld   d,b
7113: 00           nop
7114: 80           add  a,b
7115: 05           dec  b
7116: f0           ret  p
7117: 00           nop
7118: 00           nop
7119: 00           nop
711a: 10 02        djnz $711E
711c: 30 06        jr   nc,$7124
711e: d0           ret  nc
711f: 01 30 06     ld   bc,$0630
7122: 50           ld   d,b
7123: 00           nop
7124: 30 00        jr   nc,$7126
7126: d0           ret  nc
7127: 01 80 06     ld   bc,$0680
712a: 00           nop
712b: 03           inc  bc
712c: 00           nop
712d: 00           nop
712e: 00           nop
712f: 00           nop
7130: e0           ret  po
7131: 20 00        jr   nz,$7133
7133: 00           nop
7134: e0           ret  po
7135: e0           ret  po
7136: 00           nop
7137: 00           nop
7138: 2a 27 e9     ld   hl,($E927)
713b: 7e           ld   a,(hl)
713c: a7           and  a
713d: c0           ret  nz
713e: 23           inc  hl
713f: 7e           ld   a,(hl)
7140: a7           and  a
7141: c2 94 71     jp   nz,$7194
7144: cd 12 04     call $0412
7147: c9           ret
7148: 00           nop
7149: 00           nop
714a: d5           push de
714b: 3a 30 e9     ld   a,($E930)
714e: 3d           dec  a
714f: 5f           ld   e,a
7150: 16 00        ld   d,$00
7152: 21 10 ea     ld   hl,$EA10
7155: 19           add  hl,de
7156: 7e           ld   a,(hl)
7157: d6 02        sub  $02
7159: 87           add  a,a
715a: 5f           ld   e,a
715b: 16 00        ld   d,$00
715d: 21 0b 73     ld   hl,$730B
7160: 19           add  hl,de
7161: 5e           ld   e,(hl)
7162: 23           inc  hl
7163: 56           ld   d,(hl)
7164: eb           ex   de,hl
7165: d1           pop  de
7166: 01 20 00     ld   bc,$0020
7169: ed b0        ldir
716b: fd e5        push iy
716d: e1           pop  hl
716e: dd 74 1a     ld   (ix+$1a),h
7171: dd 75 1b     ld   (ix+$1b),l
7174: 2a 27 e9     ld   hl,($E927)
7177: 3e 01        ld   a,$01
7179: b6           or   (hl)
717a: 77           ld   (hl),a
717b: dd 75 18     ld   (ix+$18),l
717e: dd 74 19     ld   (ix+$19),h
7181: 2a 23 e9     ld   hl,($E923)
7184: dd 74 01     ld   (ix+$01),h
7187: dd 75 02     ld   (ix+$02),l
718a: 2a 25 e9     ld   hl,($E925)
718d: dd 74 03     ld   (ix+$03),h
7190: dd 75 04     ld   (ix+$04),l
7193: c9           ret
7194: cd 12 04     call $0412
7197: c9           ret
7198: 00           nop
7199: 00           nop
719a: d5           push de
719b: 3a 30 e9     ld   a,($E930)
719e: 3d           dec  a
719f: 5f           ld   e,a
71a0: 16 00        ld   d,$00
71a2: 21 10 ea     ld   hl,$EA10
71a5: 19           add  hl,de
71a6: 7e           ld   a,(hl)
71a7: d6 02        sub  $02
71a9: 87           add  a,a
71aa: 5f           ld   e,a
71ab: 16 00        ld   d,$00
71ad: 21 c7 74     ld   hl,$74C7
71b0: 19           add  hl,de
71b1: 5e           ld   e,(hl)
71b2: 23           inc  hl
71b3: 56           ld   d,(hl)
71b4: eb           ex   de,hl
71b5: d1           pop  de
71b6: 01 20 00     ld   bc,$0020
71b9: ed b0        ldir
71bb: fd e5        push iy
71bd: e1           pop  hl
71be: dd 74 1a     ld   (ix+$1a),h
71c1: dd 75 1b     ld   (ix+$1b),l
71c4: 2a 27 e9     ld   hl,($E927)
71c7: 3e 01        ld   a,$01
71c9: b6           or   (hl)
71ca: 77           ld   (hl),a
71cb: dd 75 18     ld   (ix+$18),l
71ce: dd 74 19     ld   (ix+$19),h
71d1: 2a 23 e9     ld   hl,($E923)
71d4: dd 74 01     ld   (ix+$01),h
71d7: dd 75 02     ld   (ix+$02),l
71da: 2a 25 e9     ld   hl,($E925)
71dd: dd 74 03     ld   (ix+$03),h
71e0: dd 75 04     ld   (ix+$04),l
71e3: c9           ret
71e4: dd 35 15     dec  (ix+$15)
71e7: 28 14        jr   z,$71FD
71e9: dd 36 0e 01  ld   (ix+$0e),$01
71ed: 3e 0a        ld   a,$0A
71ef: dd 77 0c     ld   (ix+$0c),a
71f2: 3e 0e        ld   a,$0E
71f4: cd e2 03     call $03E2
71f7: 21 bb 76     ld   hl,$76BB
71fa: c3 06 30     jp   $3006
71fd: 3e 0b        ld   a,$0B
71ff: dd 77 0c     ld   (ix+$0c),a
7202: 16 05        ld   d,$05
7204: 1e 08        ld   e,$08
7206: cd d0 03     call $03D0
7209: 3e 08        ld   a,$08
720b: cd e2 03     call $03E2
720e: dd 7e 0d     ld   a,(ix+$0d)
7211: d6 02        sub  $02
7213: 87           add  a,a
7214: 5f           ld   e,a
7215: 16 00        ld   d,$00
7217: 21 2f 77     ld   hl,$772F
721a: 19           add  hl,de
721b: 5e           ld   e,(hl)
721c: 23           inc  hl
721d: 56           ld   d,(hl)
721e: eb           ex   de,hl
721f: c3 06 30     jp   $3006
7222: dd 6e 18     ld   l,(ix+$18)
7225: dd 66 19     ld   h,(ix+$19)
7228: 23           inc  hl
7229: 36 01        ld   (hl),$01
722b: 3e 09        ld   a,$09
722d: dd 77 0c     ld   (ix+$0c),a
7230: dd 36 17 08  ld   (ix+$17),$08
7234: 21 cb 76     ld   hl,$76CB
7237: dd 75 1c     ld   (ix+$1c),l
723a: dd 74 1d     ld   (ix+$1d),h
723d: dd 7e 0d     ld   a,(ix+$0d)
7240: d6 02        sub  $02
7242: 87           add  a,a
7243: 5f           ld   e,a
7244: 16 00        ld   d,$00
7246: 21 d1 76     ld   hl,$76D1
7249: 19           add  hl,de
724a: 5e           ld   e,(hl)
724b: 23           inc  hl
724c: 56           ld   d,(hl)
724d: eb           ex   de,hl
724e: c3 06 30     jp   $3006
7251: dd 6e 18     ld   l,(ix+$18)
7254: dd 66 19     ld   h,(ix+$19)
7257: 3e 02        ld   a,$02
7259: b6           or   (hl)
725a: 77           ld   (hl),a
725b: 21 d0 76     ld   hl,$76D0
725e: c3 06 30     jp   $3006
7261: fd e5        push iy
7263: dd e5        push ix
7265: cd 3b 04     call $043B
7268: c3 fb 72     jp   $72FB
726b: 21 83 76     ld   hl,$7683
726e: 01 30 00     ld   bc,$0030
7271: ed b0        ldir
7273: fd e5        push iy
7275: e1           pop  hl
7276: dd 74 1a     ld   (ix+$1a),h
7279: dd 75 1b     ld   (ix+$1b),l
727c: dd e5        push ix
727e: fd e1        pop  iy
7280: dd e1        pop  ix
7282: 11 f8 ff     ld   de,$FFF8
7285: dd 66 01     ld   h,(ix+$01)
7288: dd 6e 02     ld   l,(ix+$02)
728b: 19           add  hl,de
728c: fd 74 01     ld   (iy+$01),h
728f: fd 75 02     ld   (iy+$02),l
7292: 11 f0 ff     ld   de,$FFF0
7295: dd 66 03     ld   h,(ix+$03)
7298: dd 6e 04     ld   l,(ix+$04)
729b: 19           add  hl,de
729c: fd 74 03     ld   (iy+$03),h
729f: fd 75 04     ld   (iy+$04),l
72a2: 3e 13        ld   a,$13
72a4: cd e2 03     call $03E2
72a7: c3 fd 72     jp   $72FD
72aa: fd e5        push iy
72ac: dd e5        push ix
72ae: 21 fb 72     ld   hl,$72FB
72b1: e5           push hl
72b2: dd 7e 0d     ld   a,(ix+$0d)
72b5: d6 0c        sub  $0C
72b7: 87           add  a,a
72b8: 87           add  a,a
72b9: 5f           ld   e,a
72ba: 16 00        ld   d,$00
72bc: 21 eb 72     ld   hl,$72EB
72bf: 19           add  hl,de
72c0: 7e           ld   a,(hl)
72c1: cd 4b 03     call $034B
72c4: 23           inc  hl
72c5: 23           inc  hl
72c6: 5e           ld   e,(hl)
72c7: 23           inc  hl
72c8: 56           ld   d,(hl)
72c9: dd 66 01     ld   h,(ix+$01)
72cc: dd 6e 02     ld   l,(ix+$02)
72cf: 01 f8 ff     ld   bc,$FFF8
72d2: 09           add  hl,bc
72d3: 22 23 e9     ld   ($E923),hl
72d6: dd 66 03     ld   h,(ix+$03)
72d9: dd 6e 04     ld   l,(ix+$04)
72dc: 01 f0 ff     ld   bc,$FFF0
72df: 09           add  hl,bc
72e0: 22 25 e9     ld   ($E925),hl
72e3: 21 a0 ea     ld   hl,$EAA0
72e6: 22 27 e9     ld   ($E927),hl
72e9: eb           ex   de,hl
72ea: e9           jp   (hl)
72eb: 03           inc  bc
72ec: 00           nop
72ed: f9           ld   sp,hl
72ee: b7           or   a
72ef: 00           nop
72f0: 00           nop
72f1: 55           ld   d,l
72f2: b8           cp   b
72f3: 04           inc  b
72f4: 00           nop
72f5: 52           ld   d,d
72f6: 9a           sbc  a,d
72f7: 02           ld   (bc),a
72f8: 00           nop
72f9: 37           scf
72fa: 9b           sbc  a,e
72fb: dd e1        pop  ix
72fd: fd e1        pop  iy
72ff: dd 6e 1e     ld   l,(ix+$1e)
7302: dd 66 1f     ld   h,(ix+$1f)
7305: 23           inc  hl
7306: 23           inc  hl
7307: 23           inc  hl
7308: c3 06 30     jp   $3006
730b: 27           daa
730c: 73           ld   (hl),e
730d: 27           daa
730e: 73           ld   (hl),e
730f: 47           ld   b,a
7310: 73           ld   (hl),e
7311: 67           ld   h,a
7312: 73           ld   (hl),e
7313: 87           add  a,a
7314: 73           ld   (hl),e
7315: a7           and  a
7316: 73           ld   (hl),e
7317: c7           rst  $00
7318: 73           ld   (hl),e
7319: e7           rst  $20
731a: 73           ld   (hl),e
731b: 07           rlca
731c: 74           ld   (hl),h
731d: 27           daa
731e: 74           ld   (hl),h
731f: 47           ld   b,a
7320: 74           ld   (hl),h
7321: 67           ld   h,a
7322: 74           ld   (hl),h
7323: 87           add  a,a
7324: 74           ld   (hl),h
7325: a7           and  a
7326: 74           ld   (hl),h
7327: 80           add  a,b
7328: 00           nop
7329: 00           nop
732a: 00           nop
732b: 00           nop
732c: 00           nop
732d: 00           nop
732e: 00           nop
732f: 00           nop
7330: 00           nop
7331: 01 00 0a     ld   bc,$0A00
7334: 02           ld   (bc),a
7335: 01 00 08     ld   bc,$0800
7338: 08           ex   af,af'
7339: 00           nop
733a: 00           nop
733b: 00           nop
733c: 02           ld   (bc),a
733d: 00           nop
733e: 00           nop
733f: 00           nop
7340: 00           nop
7341: 00           nop
7342: 00           nop
7343: be           cp   (hl)
7344: 76           halt
7345: ae           xor  (hl)
7346: 76           halt
7347: 80           add  a,b
7348: 00           nop
7349: 00           nop
734a: 00           nop
734b: 00           nop
734c: 00           nop
734d: 00           nop
734e: 00           nop
734f: 00           nop
7350: 00           nop
7351: 01 00 0a     ld   bc,$0A00
7354: 04           inc  b
7355: 01 00 08     ld   bc,$0800
7358: 08           ex   af,af'
7359: 00           nop
735a: 00           nop
735b: 00           nop
735c: 02           ld   (bc),a
735d: 00           nop
735e: 00           nop
735f: 00           nop
7360: 00           nop
7361: 00           nop
7362: 00           nop
7363: be           cp   (hl)
7364: 76           halt
7365: ae           xor  (hl)
7366: 76           halt
7367: 80           add  a,b
7368: 00           nop
7369: 00           nop
736a: 00           nop
736b: 00           nop
736c: 00           nop
736d: 00           nop
736e: 00           nop
736f: 00           nop
7370: 00           nop
7371: 01 00 0a     ld   bc,$0A00
7374: 05           dec  b
7375: 01 00 08     ld   bc,$0800
7378: 08           ex   af,af'
7379: 00           nop
737a: 00           nop
737b: 00           nop
737c: 02           ld   (bc),a
737d: 00           nop
737e: 00           nop
737f: 00           nop
7380: 00           nop
7381: 00           nop
7382: 00           nop
7383: be           cp   (hl)
7384: 76           halt
7385: ae           xor  (hl)
7386: 76           halt
7387: 80           add  a,b
7388: 00           nop
7389: 00           nop
738a: 00           nop
738b: 00           nop
738c: 00           nop
738d: 00           nop
738e: 00           nop
738f: 00           nop
7390: 00           nop
7391: 01 00 0a     ld   bc,$0A00
7394: 06 01        ld   b,$01
7396: 00           nop
7397: 08           ex   af,af'
7398: 08           ex   af,af'
7399: 00           nop
739a: 00           nop
739b: 00           nop
739c: 02           ld   (bc),a
739d: 00           nop
739e: 00           nop
739f: 00           nop
73a0: 00           nop
73a1: 00           nop
73a2: 00           nop
73a3: be           cp   (hl)
73a4: 76           halt
73a5: ae           xor  (hl)
73a6: 76           halt
73a7: 80           add  a,b
73a8: 00           nop
73a9: 00           nop
73aa: 00           nop
73ab: 00           nop
73ac: 00           nop
73ad: 00           nop
73ae: 00           nop
73af: 00           nop
73b0: 00           nop
73b1: 01 00 0a     ld   bc,$0A00
73b4: 07           rlca
73b5: 01 00 08     ld   bc,$0800
73b8: 08           ex   af,af'
73b9: 00           nop
73ba: 00           nop
73bb: 00           nop
73bc: 02           ld   (bc),a
73bd: 00           nop
73be: 00           nop
73bf: 00           nop
73c0: 00           nop
73c1: 00           nop
73c2: 00           nop
73c3: be           cp   (hl)
73c4: 76           halt
73c5: ae           xor  (hl)
73c6: 76           halt
73c7: 80           add  a,b
73c8: 00           nop
73c9: 00           nop
73ca: 00           nop
73cb: 00           nop
73cc: 00           nop
73cd: 00           nop
73ce: 00           nop
73cf: 00           nop
73d0: 00           nop
73d1: 01 00 0a     ld   bc,$0A00
73d4: 08           ex   af,af'
73d5: 01 00 08     ld   bc,$0800
73d8: 08           ex   af,af'
73d9: 00           nop
73da: 00           nop
73db: 00           nop
73dc: 02           ld   (bc),a
73dd: 00           nop
73de: 00           nop
73df: 00           nop
73e0: 00           nop
73e1: 00           nop
73e2: 00           nop
73e3: be           cp   (hl)
73e4: 76           halt
73e5: ae           xor  (hl)
73e6: 76           halt
73e7: 80           add  a,b
73e8: 00           nop
73e9: 00           nop
73ea: 00           nop
73eb: 00           nop
73ec: 00           nop
73ed: 00           nop
73ee: 00           nop
73ef: 00           nop
73f0: 00           nop
73f1: 01 00 0a     ld   bc,$0A00
73f4: 09           add  hl,bc
73f5: 01 00 08     ld   bc,$0800
73f8: 08           ex   af,af'
73f9: 00           nop
73fa: 00           nop
73fb: 00           nop
73fc: 02           ld   (bc),a
73fd: 00           nop
73fe: 00           nop
73ff: 00           nop
7400: 00           nop
7401: 00           nop
7402: 00           nop
7403: be           cp   (hl)
7404: 76           halt
7405: ae           xor  (hl)
7406: 76           halt
7407: 80           add  a,b
7408: 00           nop
7409: 00           nop
740a: 00           nop
740b: 00           nop
740c: 00           nop
740d: 00           nop
740e: 00           nop
740f: 00           nop
7410: 00           nop
7411: 01 00 0a     ld   bc,$0A00
7414: 0a           ld   a,(bc)
7415: 01 00 08     ld   bc,$0800
7418: 08           ex   af,af'
7419: 00           nop
741a: 00           nop
741b: 00           nop
741c: 02           ld   (bc),a
741d: 00           nop
741e: 00           nop
741f: 00           nop
7420: 00           nop
7421: 00           nop
7422: 00           nop
7423: be           cp   (hl)
7424: 76           halt
7425: ae           xor  (hl)
7426: 76           halt
7427: 80           add  a,b
7428: 00           nop
7429: 00           nop
742a: 00           nop
742b: 00           nop
742c: 00           nop
742d: 00           nop
742e: 00           nop
742f: 00           nop
7430: 00           nop
7431: 01 00 0a     ld   bc,$0A00
7434: 0b           dec  bc
7435: 01 00 08     ld   bc,$0800
7438: 08           ex   af,af'
7439: 00           nop
743a: 00           nop
743b: 00           nop
743c: 02           ld   (bc),a
743d: 00           nop
743e: 00           nop
743f: 00           nop
7440: 00           nop
7441: 00           nop
7442: 00           nop
7443: be           cp   (hl)
7444: 76           halt
7445: ae           xor  (hl)
7446: 76           halt
7447: 80           add  a,b
7448: 00           nop
7449: 00           nop
744a: 00           nop
744b: 00           nop
744c: 00           nop
744d: 00           nop
744e: 00           nop
744f: 00           nop
7450: 00           nop
7451: 01 00 0a     ld   bc,$0A00
7454: 0c           inc  c
7455: 01 00 08     ld   bc,$0800
7458: 08           ex   af,af'
7459: 00           nop
745a: 00           nop
745b: 00           nop
745c: 02           ld   (bc),a
745d: 00           nop
745e: 00           nop
745f: 00           nop
7460: 00           nop
7461: 00           nop
7462: 00           nop
7463: be           cp   (hl)
7464: 76           halt
7465: ae           xor  (hl)
7466: 76           halt
7467: 80           add  a,b
7468: 00           nop
7469: 00           nop
746a: 00           nop
746b: 00           nop
746c: 00           nop
746d: 00           nop
746e: 00           nop
746f: 00           nop
7470: 00           nop
7471: 01 00 0a     ld   bc,$0A00
7474: 0d           dec  c
7475: 01 00 08     ld   bc,$0800
7478: 08           ex   af,af'
7479: 00           nop
747a: 00           nop
747b: 00           nop
747c: 02           ld   (bc),a
747d: 00           nop
747e: 00           nop
747f: 00           nop
7480: 00           nop
7481: 00           nop
7482: 00           nop
7483: be           cp   (hl)
7484: 76           halt
7485: ae           xor  (hl)
7486: 76           halt
7487: 80           add  a,b
7488: 00           nop
7489: 00           nop
748a: 00           nop
748b: 00           nop
748c: 00           nop
748d: 00           nop
748e: 00           nop
748f: 00           nop
7490: 00           nop
7491: 01 00 0a     ld   bc,$0A00
7494: 0e 01        ld   c,$01
7496: 00           nop
7497: 08           ex   af,af'
7498: 08           ex   af,af'
7499: 00           nop
749a: 00           nop
749b: 00           nop
749c: 02           ld   (bc),a
749d: 00           nop
749e: 00           nop
749f: 00           nop
74a0: 00           nop
74a1: 00           nop
74a2: 00           nop
74a3: be           cp   (hl)
74a4: 76           halt
74a5: ae           xor  (hl)
74a6: 76           halt
74a7: 80           add  a,b
74a8: 00           nop
74a9: 00           nop
74aa: 00           nop
74ab: 00           nop
74ac: 00           nop
74ad: 00           nop
74ae: 00           nop
74af: 00           nop
74b0: 00           nop
74b1: 01 00 0a     ld   bc,$0A00
74b4: 0f           rrca
74b5: 01 00 08     ld   bc,$0800
74b8: 08           ex   af,af'
74b9: 00           nop
74ba: 00           nop
74bb: 00           nop
74bc: 02           ld   (bc),a
74bd: 00           nop
74be: 00           nop
74bf: 00           nop
74c0: 00           nop
74c1: 00           nop
74c2: 00           nop
74c3: be           cp   (hl)
74c4: 76           halt
74c5: ae           xor  (hl)
74c6: 76           halt
74c7: e3           ex   (sp),hl
74c8: 74           ld   (hl),h
74c9: e3           ex   (sp),hl
74ca: 74           ld   (hl),h
74cb: 03           inc  bc
74cc: 75           ld   (hl),l
74cd: 23           inc  hl
74ce: 75           ld   (hl),l
74cf: 43           ld   b,e
74d0: 75           ld   (hl),l
74d1: 63           ld   h,e
74d2: 75           ld   (hl),l
74d3: 83           add  a,e
74d4: 75           ld   (hl),l
74d5: a3           and  e
74d6: 75           ld   (hl),l
74d7: c3 75 e3     jp   $E375
74da: 75           ld   (hl),l
74db: 03           inc  bc
74dc: 76           halt
74dd: 23           inc  hl
74de: 76           halt
74df: 43           ld   b,e
74e0: 76           halt
74e1: 63           ld   h,e
74e2: 76           halt
74e3: 80           add  a,b
74e4: 00           nop
74e5: 00           nop
74e6: 00           nop
74e7: 00           nop
74e8: 00           nop
74e9: 00           nop
74ea: 00           nop
74eb: 00           nop
74ec: 00           nop
74ed: 01 00 0b     ld   bc,$0B00
74f0: 02           ld   (bc),a
74f1: 01 00 08     ld   bc,$0800
74f4: 08           ex   af,af'
74f5: 00           nop
74f6: 00           nop
74f7: 00           nop
74f8: 00           nop
74f9: 00           nop
74fa: 00           nop
74fb: 00           nop
74fc: 00           nop
74fd: 00           nop
74fe: 00           nop
74ff: cb 76        bit  6,(hl)
7501: e8           ret  pe
7502: 76           halt
7503: 80           add  a,b
7504: 00           nop
7505: 00           nop
7506: 00           nop
7507: 00           nop
7508: 00           nop
7509: 00           nop
750a: 00           nop
750b: 00           nop
750c: 00           nop
750d: 01 00 09     ld   bc,$0900
7510: 04           inc  b
7511: 01 00 08     ld   bc,$0800
7514: 08           ex   af,af'
7515: 00           nop
7516: 00           nop
7517: 00           nop
7518: 00           nop
7519: 00           nop
751a: 08           ex   af,af'
751b: 00           nop
751c: 00           nop
751d: 00           nop
751e: 00           nop
751f: cb 76        bit  6,(hl)
7521: e9           jp   (hl)
7522: 76           halt
7523: 80           add  a,b
7524: 00           nop
7525: 00           nop
7526: 00           nop
7527: 00           nop
7528: 00           nop
7529: 00           nop
752a: 00           nop
752b: 00           nop
752c: 00           nop
752d: 01 00 09     ld   bc,$0900
7530: 05           dec  b
7531: 01 00 08     ld   bc,$0800
7534: 08           ex   af,af'
7535: 00           nop
7536: 00           nop
7537: 00           nop
7538: 00           nop
7539: 00           nop
753a: 08           ex   af,af'
753b: 00           nop
753c: 00           nop
753d: 00           nop
753e: 00           nop
753f: cb 76        bit  6,(hl)
7541: f1           pop  af
7542: 76           halt
7543: 80           add  a,b
7544: 00           nop
7545: 00           nop
7546: 00           nop
7547: 00           nop
7548: 00           nop
7549: 00           nop
754a: 00           nop
754b: 00           nop
754c: 00           nop
754d: 01 00 09     ld   bc,$0900
7550: 06 01        ld   b,$01
7552: 00           nop
7553: 08           ex   af,af'
7554: 08           ex   af,af'
7555: 00           nop
7556: 00           nop
7557: 00           nop
7558: 00           nop
7559: 00           nop
755a: 08           ex   af,af'
755b: 00           nop
755c: 00           nop
755d: 00           nop
755e: 00           nop
755f: cb 76        bit  6,(hl)
7561: f9           ld   sp,hl
7562: 76           halt
7563: 80           add  a,b
7564: 00           nop
7565: 00           nop
7566: 00           nop
7567: 00           nop
7568: 00           nop
7569: 00           nop
756a: 00           nop
756b: 00           nop
756c: 00           nop
756d: 01 00 09     ld   bc,$0900
7570: 07           rlca
7571: 01 00 08     ld   bc,$0800
7574: 08           ex   af,af'
7575: 00           nop
7576: 00           nop
7577: 00           nop
7578: 00           nop
7579: 00           nop
757a: 08           ex   af,af'
757b: 00           nop
757c: 00           nop
757d: 00           nop
757e: 00           nop
757f: cb 76        bit  6,(hl)
7581: 01 77 80     ld   bc,$8077
7584: 00           nop
7585: 00           nop
7586: 00           nop
7587: 00           nop
7588: 00           nop
7589: 00           nop
758a: 00           nop
758b: 00           nop
758c: 00           nop
758d: 01 00 09     ld   bc,$0900
7590: 08           ex   af,af'
7591: 01 00 08     ld   bc,$0800
7594: 08           ex   af,af'
7595: 00           nop
7596: 00           nop
7597: 00           nop
7598: 00           nop
7599: 00           nop
759a: 08           ex   af,af'
759b: 00           nop
759c: 00           nop
759d: 00           nop
759e: 00           nop
759f: cb 76        bit  6,(hl)
75a1: 09           add  hl,bc
75a2: 77           ld   (hl),a
75a3: 80           add  a,b
75a4: 00           nop
75a5: 00           nop
75a6: 00           nop
75a7: 00           nop
75a8: 00           nop
75a9: 00           nop
75aa: 00           nop
75ab: 00           nop
75ac: 00           nop
75ad: 01 00 09     ld   bc,$0900
75b0: 09           add  hl,bc
75b1: 01 00 08     ld   bc,$0800
75b4: 08           ex   af,af'
75b5: 00           nop
75b6: 00           nop
75b7: 00           nop
75b8: 00           nop
75b9: 00           nop
75ba: 08           ex   af,af'
75bb: 00           nop
75bc: 00           nop
75bd: 00           nop
75be: 00           nop
75bf: cb 76        bit  6,(hl)
75c1: 11 77 80     ld   de,$8077
75c4: 00           nop
75c5: 00           nop
75c6: 00           nop
75c7: 00           nop
75c8: 00           nop
75c9: 00           nop
75ca: 00           nop
75cb: 00           nop
75cc: 00           nop
75cd: 01 00 09     ld   bc,$0900
75d0: 0a           ld   a,(bc)
75d1: 01 00 08     ld   bc,$0800
75d4: 08           ex   af,af'
75d5: 00           nop
75d6: 00           nop
75d7: 00           nop
75d8: 00           nop
75d9: 00           nop
75da: 10 00        djnz $75DC
75dc: 00           nop
75dd: 00           nop
75de: 00           nop
75df: cb 76        bit  6,(hl)
75e1: 19           add  hl,de
75e2: 77           ld   (hl),a
75e3: 80           add  a,b
75e4: 00           nop
75e5: 00           nop
75e6: 00           nop
75e7: 00           nop
75e8: 00           nop
75e9: 00           nop
75ea: 00           nop
75eb: 00           nop
75ec: 00           nop
75ed: 01 00 09     ld   bc,$0900
75f0: 0b           dec  bc
75f1: 01 00 08     ld   bc,$0800
75f4: 08           ex   af,af'
75f5: 00           nop
75f6: 00           nop
75f7: 00           nop
75f8: 00           nop
75f9: 00           nop
75fa: 08           ex   af,af'
75fb: 00           nop
75fc: 00           nop
75fd: 00           nop
75fe: 00           nop
75ff: cb 76        bit  6,(hl)
7601: 21 77 80     ld   hl,$8077
7604: 00           nop
7605: 00           nop
7606: 00           nop
7607: 00           nop
7608: 00           nop
7609: 00           nop
760a: 00           nop
760b: 00           nop
760c: 00           nop
760d: 01 00 0b     ld   bc,$0B00
7610: 0c           inc  c
7611: 01 00 08     ld   bc,$0800
7614: 08           ex   af,af'
7615: 00           nop
7616: 00           nop
7617: 00           nop
7618: 00           nop
7619: 00           nop
761a: 00           nop
761b: 00           nop
761c: 00           nop
761d: 00           nop
761e: 00           nop
761f: cb 76        bit  6,(hl)
7621: 29           add  hl,hl
7622: 77           ld   (hl),a
7623: 80           add  a,b
7624: 00           nop
7625: 00           nop
7626: 00           nop
7627: 00           nop
7628: 00           nop
7629: 00           nop
762a: 00           nop
762b: 00           nop
762c: 00           nop
762d: 01 00 0b     ld   bc,$0B00
7630: 0d           dec  c
7631: 01 00 08     ld   bc,$0800
7634: 08           ex   af,af'
7635: 00           nop
7636: 00           nop
7637: 00           nop
7638: 00           nop
7639: 00           nop
763a: 00           nop
763b: 00           nop
763c: 00           nop
763d: 00           nop
763e: 00           nop
763f: cb 76        bit  6,(hl)
7641: 29           add  hl,hl
7642: 77           ld   (hl),a
7643: 80           add  a,b
7644: 00           nop
7645: 00           nop
7646: 00           nop
7647: 00           nop
7648: 00           nop
7649: 00           nop
764a: 00           nop
764b: 00           nop
764c: 00           nop
764d: 01 00 0b     ld   bc,$0B00
7650: 0e 01        ld   c,$01
7652: 00           nop
7653: 08           ex   af,af'
7654: 08           ex   af,af'
7655: 00           nop
7656: 00           nop
7657: 00           nop
7658: 00           nop
7659: 00           nop
765a: 00           nop
765b: 00           nop
765c: 00           nop
765d: 00           nop
765e: 00           nop
765f: cb 76        bit  6,(hl)
7661: 29           add  hl,hl
7662: 77           ld   (hl),a
7663: 80           add  a,b
7664: 00           nop
7665: 00           nop
7666: 00           nop
7667: 00           nop
7668: 00           nop
7669: 00           nop
766a: 00           nop
766b: 00           nop
766c: 00           nop
766d: 01 00 0b     ld   bc,$0B00
7670: 0f           rrca
7671: 01 00 08     ld   bc,$0800
7674: 08           ex   af,af'
7675: 00           nop
7676: 00           nop
7677: 00           nop
7678: 00           nop
7679: 00           nop
767a: 00           nop
767b: 00           nop
767c: 00           nop
767d: 00           nop
767e: 00           nop
767f: cb 76        bit  6,(hl)
7681: 29           add  hl,hl
7682: 77           ld   (hl),a
7683: 80           add  a,b
7684: 00           nop
7685: 00           nop
7686: 00           nop
7687: 00           nop
7688: 00           nop
7689: 00           nop
768a: 00           nop
768b: 00           nop
768c: 00           nop
768d: 01 00 0b     ld   bc,$0B00
7690: 01 00 00     ld   bc,$0000
7693: 00           nop
7694: 00           nop
7695: 00           nop
7696: 00           nop
7697: 00           nop
7698: 00           nop
7699: 00           nop
769a: 00           nop
769b: a0           and  b
769c: ea 00 00     jp   pe,$0000
769f: cb 76        bit  6,(hl)
76a1: e0           ret  po
76a2: 79           ld   a,c
76a3: 00           nop
76a4: 00           nop
76a5: 00           nop
76a6: 00           nop
76a7: 00           nop
76a8: 00           nop
76a9: 00           nop
76aa: 00           nop
76ab: 00           nop
76ac: 00           nop
76ad: 00           nop
76ae: 00           nop
76af: 00           nop
76b0: 00           nop
76b1: 00           nop
76b2: 00           nop
76b3: c8           ret  z
76b4: b8           cp   b
76b5: 03           inc  bc
76b6: 00           nop
76b7: 00           nop
76b8: ff           rst  $38
76b9: b3           or   e
76ba: 76           halt
76bb: c8           ret  z
76bc: b9           cp   c
76bd: 03           inc  bc
76be: 00           nop
76bf: 00           nop
76c0: ff           rst  $38
76c1: bb           cp   e
76c2: 76           halt
76c3: 02           ld   (bc),a
76c4: b9           cp   c
76c5: 03           inc  bc
76c6: 00           nop
76c7: ff           rst  $38
76c8: 02           ld   (bc),a
76c9: b9           cp   c
76ca: 03           inc  bc
76cb: 00           nop
76cc: 01 00 e4     ld   bc,$E400
76cf: 71           ld   (hl),c
76d0: fe ed        cp   $ED
76d2: 76           halt
76d3: ed 76        im   1
76d5: ee 76        xor  $76
76d7: f6 76        or   $76
76d9: fe 76        cp   $76
76db: 06 77        ld   b,$77
76dd: 0e 77        ld   c,$77
76df: 16 77        ld   d,$77
76e1: 1e 77        ld   e,$77
76e3: 26 77        ld   h,$77
76e5: 2e 77        ld   l,$77
76e7: 2e 77        ld   l,$77
76e9: 2e 77        ld   l,$77
76eb: 2e 77        ld   l,$77
76ed: fe c8        cp   $C8
76ef: 01 26 00     ld   bc,$0026
76f2: 00           nop
76f3: ff           rst  $38
76f4: ee 76        xor  $76
76f6: c8           ret  z
76f7: 02           ld   (bc),a
76f8: 26 00        ld   h,$00
76fa: 00           nop
76fb: ff           rst  $38
76fc: f6 76        or   $76
76fe: c8           ret  z
76ff: 03           inc  bc
7700: 26 00        ld   h,$00
7702: 00           nop
7703: ff           rst  $38
7704: fe 76        cp   $76
7706: c8           ret  z
7707: 04           inc  b
7708: 26 00        ld   h,$00
770a: 00           nop
770b: ff           rst  $38
770c: 06 77        ld   b,$77
770e: c8           ret  z
770f: 05           dec  b
7710: 26 00        ld   h,$00
7712: 00           nop
7713: ff           rst  $38
7714: 0e 77        ld   c,$77
7716: c8           ret  z
7717: 06 26        ld   b,$26
7719: 00           nop
771a: 00           nop
771b: ff           rst  $38
771c: 16 77        ld   d,$77
771e: c8           ret  z
771f: 08           ex   af,af'
7720: 26 00        ld   h,$00
7722: 00           nop
7723: ff           rst  $38
7724: 1e 77        ld   e,$77
7726: c8           ret  z
7727: 0a           ld   a,(bc)
7728: 26 00        ld   h,$00
772a: 00           nop
772b: ff           rst  $38
772c: 26 77        ld   h,$77
772e: fe 4b        cp   $4B
7730: 77           ld   (hl),a
7731: 4b           ld   c,e
7732: 77           ld   (hl),a
7733: 71           ld   (hl),c
7734: 77           ld   (hl),a
7735: ba           cp   d
7736: 77           ld   (hl),a
7737: 03           inc  bc
7738: 78           ld   a,b
7739: 4c           ld   c,h
773a: 78           ld   a,b
773b: 95           sub  l
773c: 78           ld   a,b
773d: de 78        sbc  a,$78
773f: 27           daa
7740: 79           ld   a,c
7741: 70           ld   (hl),b
7742: 79           ld   a,c
7743: b9           cp   c
7744: 79           ld   a,c
7745: b9           cp   c
7746: 79           ld   a,c
7747: b9           cp   c
7748: 79           ld   a,c
7749: b9           cp   c
774a: 79           ld   a,c
774b: 04           inc  b
774c: b9           cp   c
774d: 03           inc  bc
774e: 00           nop
774f: 00           nop
7750: 04           inc  b
7751: ba           cp   d
7752: 03           inc  bc
7753: 00           nop
7754: 00           nop
7755: 04           inc  b
7756: bb           cp   e
7757: 03           inc  bc
7758: 00           nop
7759: 00           nop
775a: 04           inc  b
775b: bc           cp   h
775c: 03           inc  bc
775d: 00           nop
775e: 00           nop
775f: 04           inc  b
7760: bd           cp   l
7761: 03           inc  bc
7762: 00           nop
7763: 00           nop
7764: 04           inc  b
7765: be           cp   (hl)
7766: 03           inc  bc
7767: 00           nop
7768: 00           nop
7769: 04           inc  b
776a: bf           cp   a
776b: 03           inc  bc
776c: 00           nop
776d: 00           nop
776e: 00           nop
776f: 51           ld   d,c
7770: 72           ld   (hl),d
7771: 04           inc  b
7772: b9           cp   c
7773: 03           inc  bc
7774: 00           nop
7775: 00           nop
7776: 01 01 26     ld   bc,$2601
7779: 00           nop
777a: 00           nop
777b: 04           inc  b
777c: ba           cp   d
777d: 03           inc  bc
777e: 00           nop
777f: 00           nop
7780: 01 01 26     ld   bc,$2601
7783: 00           nop
7784: 00           nop
7785: 04           inc  b
7786: bb           cp   e
7787: 03           inc  bc
7788: 00           nop
7789: 00           nop
778a: 01 01 26     ld   bc,$2601
778d: 00           nop
778e: 00           nop
778f: 04           inc  b
7790: bc           cp   h
7791: 03           inc  bc
7792: 00           nop
7793: 00           nop
7794: 01 01 26     ld   bc,$2601
7797: 00           nop
7798: 00           nop
7799: 04           inc  b
779a: bd           cp   l
779b: 03           inc  bc
779c: 00           nop
779d: 00           nop
779e: 01 01 26     ld   bc,$2601
77a1: 00           nop
77a2: 00           nop
77a3: 04           inc  b
77a4: be           cp   (hl)
77a5: 03           inc  bc
77a6: 00           nop
77a7: 00           nop
77a8: 01 01 26     ld   bc,$2601
77ab: 00           nop
77ac: 00           nop
77ad: 04           inc  b
77ae: bf           cp   a
77af: 03           inc  bc
77b0: 00           nop
77b1: 00           nop
77b2: 01 01 26     ld   bc,$2601
77b5: 00           nop
77b6: 00           nop
77b7: 00           nop
77b8: 22 72 04     ld   ($0472),hl
77bb: b9           cp   c
77bc: 03           inc  bc
77bd: 00           nop
77be: 00           nop
77bf: 01 02 26     ld   bc,$2602
77c2: 00           nop
77c3: 00           nop
77c4: 04           inc  b
77c5: ba           cp   d
77c6: 03           inc  bc
77c7: 00           nop
77c8: 00           nop
77c9: 01 02 26     ld   bc,$2602
77cc: 00           nop
77cd: 00           nop
77ce: 04           inc  b
77cf: bb           cp   e
77d0: 03           inc  bc
77d1: 00           nop
77d2: 00           nop
77d3: 01 02 26     ld   bc,$2602
77d6: 00           nop
77d7: 00           nop
77d8: 04           inc  b
77d9: bc           cp   h
77da: 03           inc  bc
77db: 00           nop
77dc: 00           nop
77dd: 01 02 26     ld   bc,$2602
77e0: 00           nop
77e1: 00           nop
77e2: 04           inc  b
77e3: bd           cp   l
77e4: 03           inc  bc
77e5: 00           nop
77e6: 00           nop
77e7: 01 02 26     ld   bc,$2602
77ea: 00           nop
77eb: 00           nop
77ec: 04           inc  b
77ed: be           cp   (hl)
77ee: 03           inc  bc
77ef: 00           nop
77f0: 00           nop
77f1: 01 02 26     ld   bc,$2602
77f4: 00           nop
77f5: 00           nop
77f6: 04           inc  b
77f7: bf           cp   a
77f8: 03           inc  bc
77f9: 00           nop
77fa: 00           nop
77fb: 01 02 26     ld   bc,$2602
77fe: 00           nop
77ff: 00           nop
7800: 00           nop
7801: 22 72 04     ld   ($0472),hl
7804: b9           cp   c
7805: 03           inc  bc
7806: 00           nop
7807: 00           nop
7808: 01 03 26     ld   bc,$2603
780b: 00           nop
780c: 00           nop
780d: 04           inc  b
780e: ba           cp   d
780f: 03           inc  bc
7810: 00           nop
7811: 00           nop
7812: 01 03 26     ld   bc,$2603
7815: 00           nop
7816: 00           nop
7817: 04           inc  b
7818: bb           cp   e
7819: 03           inc  bc
781a: 00           nop
781b: 00           nop
781c: 01 03 26     ld   bc,$2603
781f: 00           nop
7820: 00           nop
7821: 04           inc  b
7822: bc           cp   h
7823: 03           inc  bc
7824: 00           nop
7825: 00           nop
7826: 01 03 26     ld   bc,$2603
7829: 00           nop
782a: 00           nop
782b: 04           inc  b
782c: bd           cp   l
782d: 03           inc  bc
782e: 00           nop
782f: 00           nop
7830: 01 03 26     ld   bc,$2603
7833: 00           nop
7834: 00           nop
7835: 04           inc  b
7836: be           cp   (hl)
7837: 03           inc  bc
7838: 00           nop
7839: 00           nop
783a: 01 03 26     ld   bc,$2603
783d: 00           nop
783e: 00           nop
783f: 04           inc  b
7840: bf           cp   a
7841: 03           inc  bc
7842: 00           nop
7843: 00           nop
7844: 01 03 26     ld   bc,$2603
7847: 00           nop
7848: 00           nop
7849: 00           nop
784a: 22 72 04     ld   ($0472),hl
784d: b9           cp   c
784e: 03           inc  bc
784f: 00           nop
7850: 00           nop
7851: 01 04 26     ld   bc,$2604
7854: 00           nop
7855: 00           nop
7856: 04           inc  b
7857: ba           cp   d
7858: 03           inc  bc
7859: 00           nop
785a: 00           nop
785b: 01 04 26     ld   bc,$2604
785e: 00           nop
785f: 00           nop
7860: 04           inc  b
7861: bb           cp   e
7862: 03           inc  bc
7863: 00           nop
7864: 00           nop
7865: 01 04 26     ld   bc,$2604
7868: 00           nop
7869: 00           nop
786a: 04           inc  b
786b: bc           cp   h
786c: 03           inc  bc
786d: 00           nop
786e: 00           nop
786f: 01 04 26     ld   bc,$2604
7872: 00           nop
7873: 00           nop
7874: 04           inc  b
7875: bd           cp   l
7876: 03           inc  bc
7877: 00           nop
7878: 00           nop
7879: 01 04 26     ld   bc,$2604
787c: 00           nop
787d: 00           nop
787e: 04           inc  b
787f: be           cp   (hl)
7880: 03           inc  bc
7881: 00           nop
7882: 00           nop
7883: 01 04 26     ld   bc,$2604
7886: 00           nop
7887: 00           nop
7888: 04           inc  b
7889: bf           cp   a
788a: 03           inc  bc
788b: 00           nop
788c: 00           nop
788d: 01 04 26     ld   bc,$2604
7890: 00           nop
7891: 00           nop
7892: 00           nop
7893: 22 72 04     ld   ($0472),hl
7896: b9           cp   c
7897: 03           inc  bc
7898: 00           nop
7899: 00           nop
789a: 01 05 26     ld   bc,$2605
789d: 00           nop
789e: 00           nop
789f: 04           inc  b
78a0: ba           cp   d
78a1: 03           inc  bc
78a2: 00           nop
78a3: 00           nop
78a4: 01 05 26     ld   bc,$2605
78a7: 00           nop
78a8: 00           nop
78a9: 04           inc  b
78aa: bb           cp   e
78ab: 03           inc  bc
78ac: 00           nop
78ad: 00           nop
78ae: 01 05 26     ld   bc,$2605
78b1: 00           nop
78b2: 00           nop
78b3: 04           inc  b
78b4: bc           cp   h
78b5: 03           inc  bc
78b6: 00           nop
78b7: 00           nop
78b8: 01 05 26     ld   bc,$2605
78bb: 00           nop
78bc: 00           nop
78bd: 04           inc  b
78be: bd           cp   l
78bf: 03           inc  bc
78c0: 00           nop
78c1: 00           nop
78c2: 01 05 26     ld   bc,$2605
78c5: 00           nop
78c6: 00           nop
78c7: 04           inc  b
78c8: be           cp   (hl)
78c9: 03           inc  bc
78ca: 00           nop
78cb: 00           nop
78cc: 01 05 26     ld   bc,$2605
78cf: 00           nop
78d0: 00           nop
78d1: 04           inc  b
78d2: bf           cp   a
78d3: 03           inc  bc
78d4: 00           nop
78d5: 00           nop
78d6: 01 05 26     ld   bc,$2605
78d9: 00           nop
78da: 00           nop
78db: 00           nop
78dc: 22 72 04     ld   ($0472),hl
78df: b9           cp   c
78e0: 03           inc  bc
78e1: 00           nop
78e2: 00           nop
78e3: 01 06 26     ld   bc,$2606
78e6: 00           nop
78e7: 00           nop
78e8: 04           inc  b
78e9: ba           cp   d
78ea: 03           inc  bc
78eb: 00           nop
78ec: 00           nop
78ed: 01 06 26     ld   bc,$2606
78f0: 00           nop
78f1: 00           nop
78f2: 04           inc  b
78f3: bb           cp   e
78f4: 03           inc  bc
78f5: 00           nop
78f6: 00           nop
78f7: 01 06 26     ld   bc,$2606
78fa: 00           nop
78fb: 00           nop
78fc: 04           inc  b
78fd: bc           cp   h
78fe: 03           inc  bc
78ff: 00           nop
7900: 00           nop
7901: 01 06 26     ld   bc,$2606
7904: 00           nop
7905: 00           nop
7906: 04           inc  b
7907: bd           cp   l
7908: 03           inc  bc
7909: 00           nop
790a: 00           nop
790b: 01 06 26     ld   bc,$2606
790e: 00           nop
790f: 00           nop
7910: 04           inc  b
7911: be           cp   (hl)
7912: 03           inc  bc
7913: 00           nop
7914: 00           nop
7915: 01 06 26     ld   bc,$2606
7918: 00           nop
7919: 00           nop
791a: 04           inc  b
791b: bf           cp   a
791c: 03           inc  bc
791d: 00           nop
791e: 00           nop
791f: 01 06 26     ld   bc,$2606
7922: 00           nop
7923: 00           nop
7924: 00           nop
7925: 22 72 04     ld   ($0472),hl
7928: b9           cp   c
7929: 03           inc  bc
792a: 00           nop
792b: 00           nop
792c: 01 08 26     ld   bc,$2608
792f: 00           nop
7930: 00           nop
7931: 04           inc  b
7932: ba           cp   d
7933: 03           inc  bc
7934: 00           nop
7935: 00           nop
7936: 01 08 26     ld   bc,$2608
7939: 00           nop
793a: 00           nop
793b: 04           inc  b
793c: bb           cp   e
793d: 03           inc  bc
793e: 00           nop
793f: 00           nop
7940: 01 08 26     ld   bc,$2608
7943: 00           nop
7944: 00           nop
7945: 04           inc  b
7946: bc           cp   h
7947: 03           inc  bc
7948: 00           nop
7949: 00           nop
794a: 01 08 26     ld   bc,$2608
794d: 00           nop
794e: 00           nop
794f: 04           inc  b
7950: bd           cp   l
7951: 03           inc  bc
7952: 00           nop
7953: 00           nop
7954: 01 08 26     ld   bc,$2608
7957: 00           nop
7958: 00           nop
7959: 04           inc  b
795a: be           cp   (hl)
795b: 03           inc  bc
795c: 00           nop
795d: 00           nop
795e: 01 08 26     ld   bc,$2608
7961: 00           nop
7962: 00           nop
7963: 04           inc  b
7964: bf           cp   a
7965: 03           inc  bc
7966: 00           nop
7967: 00           nop
7968: 01 08 26     ld   bc,$2608
796b: 00           nop
796c: 00           nop
796d: 00           nop
796e: 22 72 04     ld   ($0472),hl
7971: b9           cp   c
7972: 03           inc  bc
7973: 00           nop
7974: 00           nop
7975: 01 0a 26     ld   bc,$260A
7978: 00           nop
7979: 00           nop
797a: 04           inc  b
797b: ba           cp   d
797c: 03           inc  bc
797d: 00           nop
797e: 00           nop
797f: 01 0a 26     ld   bc,$260A
7982: 00           nop
7983: 00           nop
7984: 04           inc  b
7985: bb           cp   e
7986: 03           inc  bc
7987: 00           nop
7988: 00           nop
7989: 01 0a 26     ld   bc,$260A
798c: 00           nop
798d: 00           nop
798e: 04           inc  b
798f: bc           cp   h
7990: 03           inc  bc
7991: 00           nop
7992: 00           nop
7993: 01 0a 26     ld   bc,$260A
7996: 00           nop
7997: 00           nop
7998: 04           inc  b
7999: bd           cp   l
799a: 03           inc  bc
799b: 00           nop
799c: 00           nop
799d: 01 0a 26     ld   bc,$260A
79a0: 00           nop
79a1: 00           nop
79a2: 04           inc  b
79a3: be           cp   (hl)
79a4: 03           inc  bc
79a5: 00           nop
79a6: 00           nop
79a7: 01 0a 26     ld   bc,$260A
79aa: 00           nop
79ab: 00           nop
79ac: 04           inc  b
79ad: bf           cp   a
79ae: 03           inc  bc
79af: 00           nop
79b0: 00           nop
79b1: 01 0a 26     ld   bc,$260A
79b4: 00           nop
79b5: 00           nop
79b6: 00           nop
79b7: 22 72 00     ld   ($0072),hl
79ba: 61           ld   h,c
79bb: 72           ld   (hl),d
79bc: 04           inc  b
79bd: b9           cp   c
79be: 03           inc  bc
79bf: 00           nop
79c0: 00           nop
79c1: 04           inc  b
79c2: ba           cp   d
79c3: 03           inc  bc
79c4: 00           nop
79c5: 00           nop
79c6: 04           inc  b
79c7: bb           cp   e
79c8: 03           inc  bc
79c9: 00           nop
79ca: 00           nop
79cb: 04           inc  b
79cc: bc           cp   h
79cd: 03           inc  bc
79ce: 00           nop
79cf: 00           nop
79d0: 04           inc  b
79d1: bd           cp   l
79d2: 03           inc  bc
79d3: 00           nop
79d4: 00           nop
79d5: 00           nop
79d6: aa           xor  d
79d7: 72           ld   (hl),d
79d8: 04           inc  b
79d9: be           cp   (hl)
79da: 03           inc  bc
79db: 00           nop
79dc: 00           nop
79dd: 04           inc  b
79de: bf           cp   a
79df: 03           inc  bc
79e0: 00           nop
79e1: 00           nop
79e2: 00           nop
79e3: 51           ld   d,c
79e4: 72           ld   (hl),d
79e5: 08           ex   af,af'
79e6: 20 26        jr   nz,$7A0E
79e8: 00           nop
79e9: 00           nop
79ea: 08           ex   af,af'
79eb: 22 26 00     ld   ($0026),hl
79ee: 00           nop
79ef: 08           ex   af,af'
79f0: 24           inc  h
79f1: 26 00        ld   h,$00
79f3: 00           nop
79f4: 08           ex   af,af'
79f5: 26 26        ld   h,$26
79f7: 00           nop
79f8: 00           nop
79f9: 08           ex   af,af'
79fa: 30 26        jr   nc,$7A22
79fc: 00           nop
79fd: 00           nop
79fe: 08           ex   af,af'
79ff: 32 26 00     ld   ($0026),a
7a02: 00           nop
7a03: 08           ex   af,af'
7a04: 34           inc  (hl)
7a05: 26 00        ld   h,$00
7a07: 00           nop
7a08: fe cd        cp   $CD
7a0a: f3           di
7a0b: 25           dec  h
7a0c: 3e 17        ld   a,$17
7a0e: cd e2 03     call $03E2
7a11: af           xor  a
7a12: 32 ad f3     ld   ($F3AD),a
7a15: dd e5        push ix
7a17: fd e5        push iy
7a19: 21 6b 7a     ld   hl,$7A6B
7a1c: cd 36 7a     call $7A36
7a1f: 21 8b 7a     ld   hl,$7A8B
7a22: cd 36 7a     call $7A36
7a25: 21 ab 7a     ld   hl,$7AAB
7a28: cd 36 7a     call $7A36
7a2b: 21 cb 7a     ld   hl,$7ACB
7a2e: cd 36 7a     call $7A36
7a31: fd e1        pop  iy
7a33: dd e1        pop  ix
7a35: c9           ret
7a36: e5           push hl
7a37: cd 12 04     call $0412
7a3a: c3 64 7a     jp   $7A64
7a3d: e1           pop  hl
7a3e: 01 20 00     ld   bc,$0020
7a41: ed b0        ldir
7a43: fd e5        push iy
7a45: e1           pop  hl
7a46: dd 74 1a     ld   (ix+$1a),h
7a49: dd 75 1b     ld   (ix+$1b),l
7a4c: 11 00 08     ld   de,$0800
7a4f: 2a 01 f4     ld   hl,($F401)
7a52: 19           add  hl,de
7a53: dd 75 01     ld   (ix+$01),l
7a56: dd 74 02     ld   (ix+$02),h
7a59: 2a 03 f4     ld   hl,($F403)
7a5c: 19           add  hl,de
7a5d: dd 75 03     ld   (ix+$03),l
7a60: dd 74 04     ld   (ix+$04),h
7a63: c9           ret
7a64: e1           pop  hl
7a65: e1           pop  hl
7a66: fd e1        pop  iy
7a68: dd e1        pop  ix
7a6a: c9           ret
7a6b: 80           add  a,b
7a6c: 00           nop
7a6d: 00           nop
7a6e: 00           nop
7a6f: 00           nop
7a70: 00           nop
7a71: 00           nop
7a72: 00           nop
7a73: 00           nop
7a74: 00           nop
7a75: 01 00 0b     ld   bc,$0B00
7a78: 80           add  a,b
7a79: 00           nop
7a7a: 00           nop
7a7b: 00           nop
7a7c: 00           nop
7a7d: 00           nop
7a7e: 00           nop
7a7f: 00           nop
7a80: 00           nop
7a81: 00           nop
7a82: 00           nop
7a83: a0           and  b
7a84: ea 00 00     jp   pe,$0000
7a87: 92           sub  d
7a88: 7b           ld   a,e
7a89: e6 7a        and  $7A
7a8b: 80           add  a,b
7a8c: 00           nop
7a8d: 00           nop
7a8e: 00           nop
7a8f: 00           nop
7a90: 00           nop
7a91: 00           nop
7a92: 00           nop
7a93: 00           nop
7a94: 00           nop
7a95: 01 00 0b     ld   bc,$0B00
7a98: 80           add  a,b
7a99: 00           nop
7a9a: 00           nop
7a9b: 00           nop
7a9c: 00           nop
7a9d: 00           nop
7a9e: 00           nop
7a9f: 00           nop
7aa0: 00           nop
7aa1: 00           nop
7aa2: 00           nop
7aa3: a0           and  b
7aa4: ea 00 00     jp   pe,$0000
7aa7: 92           sub  d
7aa8: 7b           ld   a,e
7aa9: 11 7b 80     ld   de,$807B
7aac: 00           nop
7aad: 00           nop
7aae: 00           nop
7aaf: 00           nop
7ab0: 00           nop
7ab1: 00           nop
7ab2: 00           nop
7ab3: 00           nop
7ab4: 00           nop
7ab5: 01 00 0b     ld   bc,$0B00
7ab8: 80           add  a,b
7ab9: 00           nop
7aba: 00           nop
7abb: 00           nop
7abc: 00           nop
7abd: 00           nop
7abe: 00           nop
7abf: 00           nop
7ac0: 00           nop
7ac1: 00           nop
7ac2: 00           nop
7ac3: a0           and  b
7ac4: ea 00 00     jp   pe,$0000
7ac7: 92           sub  d
7ac8: 7b           ld   a,e
7ac9: 3c           inc  a
7aca: 7b           ld   a,e
7acb: 80           add  a,b
7acc: 00           nop
7acd: 00           nop
7ace: 00           nop
7acf: 00           nop
7ad0: 00           nop
7ad1: 00           nop
7ad2: 00           nop
7ad3: 00           nop
7ad4: 00           nop
7ad5: 01 00 0b     ld   bc,$0B00
7ad8: 80           add  a,b
7ad9: 00           nop
7ada: 00           nop
7adb: 00           nop
7adc: 00           nop
7add: 00           nop
7ade: 00           nop
7adf: 00           nop
7ae0: 00           nop
7ae1: 00           nop
7ae2: 00           nop
7ae3: a0           and  b
7ae4: ea 00 00     jp   pe,$0000
7ae7: 92           sub  d
7ae8: 7b           ld   a,e
7ae9: 67           ld   h,a
7aea: 7b           ld   a,e
7aeb: 04           inc  b
7aec: c6 8e        add  a,$8E
7aee: 00           nop
7aef: 00           nop
7af0: 04           inc  b
7af1: c7           rst  $00
7af2: 8e           adc  a,(hl)
7af3: 00           nop
7af4: 00           nop
7af5: 04           inc  b
7af6: d0           ret  nc
7af7: 8e           adc  a,(hl)
7af8: 00           nop
7af9: 00           nop
7afa: 04           inc  b
7afb: d1           pop  de
7afc: 8e           adc  a,(hl)
7afd: 00           nop
7afe: 00           nop
7aff: 01 c6 8e     ld   bc,$8EC6
7b02: 03           inc  bc
7b03: fd           db   $fd
7b04: 01 c7 8e     ld   bc,$8EC7
7b07: 03           inc  bc
7b08: fd           db   $fd
7b09: 01 d0 8e     ld   bc,$8ED0
7b0c: 03           inc  bc
7b0d: fd           db   $fd
7b0e: 01 d1 8e     ld   bc,$8ED1
7b11: 02           ld   (bc),a
7b12: fe ff        cp   $FF
7b14: ff           rst  $38
7b15: 7a           ld   a,d
7b16: 04           inc  b
7b17: ce 8e        adc  a,$8E
7b19: 00           nop
7b1a: 00           nop
7b1b: 04           inc  b
7b1c: cf           rst  $08
7b1d: 8e           adc  a,(hl)
7b1e: 00           nop
7b1f: 00           nop
7b20: 04           inc  b
7b21: d8           ret  c
7b22: 8e           adc  a,(hl)
7b23: 00           nop
7b24: 00           nop
7b25: 04           inc  b
7b26: d9           exx
7b27: 8e           adc  a,(hl)
7b28: 00           nop
7b29: 00           nop
7b2a: 01 ce 8e     ld   bc,$8ECE
7b2d: 03           inc  bc
7b2e: 03           inc  bc
7b2f: 01 cf 8e     ld   bc,$8ECF
7b32: 03           inc  bc
7b33: 03           inc  bc
7b34: 01 d8 8e     ld   bc,$8ED8
7b37: 03           inc  bc
7b38: 03           inc  bc
7b39: 01 d9 8e     ld   bc,$8ED9
7b3c: 02           ld   (bc),a
7b3d: 02           ld   (bc),a
7b3e: ff           rst  $38
7b3f: 2a 7b 04     ld   hl,($047B)
7b42: ce 86        adc  a,$86
7b44: 00           nop
7b45: 00           nop
7b46: 04           inc  b
7b47: cf           rst  $08
7b48: 86           add  a,(hl)
7b49: 00           nop
7b4a: 00           nop
7b4b: 04           inc  b
7b4c: d8           ret  c
7b4d: 86           add  a,(hl)
7b4e: 00           nop
7b4f: 00           nop
7b50: 04           inc  b
7b51: d9           exx
7b52: 86           add  a,(hl)
7b53: 00           nop
7b54: 00           nop
7b55: 01 ce 86     ld   bc,$86CE
7b58: fd           db   $fd
7b59: 03           inc  bc
7b5a: 01 cf 86     ld   bc,$86CF
7b5d: fd           db   $fd
7b5e: 03           inc  bc
7b5f: 01 d8 86     ld   bc,$86D8
7b62: fd           db   $fd
7b63: 03           inc  bc
7b64: 01 d9 86     ld   bc,$86D9
7b67: fe 02        cp   $02
7b69: ff           rst  $38
7b6a: 55           ld   d,l
7b6b: 7b           ld   a,e
7b6c: 04           inc  b
7b6d: c6 86        add  a,$86
7b6f: 00           nop
7b70: 00           nop
7b71: 04           inc  b
7b72: c7           rst  $00
7b73: 86           add  a,(hl)
7b74: 00           nop
7b75: 00           nop
7b76: 04           inc  b
7b77: d0           ret  nc
7b78: 86           add  a,(hl)
7b79: 00           nop
7b7a: 00           nop
7b7b: 04           inc  b
7b7c: d1           pop  de
7b7d: 86           add  a,(hl)
7b7e: 00           nop
7b7f: 00           nop
7b80: 01 c6 86     ld   bc,$86C6
7b83: fd           db   $fd
7b84: fd           db   $fd
7b85: 01 c7 86     ld   bc,$86C7
7b88: fd           db   $fd
7b89: fd           db   $fd
7b8a: 01 d0 86     ld   bc,$86D0
7b8d: fd           db   $fd
7b8e: fd           db   $fd
7b8f: 01 d1 86     ld   bc,$86D1
7b92: fe fe        cp   $FE
7b94: ff           rst  $38
7b95: 80           add  a,b
7b96: 7b           ld   a,e
7b97: fe 3e        cp   $3E
7b99: 02           ld   (bc),a
7b9a: cd 09 01     call $0109
7b9d: 3e 04        ld   a,$04
7b9f: cd 09 01     call $0109
7ba2: 16 02        ld   d,$02
7ba4: cd d0 03     call $03D0
7ba7: 3e 01        ld   a,$01
7ba9: cd 4b 03     call $034B
7bac: 21 7a b5     ld   hl,$B57A
7baf: 11 60 d8     ld   de,$D860
7bb2: 01 60 00     ld   bc,$0060
7bb5: ed b0        ldir
7bb7: 11 60 dc     ld   de,$DC60
7bba: 01 60 00     ld   bc,$0060
7bbd: ed b0        ldir
7bbf: cd 20 03     call $0320
7bc2: 21 3a b6     ld   hl,$B63A
7bc5: 11 60 d8     ld   de,$D860
7bc8: 01 60 00     ld   bc,$0060
7bcb: ed b0        ldir
7bcd: 11 60 dc     ld   de,$DC60
7bd0: 01 60 00     ld   bc,$0060
7bd3: ed b0        ldir
7bd5: cd 20 03     call $0320
7bd8: 21 fa b6     ld   hl,$B6FA
7bdb: 11 60 d8     ld   de,$D860
7bde: 01 60 00     ld   bc,$0060
7be1: ed b0        ldir
7be3: 11 60 dc     ld   de,$DC60
7be6: 01 60 00     ld   bc,$0060
7be9: ed b0        ldir
7beb: cd 20 03     call $0320
7bee: 21 ba b7     ld   hl,$B7BA
7bf1: 11 60 d8     ld   de,$D860
7bf4: 01 60 00     ld   bc,$0060
7bf7: ed b0        ldir
7bf9: 11 60 dc     ld   de,$DC60
7bfc: 01 60 00     ld   bc,$0060
7bff: ed b0        ldir
7c01: cd 20 03     call $0320
7c04: 21 7a b8     ld   hl,$B87A
7c07: 11 60 d8     ld   de,$D860
7c0a: 01 60 00     ld   bc,$0060
7c0d: ed b0        ldir
7c0f: 11 60 dc     ld   de,$DC60
7c12: 01 60 00     ld   bc,$0060
7c15: ed b0        ldir
7c17: cd 20 03     call $0320
7c1a: 21 3a b9     ld   hl,$B93A
7c1d: 11 60 d8     ld   de,$D860
7c20: 01 60 00     ld   bc,$0060
7c23: ed b0        ldir
7c25: 11 60 dc     ld   de,$DC60
7c28: 01 60 00     ld   bc,$0060
7c2b: ed b0        ldir
7c2d: cd 20 03     call $0320
7c30: 21 04 d1     ld   hl,$D104
7c33: 11 58 b4     ld   de,$B458
7c36: e5           push hl
7c37: 1a           ld   a,(de)
7c38: a7           and  a
7c39: ca 6e 7c     jp   z,$7C6E
7c3c: fe 40        cp   $40
7c3e: 28 12        jr   z,$7C52
7c40: fe 2f        cp   $2F
7c42: 28 1f        jr   z,$7C63
7c44: 77           ld   (hl),a
7c45: cb d4        set  2,h
7c47: 36 07        ld   (hl),$07
7c49: cb 94        res  2,h
7c4b: cd 04 03     call $0304
7c4e: 23           inc  hl
7c4f: 13           inc  de
7c50: 18 e5        jr   $7C37
7c52: cd 24 03     call $0324
7c55: d5           push de
7c56: 16 02        ld   d,$02
7c58: cd d0 03     call $03D0
7c5b: d1           pop  de
7c5c: e1           pop  hl
7c5d: 13           inc  de
7c5e: 21 04 d1     ld   hl,$D104
7c61: 18 d3        jr   $7C36
7c63: cd 1c 03     call $031C
7c66: e1           pop  hl
7c67: 01 40 00     ld   bc,$0040
7c6a: 09           add  hl,bc
7c6b: 13           inc  de
7c6c: 18 c8        jr   $7C36
7c6e: 3e 06        ld   a,$06
7c70: cd 65 03     call $0365
7c73: 3e 00        ld   a,$00
7c75: cd 6f 03     call $036F
7c78: 21 00 00     ld   hl,$0000
7c7b: 22 30 e0     ld   ($E030),hl
7c7e: 22 32 e0     ld   ($E032),hl
7c81: af           xor  a
7c82: 32 14 e0     ld   ($E014),a
7c85: cd ed 5d     call $5DED
7c88: 3e 04        ld   a,$04
7c8a: cd 4b 03     call $034B
7c8d: 3a a1 f3     ld   a,($F3A1)
7c90: 87           add  a,a
7c91: 5f           ld   e,a
7c92: 16 00        ld   d,$00
7c94: 21 3c 92     ld   hl,$923C
7c97: 19           add  hl,de
7c98: 5e           ld   e,(hl)
7c99: 23           inc  hl
7c9a: 56           ld   d,(hl)
7c9b: eb           ex   de,hl
7c9c: 11 00 c0     ld   de,$C000
7c9f: 01 00 02     ld   bc,$0200
7ca2: ed b0        ldir
7ca4: 3e 02        ld   a,$02
7ca6: cd 91 03     call $0391
7ca9: cd 24 03     call $0324
7cac: 3e 01        ld   a,$01
7cae: cd 4b 03     call $034B
7cb1: 21 08 d1     ld   hl,$D108
7cb4: 11 0e b3     ld   de,$B30E
7cb7: e5           push hl
7cb8: 1a           ld   a,(de)
7cb9: a7           and  a
7cba: ca ef 7c     jp   z,$7CEF
7cbd: fe 40        cp   $40
7cbf: 28 12        jr   z,$7CD3
7cc1: fe 2f        cp   $2F
7cc3: 28 1f        jr   z,$7CE4
7cc5: 77           ld   (hl),a
7cc6: cb d4        set  2,h
7cc8: 36 07        ld   (hl),$07
7cca: cb 94        res  2,h
7ccc: cd 04 03     call $0304
7ccf: 23           inc  hl
7cd0: 13           inc  de
7cd1: 18 e5        jr   $7CB8
7cd3: cd 24 03     call $0324
7cd6: d5           push de
7cd7: 16 02        ld   d,$02
7cd9: cd d0 03     call $03D0
7cdc: d1           pop  de
7cdd: e1           pop  hl
7cde: 13           inc  de
7cdf: 21 08 d1     ld   hl,$D108
7ce2: 18 d3        jr   $7CB7
7ce4: cd 1c 03     call $031C
7ce7: e1           pop  hl
7ce8: 01 40 00     ld   bc,$0040
7ceb: 09           add  hl,bc
7cec: 13           inc  de
7ced: 18 c8        jr   $7CB7
7cef: e1           pop  hl
7cf0: cd 28 03     call $0328
7cf3: 3e 01        ld   a,$01
7cf5: 32 a0 f3     ld   ($F3A0),a
7cf8: 21 a1 f3     ld   hl,$F3A1
7cfb: 34           inc  (hl)
7cfc: c3 13 20     jp   $2013
7cff: ff           rst  $38
7d00: ff           rst  $38
7d01: ff           rst  $38
7d02: ff           rst  $38
7d03: ff           rst  $38
7d04: ff           rst  $38
7d05: ff           rst  $38
7d06: ff           rst  $38
7d07: ff           rst  $38
7d08: ff           rst  $38
7d09: ff           rst  $38
7d0a: ff           rst  $38
7d0b: ff           rst  $38
7d0c: ff           rst  $38
7d0d: ff           rst  $38
7d0e: ff           rst  $38
7d0f: ff           rst  $38
7d10: ff           rst  $38
7d11: ff           rst  $38
7d12: ff           rst  $38
7d13: ff           rst  $38
7d14: ff           rst  $38
7d15: ff           rst  $38
7d16: ff           rst  $38
7d17: ff           rst  $38
7d18: ff           rst  $38
7d19: ff           rst  $38
7d1a: ff           rst  $38
7d1b: ff           rst  $38
7d1c: ff           rst  $38
7d1d: ff           rst  $38
7d1e: ff           rst  $38
7d1f: ff           rst  $38
7d20: ff           rst  $38
7d21: ff           rst  $38
7d22: ff           rst  $38
7d23: ff           rst  $38
7d24: ff           rst  $38
7d25: ff           rst  $38
7d26: ff           rst  $38
7d27: ff           rst  $38
7d28: ff           rst  $38
7d29: ff           rst  $38
7d2a: ff           rst  $38
7d2b: ff           rst  $38
7d2c: ff           rst  $38
7d2d: ff           rst  $38
7d2e: ff           rst  $38
7d2f: ff           rst  $38
7d30: ff           rst  $38
7d31: ff           rst  $38
7d32: ff           rst  $38
7d33: ff           rst  $38
7d34: ff           rst  $38
7d35: ff           rst  $38
7d36: ff           rst  $38
7d37: ff           rst  $38
7d38: ff           rst  $38
7d39: ff           rst  $38
7d3a: ff           rst  $38
7d3b: ff           rst  $38
7d3c: ff           rst  $38
7d3d: ff           rst  $38
7d3e: ff           rst  $38
7d3f: ff           rst  $38
7d40: ff           rst  $38
7d41: ff           rst  $38
7d42: ff           rst  $38
7d43: ff           rst  $38
7d44: ff           rst  $38
7d45: ff           rst  $38
7d46: ff           rst  $38
7d47: ff           rst  $38
7d48: ff           rst  $38
7d49: ff           rst  $38
7d4a: ff           rst  $38
7d4b: ff           rst  $38
7d4c: ff           rst  $38
7d4d: ff           rst  $38
7d4e: ff           rst  $38
7d4f: ff           rst  $38
7d50: ff           rst  $38
7d51: ff           rst  $38
7d52: ff           rst  $38
7d53: ff           rst  $38
7d54: ff           rst  $38
7d55: ff           rst  $38
7d56: ff           rst  $38
7d57: ff           rst  $38
7d58: ff           rst  $38
7d59: ff           rst  $38
7d5a: ff           rst  $38
7d5b: ff           rst  $38
7d5c: ff           rst  $38
7d5d: ff           rst  $38
7d5e: ff           rst  $38
7d5f: ff           rst  $38
7d60: ff           rst  $38
7d61: ff           rst  $38
7d62: ff           rst  $38
7d63: ff           rst  $38
7d64: ff           rst  $38
7d65: ff           rst  $38
7d66: ff           rst  $38
7d67: ff           rst  $38
7d68: ff           rst  $38
7d69: ff           rst  $38
7d6a: ff           rst  $38
7d6b: ff           rst  $38
7d6c: ff           rst  $38
7d6d: ff           rst  $38
7d6e: ff           rst  $38
7d6f: ff           rst  $38
7d70: ff           rst  $38
7d71: ff           rst  $38
7d72: ff           rst  $38
7d73: ff           rst  $38
7d74: ff           rst  $38
7d75: ff           rst  $38
7d76: ff           rst  $38
7d77: ff           rst  $38
7d78: ff           rst  $38
7d79: ff           rst  $38
7d7a: ff           rst  $38
7d7b: ff           rst  $38
7d7c: ff           rst  $38
7d7d: ff           rst  $38
7d7e: ff           rst  $38
7d7f: ff           rst  $38
7d80: ff           rst  $38
7d81: ff           rst  $38
7d82: ff           rst  $38
7d83: ff           rst  $38
7d84: ff           rst  $38
7d85: ff           rst  $38
7d86: ff           rst  $38
7d87: ff           rst  $38
7d88: ff           rst  $38
7d89: ff           rst  $38
7d8a: ff           rst  $38
7d8b: ff           rst  $38
7d8c: ff           rst  $38
7d8d: ff           rst  $38
7d8e: ff           rst  $38
7d8f: ff           rst  $38
7d90: ff           rst  $38
7d91: ff           rst  $38
7d92: ff           rst  $38
7d93: ff           rst  $38
7d94: ff           rst  $38
7d95: ff           rst  $38
7d96: ff           rst  $38
7d97: ff           rst  $38
7d98: ff           rst  $38
7d99: ff           rst  $38
7d9a: ff           rst  $38
7d9b: ff           rst  $38
7d9c: ff           rst  $38
7d9d: ff           rst  $38
7d9e: ff           rst  $38
7d9f: ff           rst  $38
7da0: ff           rst  $38
7da1: ff           rst  $38
7da2: ff           rst  $38
7da3: ff           rst  $38
7da4: ff           rst  $38
7da5: ff           rst  $38
7da6: ff           rst  $38
7da7: ff           rst  $38
7da8: ff           rst  $38
7da9: ff           rst  $38
7daa: ff           rst  $38
7dab: ff           rst  $38
7dac: ff           rst  $38
7dad: ff           rst  $38
7dae: ff           rst  $38
7daf: ff           rst  $38
7db0: ff           rst  $38
7db1: ff           rst  $38
7db2: ff           rst  $38
7db3: ff           rst  $38
7db4: ff           rst  $38
7db5: ff           rst  $38
7db6: ff           rst  $38
7db7: ff           rst  $38
7db8: ff           rst  $38
7db9: ff           rst  $38
7dba: ff           rst  $38
7dbb: ff           rst  $38
7dbc: ff           rst  $38
7dbd: ff           rst  $38
7dbe: ff           rst  $38
7dbf: ff           rst  $38
7dc0: ff           rst  $38
7dc1: ff           rst  $38
7dc2: ff           rst  $38
7dc3: ff           rst  $38
7dc4: ff           rst  $38
7dc5: ff           rst  $38
7dc6: ff           rst  $38
7dc7: ff           rst  $38
7dc8: ff           rst  $38
7dc9: ff           rst  $38
7dca: ff           rst  $38
7dcb: ff           rst  $38
7dcc: ff           rst  $38
7dcd: ff           rst  $38
7dce: ff           rst  $38
7dcf: ff           rst  $38
7dd0: ff           rst  $38
7dd1: ff           rst  $38
7dd2: ff           rst  $38
7dd3: ff           rst  $38
7dd4: ff           rst  $38
7dd5: ff           rst  $38
7dd6: ff           rst  $38
7dd7: ff           rst  $38
7dd8: ff           rst  $38
7dd9: ff           rst  $38
7dda: ff           rst  $38
7ddb: ff           rst  $38
7ddc: ff           rst  $38
7ddd: ff           rst  $38
7dde: ff           rst  $38
7ddf: ff           rst  $38
7de0: ff           rst  $38
7de1: ff           rst  $38
7de2: ff           rst  $38
7de3: ff           rst  $38
7de4: ff           rst  $38
7de5: ff           rst  $38
7de6: ff           rst  $38
7de7: ff           rst  $38
7de8: ff           rst  $38
7de9: ff           rst  $38
7dea: ff           rst  $38
7deb: ff           rst  $38
7dec: ff           rst  $38
7ded: ff           rst  $38
7dee: ff           rst  $38
7def: ff           rst  $38
7df0: ff           rst  $38
7df1: ff           rst  $38
7df2: ff           rst  $38
7df3: ff           rst  $38
7df4: ff           rst  $38
7df5: ff           rst  $38
7df6: ff           rst  $38
7df7: ff           rst  $38
7df8: ff           rst  $38
7df9: ff           rst  $38
7dfa: ff           rst  $38
7dfb: ff           rst  $38
7dfc: ff           rst  $38
7dfd: ff           rst  $38
7dfe: ff           rst  $38
7dff: ff           rst  $38
7e00: ff           rst  $38
7e01: ff           rst  $38
7e02: ff           rst  $38
7e03: ff           rst  $38
7e04: ff           rst  $38
7e05: ff           rst  $38
7e06: ff           rst  $38
7e07: ff           rst  $38
7e08: ff           rst  $38
7e09: ff           rst  $38
7e0a: ff           rst  $38
7e0b: ff           rst  $38
7e0c: ff           rst  $38
7e0d: ff           rst  $38
7e0e: ff           rst  $38
7e0f: ff           rst  $38
7e10: ff           rst  $38
7e11: ff           rst  $38
7e12: ff           rst  $38
7e13: ff           rst  $38
7e14: ff           rst  $38
7e15: ff           rst  $38
7e16: ff           rst  $38
7e17: ff           rst  $38
7e18: ff           rst  $38
7e19: ff           rst  $38
7e1a: ff           rst  $38
7e1b: ff           rst  $38
7e1c: ff           rst  $38
7e1d: ff           rst  $38
7e1e: ff           rst  $38
7e1f: ff           rst  $38
7e20: ff           rst  $38
7e21: ff           rst  $38
7e22: ff           rst  $38
7e23: ff           rst  $38
7e24: ff           rst  $38
7e25: ff           rst  $38
7e26: ff           rst  $38
7e27: ff           rst  $38
7e28: ff           rst  $38
7e29: ff           rst  $38
7e2a: ff           rst  $38
7e2b: ff           rst  $38
7e2c: ff           rst  $38
7e2d: ff           rst  $38
7e2e: ff           rst  $38
7e2f: ff           rst  $38
7e30: ff           rst  $38
7e31: ff           rst  $38
7e32: ff           rst  $38
7e33: ff           rst  $38
7e34: ff           rst  $38
7e35: ff           rst  $38
7e36: ff           rst  $38
7e37: ff           rst  $38
7e38: ff           rst  $38
7e39: ff           rst  $38
7e3a: ff           rst  $38
7e3b: ff           rst  $38
7e3c: ff           rst  $38
7e3d: ff           rst  $38
7e3e: ff           rst  $38
7e3f: ff           rst  $38
7e40: ff           rst  $38
7e41: ff           rst  $38
7e42: ff           rst  $38
7e43: ff           rst  $38
7e44: ff           rst  $38
7e45: ff           rst  $38
7e46: ff           rst  $38
7e47: ff           rst  $38
7e48: ff           rst  $38
7e49: ff           rst  $38
7e4a: ff           rst  $38
7e4b: ff           rst  $38
7e4c: ff           rst  $38
7e4d: ff           rst  $38
7e4e: ff           rst  $38
7e4f: ff           rst  $38
7e50: ff           rst  $38
7e51: ff           rst  $38
7e52: ff           rst  $38
7e53: ff           rst  $38
7e54: ff           rst  $38
7e55: ff           rst  $38
7e56: ff           rst  $38
7e57: ff           rst  $38
7e58: ff           rst  $38
7e59: ff           rst  $38
7e5a: ff           rst  $38
7e5b: ff           rst  $38
7e5c: ff           rst  $38
7e5d: ff           rst  $38
7e5e: ff           rst  $38
7e5f: ff           rst  $38
7e60: ff           rst  $38
7e61: ff           rst  $38
7e62: ff           rst  $38
7e63: ff           rst  $38
7e64: ff           rst  $38
7e65: ff           rst  $38
7e66: ff           rst  $38
7e67: ff           rst  $38
7e68: ff           rst  $38
7e69: ff           rst  $38
7e6a: ff           rst  $38
7e6b: ff           rst  $38
7e6c: ff           rst  $38
7e6d: ff           rst  $38
7e6e: ff           rst  $38
7e6f: ff           rst  $38
7e70: ff           rst  $38
7e71: ff           rst  $38
7e72: ff           rst  $38
7e73: ff           rst  $38
7e74: ff           rst  $38
7e75: ff           rst  $38
7e76: ff           rst  $38
7e77: ff           rst  $38
7e78: ff           rst  $38
7e79: ff           rst  $38
7e7a: ff           rst  $38
7e7b: ff           rst  $38
7e7c: ff           rst  $38
7e7d: ff           rst  $38
7e7e: ff           rst  $38
7e7f: ff           rst  $38
7e80: ff           rst  $38
7e81: ff           rst  $38
7e82: ff           rst  $38
7e83: ff           rst  $38
7e84: ff           rst  $38
7e85: ff           rst  $38
7e86: ff           rst  $38
7e87: ff           rst  $38
7e88: ff           rst  $38
7e89: ff           rst  $38
7e8a: ff           rst  $38
7e8b: ff           rst  $38
7e8c: ff           rst  $38
7e8d: ff           rst  $38
7e8e: ff           rst  $38
7e8f: ff           rst  $38
7e90: ff           rst  $38
7e91: ff           rst  $38
7e92: ff           rst  $38
7e93: ff           rst  $38
7e94: ff           rst  $38
7e95: ff           rst  $38
7e96: ff           rst  $38
7e97: ff           rst  $38
7e98: ff           rst  $38
7e99: ff           rst  $38
7e9a: ff           rst  $38
7e9b: ff           rst  $38
7e9c: ff           rst  $38
7e9d: ff           rst  $38
7e9e: ff           rst  $38
7e9f: ff           rst  $38
7ea0: ff           rst  $38
7ea1: ff           rst  $38
7ea2: ff           rst  $38
7ea3: ff           rst  $38
7ea4: ff           rst  $38
7ea5: ff           rst  $38
7ea6: ff           rst  $38
7ea7: ff           rst  $38
7ea8: ff           rst  $38
7ea9: ff           rst  $38
7eaa: ff           rst  $38
7eab: ff           rst  $38
7eac: ff           rst  $38
7ead: ff           rst  $38
7eae: ff           rst  $38
7eaf: ff           rst  $38
7eb0: ff           rst  $38
7eb1: ff           rst  $38
7eb2: ff           rst  $38
7eb3: ff           rst  $38
7eb4: ff           rst  $38
7eb5: ff           rst  $38
7eb6: ff           rst  $38
7eb7: ff           rst  $38
7eb8: ff           rst  $38
7eb9: ff           rst  $38
7eba: ff           rst  $38
7ebb: ff           rst  $38
7ebc: ff           rst  $38
7ebd: ff           rst  $38
7ebe: ff           rst  $38
7ebf: ff           rst  $38
7ec0: ff           rst  $38
7ec1: ff           rst  $38
7ec2: ff           rst  $38
7ec3: ff           rst  $38
7ec4: ff           rst  $38
7ec5: ff           rst  $38
7ec6: ff           rst  $38
7ec7: ff           rst  $38
7ec8: ff           rst  $38
7ec9: ff           rst  $38
7eca: ff           rst  $38
7ecb: ff           rst  $38
7ecc: ff           rst  $38
7ecd: ff           rst  $38
7ece: ff           rst  $38
7ecf: ff           rst  $38
7ed0: ff           rst  $38
7ed1: ff           rst  $38
7ed2: ff           rst  $38
7ed3: ff           rst  $38
7ed4: ff           rst  $38
7ed5: ff           rst  $38
7ed6: ff           rst  $38
7ed7: ff           rst  $38
7ed8: ff           rst  $38
7ed9: ff           rst  $38
7eda: ff           rst  $38
7edb: ff           rst  $38
7edc: ff           rst  $38
7edd: ff           rst  $38
7ede: ff           rst  $38
7edf: ff           rst  $38
7ee0: ff           rst  $38
7ee1: ff           rst  $38
7ee2: ff           rst  $38
7ee3: ff           rst  $38
7ee4: ff           rst  $38
7ee5: ff           rst  $38
7ee6: ff           rst  $38
7ee7: ff           rst  $38
7ee8: ff           rst  $38
7ee9: ff           rst  $38
7eea: ff           rst  $38
7eeb: ff           rst  $38
7eec: ff           rst  $38
7eed: ff           rst  $38
7eee: ff           rst  $38
7eef: ff           rst  $38
7ef0: ff           rst  $38
7ef1: ff           rst  $38
7ef2: ff           rst  $38
7ef3: ff           rst  $38
7ef4: ff           rst  $38
7ef5: ff           rst  $38
7ef6: ff           rst  $38
7ef7: ff           rst  $38
7ef8: ff           rst  $38
7ef9: ff           rst  $38
7efa: ff           rst  $38
7efb: ff           rst  $38
7efc: ff           rst  $38
7efd: ff           rst  $38
7efe: ff           rst  $38
7eff: ff           rst  $38
7f00: ff           rst  $38
7f01: ff           rst  $38
7f02: ff           rst  $38
7f03: ff           rst  $38
7f04: ff           rst  $38
7f05: ff           rst  $38
7f06: ff           rst  $38
7f07: ff           rst  $38
7f08: ff           rst  $38
7f09: ff           rst  $38
7f0a: ff           rst  $38
7f0b: ff           rst  $38
7f0c: ff           rst  $38
7f0d: ff           rst  $38
7f0e: ff           rst  $38
7f0f: ff           rst  $38
7f10: ff           rst  $38
7f11: ff           rst  $38
7f12: ff           rst  $38
7f13: ff           rst  $38
7f14: ff           rst  $38
7f15: ff           rst  $38
7f16: ff           rst  $38
7f17: ff           rst  $38
7f18: ff           rst  $38
7f19: ff           rst  $38
7f1a: ff           rst  $38
7f1b: ff           rst  $38
7f1c: ff           rst  $38
7f1d: ff           rst  $38
7f1e: ff           rst  $38
7f1f: ff           rst  $38
7f20: ff           rst  $38
7f21: ff           rst  $38
7f22: ff           rst  $38
7f23: ff           rst  $38
7f24: ff           rst  $38
7f25: ff           rst  $38
7f26: ff           rst  $38
7f27: ff           rst  $38
7f28: ff           rst  $38
7f29: ff           rst  $38
7f2a: ff           rst  $38
7f2b: ff           rst  $38
7f2c: ff           rst  $38
7f2d: ff           rst  $38
7f2e: ff           rst  $38
7f2f: ff           rst  $38
7f30: ff           rst  $38
7f31: ff           rst  $38
7f32: ff           rst  $38
7f33: ff           rst  $38
7f34: ff           rst  $38
7f35: ff           rst  $38
7f36: ff           rst  $38
7f37: ff           rst  $38
7f38: ff           rst  $38
7f39: ff           rst  $38
7f3a: ff           rst  $38
7f3b: ff           rst  $38
7f3c: ff           rst  $38
7f3d: ff           rst  $38
7f3e: ff           rst  $38
7f3f: ff           rst  $38
7f40: ff           rst  $38
7f41: ff           rst  $38
7f42: ff           rst  $38
7f43: ff           rst  $38
7f44: ff           rst  $38
7f45: ff           rst  $38
7f46: ff           rst  $38
7f47: ff           rst  $38
7f48: ff           rst  $38
7f49: ff           rst  $38
7f4a: ff           rst  $38
7f4b: ff           rst  $38
7f4c: ff           rst  $38
7f4d: ff           rst  $38
7f4e: ff           rst  $38
7f4f: ff           rst  $38
7f50: ff           rst  $38
7f51: ff           rst  $38
7f52: ff           rst  $38
7f53: ff           rst  $38
7f54: ff           rst  $38
7f55: ff           rst  $38
7f56: ff           rst  $38
7f57: ff           rst  $38
7f58: ff           rst  $38
7f59: ff           rst  $38
7f5a: ff           rst  $38
7f5b: ff           rst  $38
7f5c: ff           rst  $38
7f5d: ff           rst  $38
7f5e: ff           rst  $38
7f5f: ff           rst  $38
7f60: ff           rst  $38
7f61: ff           rst  $38
7f62: ff           rst  $38
7f63: ff           rst  $38
7f64: ff           rst  $38
7f65: ff           rst  $38
7f66: ff           rst  $38
7f67: ff           rst  $38
7f68: ff           rst  $38
7f69: ff           rst  $38
7f6a: ff           rst  $38
7f6b: ff           rst  $38
7f6c: ff           rst  $38
7f6d: ff           rst  $38
7f6e: ff           rst  $38
7f6f: ff           rst  $38
7f70: ff           rst  $38
7f71: ff           rst  $38
7f72: ff           rst  $38
7f73: ff           rst  $38
7f74: ff           rst  $38
7f75: ff           rst  $38
7f76: ff           rst  $38
7f77: ff           rst  $38
7f78: ff           rst  $38
7f79: ff           rst  $38
7f7a: ff           rst  $38
7f7b: ff           rst  $38
7f7c: ff           rst  $38
7f7d: ff           rst  $38
7f7e: ff           rst  $38
7f7f: ff           rst  $38
7f80: ff           rst  $38
7f81: ff           rst  $38
7f82: ff           rst  $38
7f83: ff           rst  $38
7f84: ff           rst  $38
7f85: ff           rst  $38
7f86: ff           rst  $38
7f87: ff           rst  $38
7f88: ff           rst  $38
7f89: ff           rst  $38
7f8a: ff           rst  $38
7f8b: ff           rst  $38
7f8c: ff           rst  $38
7f8d: ff           rst  $38
7f8e: ff           rst  $38
7f8f: ff           rst  $38
7f90: ff           rst  $38
7f91: ff           rst  $38
7f92: ff           rst  $38
7f93: ff           rst  $38
7f94: ff           rst  $38
7f95: ff           rst  $38
7f96: ff           rst  $38
7f97: ff           rst  $38
7f98: ff           rst  $38
7f99: ff           rst  $38
7f9a: ff           rst  $38
7f9b: ff           rst  $38
7f9c: ff           rst  $38
7f9d: ff           rst  $38
7f9e: ff           rst  $38
7f9f: ff           rst  $38
7fa0: ff           rst  $38
7fa1: ff           rst  $38
7fa2: ff           rst  $38
7fa3: ff           rst  $38
7fa4: ff           rst  $38
7fa5: ff           rst  $38
7fa6: ff           rst  $38
7fa7: ff           rst  $38
7fa8: ff           rst  $38
7fa9: ff           rst  $38
7faa: ff           rst  $38
7fab: ff           rst  $38
7fac: ff           rst  $38
7fad: ff           rst  $38
7fae: ff           rst  $38
7faf: ff           rst  $38
7fb0: ff           rst  $38
7fb1: ff           rst  $38
7fb2: ff           rst  $38
7fb3: ff           rst  $38
7fb4: ff           rst  $38
7fb5: ff           rst  $38
7fb6: ff           rst  $38
7fb7: ff           rst  $38
7fb8: ff           rst  $38
7fb9: ff           rst  $38
7fba: ff           rst  $38
7fbb: ff           rst  $38
7fbc: ff           rst  $38
7fbd: ff           rst  $38
7fbe: ff           rst  $38
7fbf: ff           rst  $38
7fc0: ff           rst  $38
7fc1: ff           rst  $38
7fc2: ff           rst  $38
7fc3: ff           rst  $38
7fc4: ff           rst  $38
7fc5: ff           rst  $38
7fc6: ff           rst  $38
7fc7: ff           rst  $38
7fc8: ff           rst  $38
7fc9: ff           rst  $38
7fca: ff           rst  $38
7fcb: ff           rst  $38
7fcc: ff           rst  $38
7fcd: ff           rst  $38
7fce: ff           rst  $38
7fcf: ff           rst  $38
7fd0: ff           rst  $38
7fd1: ff           rst  $38
7fd2: ff           rst  $38
7fd3: ff           rst  $38
7fd4: ff           rst  $38
7fd5: ff           rst  $38
7fd6: ff           rst  $38
7fd7: ff           rst  $38
7fd8: ff           rst  $38
7fd9: ff           rst  $38
7fda: ff           rst  $38
7fdb: ff           rst  $38
7fdc: ff           rst  $38
7fdd: ff           rst  $38
7fde: ff           rst  $38
7fdf: ff           rst  $38
7fe0: ff           rst  $38
7fe1: ff           rst  $38
7fe2: ff           rst  $38
7fe3: ff           rst  $38
7fe4: ff           rst  $38
7fe5: ff           rst  $38
7fe6: ff           rst  $38
7fe7: ff           rst  $38
7fe8: ff           rst  $38
7fe9: ff           rst  $38
7fea: ff           rst  $38
7feb: ff           rst  $38
7fec: ff           rst  $38
7fed: ff           rst  $38
7fee: ff           rst  $38
7fef: ff           rst  $38
7ff0: ff           rst  $38
7ff1: ff           rst  $38
7ff2: ff           rst  $38
7ff3: ff           rst  $38
7ff4: ff           rst  $38
7ff5: ff           rst  $38
7ff6: ff           rst  $38
7ff7: ff           rst  $38
7ff8: ff           rst  $38
7ff9: ff           rst  $38
7ffa: ff           rst  $38
7ffb: ff           rst  $38
7ffc: ff           rst  $38
7ffd: ff           rst  $38
7ffe: ff           rst  $38
7fff: ff           rst  $38
