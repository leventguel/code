
relo3prob.o:     elf64-x86-64 dosya biçemi


Disassembly of section .text:

0000000000000000 <relo3>:
   0:	f3 0f 1e fa          	endbr64 
   4:	83 ff 68             	cmp    $0x68,%edi
   7:	7f 27                	jg     30 <relo3+0x30>
   9:	8d 47 03             	lea    0x3(%rdi),%eax
   c:	83 ff 66             	cmp    $0x66,%edi
   f:	7f 14                	jg     25 <relo3+0x25>
  11:	b8 64 00 00 00       	mov    $0x64,%eax
  16:	83 ff 64             	cmp    $0x64,%edi
  19:	74 0a                	je     25 <relo3+0x25>
  1b:	83 ff 65             	cmp    $0x65,%edi
  1e:	75 1a                	jne    3a <relo3+0x3a>
  20:	b8 66 00 00 00       	mov    $0x66,%eax
  25:	c3                   	ret    
  26:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  2d:	00 00 00 
  30:	b8 6e 00 00 00       	mov    $0x6e,%eax
  35:	83 ff 69             	cmp    $0x69,%edi
  38:	74 eb                	je     25 <relo3+0x25>
  3a:	8d 47 06             	lea    0x6(%rdi),%eax
  3d:	c3                   	ret    
