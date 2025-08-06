
swap.o:     elf64-x86-64 dosya biçemi
swap.o
mimari: i386:x86-64, seçenekler 0x00000011:
HAS_RELOC, HAS_SYMS
başlangıç adresi 0x0000000000000000

Bölümler:
Idx Name          Size      VMA               LMA               File off  Algn
  0 .text         0000002a  0000000000000000  0000000000000000  00000040  2**4
                  CONTENTS, ALLOC, LOAD, RELOC, READONLY, CODE
  1 .data         00000000  0000000000000000  0000000000000000  0000006a  2**0
                  CONTENTS, ALLOC, LOAD, DATA
  2 .bss          00000008  0000000000000000  0000000000000000  00000070  2**3
                  ALLOC
  3 .data.rel     00000008  0000000000000000  0000000000000000  00000070  2**3
                  CONTENTS, ALLOC, LOAD, RELOC, DATA
  4 .comment      0000002c  0000000000000000  0000000000000000  00000078  2**0
                  CONTENTS, READONLY
  5 .note.GNU-stack 00000000  0000000000000000  0000000000000000  000000a4  2**0
                  CONTENTS, READONLY
  6 .note.gnu.property 00000020  0000000000000000  0000000000000000  000000a8  2**3
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  7 .eh_frame     00000030  0000000000000000  0000000000000000  000000c8  2**3
                  CONTENTS, ALLOC, LOAD, RELOC, READONLY, DATA
SYMBOL TABLE:
0000000000000000 l    df *ABS*	0000000000000000 swap.c
0000000000000000 l    d  .text	0000000000000000 .text
0000000000000000 g     F .text	000000000000002a swap
0000000000000000         *UND*	0000000000000000 buf
0000000000000000 g     O .bss	0000000000000008 bufp1
0000000000000000 g     O .data.rel	0000000000000008 bufp0



Disassembly of section .text:

0000000000000000 <swap>:
   0:	f3 0f 1e fa          	endbr64 
   4:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # b <swap+0xb>
			7: R_X86_64_PC32	buf
   b:	8b 0d 00 00 00 00    	mov    0x0(%rip),%ecx        # 11 <swap+0x11>
			d: R_X86_64_PC32	buf
  11:	48 89 05 00 00 00 00 	mov    %rax,0x0(%rip)        # 18 <swap+0x18>
			14: R_X86_64_PC32	bufp1-0x4
  18:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # 1f <swap+0x1f>
			1b: R_X86_64_PC32	bufp0-0x4
  1f:	8b 10                	mov    (%rax),%edx
  21:	89 08                	mov    %ecx,(%rax)
  23:	89 15 00 00 00 00    	mov    %edx,0x0(%rip)        # 29 <swap+0x29>
			25: R_X86_64_PC32	buf
  29:	c3                   	ret    
