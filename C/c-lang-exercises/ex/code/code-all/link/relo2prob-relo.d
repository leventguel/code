
relo2prob.o:     elf64-x86-64 dosya biçemi


Disassembly of section .text:

0000000000000000 <p2>:
   0:	f3 0f 1e fa          	endbr64 
   4:	c3                   	ret    
   5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
   c:	00 00 00 00 

0000000000000010 <p1>:
  10:	f3 0f 1e fa          	endbr64 
  14:	e9 00 00 00 00       	jmp    19 <p1+0x9>
