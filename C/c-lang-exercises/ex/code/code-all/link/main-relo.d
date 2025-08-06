
main.o:     elf64-x86-64 dosya biçemi
main.o
mimari: i386:x86-64, seçenekler 0x00000011:
HAS_RELOC, HAS_SYMS
başlangıç adresi 0x0000000000000000

Bölümler:
Idx Name          Size      VMA               LMA               File off  Algn
  0 .text         00000000  0000000000000000  0000000000000000  00000040  2**0
                  CONTENTS, ALLOC, LOAD, READONLY, CODE
  1 .data         00000008  0000000000000000  0000000000000000  00000040  2**3
                  CONTENTS, ALLOC, LOAD, DATA
  2 .bss          00000000  0000000000000000  0000000000000000  00000048  2**0
                  ALLOC
  3 .text.startup 00000016  0000000000000000  0000000000000000  00000050  2**4
                  CONTENTS, ALLOC, LOAD, RELOC, READONLY, CODE
  4 .comment      0000002c  0000000000000000  0000000000000000  00000066  2**0
                  CONTENTS, READONLY
  5 .note.GNU-stack 00000000  0000000000000000  0000000000000000  00000092  2**0
                  CONTENTS, READONLY
  6 .note.gnu.property 00000020  0000000000000000  0000000000000000  00000098  2**3
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  7 .eh_frame     00000030  0000000000000000  0000000000000000  000000b8  2**3
                  CONTENTS, ALLOC, LOAD, RELOC, READONLY, DATA
SYMBOL TABLE:
0000000000000000 l    df *ABS*	0000000000000000 main.c
0000000000000000 l    d  .text.startup	0000000000000000 .text.startup
0000000000000000 g     F .text.startup	0000000000000016 main
0000000000000000         *UND*	0000000000000000 swap
0000000000000000 g     O .data	0000000000000008 buf



Disassembly of section .text.startup:

0000000000000000 <main>:
   0:	f3 0f 1e fa          	endbr64 
   4:	48 83 ec 08          	sub    $0x8,%rsp
   8:	31 c0                	xor    %eax,%eax
   a:	e8 00 00 00 00       	call   f <main+0xf>
			b: R_X86_64_PLT32	swap-0x4
   f:	31 c0                	xor    %eax,%eax
  11:	48 83 c4 08          	add    $0x8,%rsp
  15:	c3                   	ret    
