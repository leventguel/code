
eg-dis:     elf32-i386 dosya biçemi


Disassembly of section .init:

00001000 <_init>:
    1000:	f3 0f 1e fb          	endbr32 
    1004:	53                   	push   %ebx
    1005:	83 ec 08             	sub    $0x8,%esp
    1008:	e8 e3 00 00 00       	call   10f0 <__x86.get_pc_thunk.bx>
    100d:	81 c3 cb 2f 00 00    	add    $0x2fcb,%ebx
    1013:	8b 83 1c 00 00 00    	mov    0x1c(%ebx),%eax
    1019:	85 c0                	test   %eax,%eax
    101b:	74 02                	je     101f <_init+0x1f>
    101d:	ff d0                	call   *%eax
    101f:	83 c4 08             	add    $0x8,%esp
    1022:	5b                   	pop    %ebx
    1023:	c3                   	ret    

Disassembly of section .plt:

00001030 <__libc_start_main@plt-0x10>:
    1030:	ff b3 04 00 00 00    	push   0x4(%ebx)
    1036:	ff a3 08 00 00 00    	jmp    *0x8(%ebx)
    103c:	00 00                	add    %al,(%eax)
	...

00001040 <__libc_start_main@plt>:
    1040:	ff a3 0c 00 00 00    	jmp    *0xc(%ebx)
    1046:	68 00 00 00 00       	push   $0x0
    104b:	e9 e0 ff ff ff       	jmp    1030 <_init+0x30>

00001050 <__stack_chk_fail@plt>:
    1050:	ff a3 10 00 00 00    	jmp    *0x10(%ebx)
    1056:	68 08 00 00 00       	push   $0x8
    105b:	e9 d0 ff ff ff       	jmp    1030 <_init+0x30>

Disassembly of section .plt.got:

00001060 <__cxa_finalize@plt>:
    1060:	ff a3 18 00 00 00    	jmp    *0x18(%ebx)
    1066:	66 90                	xchg   %ax,%ax

Disassembly of section .text:

00001070 <main>:
    1070:	8d 4c 24 04          	lea    0x4(%esp),%ecx
    1074:	83 e4 f0             	and    $0xfffffff0,%esp
    1077:	ff 71 fc             	push   -0x4(%ecx)
    107a:	55                   	push   %ebp
    107b:	89 e5                	mov    %esp,%ebp
    107d:	51                   	push   %ecx
    107e:	83 ec 34             	sub    $0x34,%esp
    1081:	65 a1 14 00 00 00    	mov    %gs:0x14,%eax
    1087:	89 45 f4             	mov    %eax,-0xc(%ebp)
    108a:	31 c0                	xor    %eax,%eax
    108c:	8d 45 cc             	lea    -0x34(%ebp),%eax
    108f:	6a 07                	push   $0x7
    1091:	6a 05                	push   $0x5
    1093:	50                   	push   %eax
    1094:	e8 57 01 00 00       	call   11f0 <proca>
    1099:	83 c4 0c             	add    $0xc,%esp
    109c:	8b 55 f4             	mov    -0xc(%ebp),%edx
    109f:	65 2b 15 14 00 00 00 	sub    %gs:0x14,%edx
    10a6:	75 08                	jne    10b0 <main+0x40>
    10a8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
    10ab:	c9                   	leave  
    10ac:	8d 61 fc             	lea    -0x4(%ecx),%esp
    10af:	c3                   	ret    
    10b0:	e8 5b 01 00 00       	call   1210 <__stack_chk_fail_local>
    10b5:	66 90                	xchg   %ax,%ax
    10b7:	66 90                	xchg   %ax,%ax
    10b9:	66 90                	xchg   %ax,%ax
    10bb:	66 90                	xchg   %ax,%ax
    10bd:	66 90                	xchg   %ax,%ax
    10bf:	90                   	nop

000010c0 <_start>:
    10c0:	f3 0f 1e fb          	endbr32 
    10c4:	31 ed                	xor    %ebp,%ebp
    10c6:	5e                   	pop    %esi
    10c7:	89 e1                	mov    %esp,%ecx
    10c9:	83 e4 f0             	and    $0xfffffff0,%esp
    10cc:	50                   	push   %eax
    10cd:	54                   	push   %esp
    10ce:	52                   	push   %edx
    10cf:	e8 18 00 00 00       	call   10ec <_start+0x2c>
    10d4:	81 c3 04 2f 00 00    	add    $0x2f04,%ebx
    10da:	6a 00                	push   $0x0
    10dc:	6a 00                	push   $0x0
    10de:	51                   	push   %ecx
    10df:	56                   	push   %esi
    10e0:	ff b3 20 00 00 00    	push   0x20(%ebx)
    10e6:	e8 55 ff ff ff       	call   1040 <__libc_start_main@plt>
    10eb:	f4                   	hlt    
    10ec:	8b 1c 24             	mov    (%esp),%ebx
    10ef:	c3                   	ret    

000010f0 <__x86.get_pc_thunk.bx>:
    10f0:	8b 1c 24             	mov    (%esp),%ebx
    10f3:	c3                   	ret    
    10f4:	66 90                	xchg   %ax,%ax
    10f6:	66 90                	xchg   %ax,%ax
    10f8:	66 90                	xchg   %ax,%ax
    10fa:	66 90                	xchg   %ax,%ax
    10fc:	66 90                	xchg   %ax,%ax
    10fe:	66 90                	xchg   %ax,%ax

00001100 <deregister_tm_clones>:
    1100:	e8 e4 00 00 00       	call   11e9 <__x86.get_pc_thunk.dx>
    1105:	81 c2 d3 2e 00 00    	add    $0x2ed3,%edx
    110b:	8d 8a 30 00 00 00    	lea    0x30(%edx),%ecx
    1111:	8d 82 30 00 00 00    	lea    0x30(%edx),%eax
    1117:	39 c8                	cmp    %ecx,%eax
    1119:	74 1d                	je     1138 <deregister_tm_clones+0x38>
    111b:	8b 82 14 00 00 00    	mov    0x14(%edx),%eax
    1121:	85 c0                	test   %eax,%eax
    1123:	74 13                	je     1138 <deregister_tm_clones+0x38>
    1125:	55                   	push   %ebp
    1126:	89 e5                	mov    %esp,%ebp
    1128:	83 ec 14             	sub    $0x14,%esp
    112b:	51                   	push   %ecx
    112c:	ff d0                	call   *%eax
    112e:	83 c4 10             	add    $0x10,%esp
    1131:	c9                   	leave  
    1132:	c3                   	ret    
    1133:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    1137:	90                   	nop
    1138:	c3                   	ret    
    1139:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00001140 <register_tm_clones>:
    1140:	e8 a4 00 00 00       	call   11e9 <__x86.get_pc_thunk.dx>
    1145:	81 c2 93 2e 00 00    	add    $0x2e93,%edx
    114b:	55                   	push   %ebp
    114c:	89 e5                	mov    %esp,%ebp
    114e:	53                   	push   %ebx
    114f:	8d 8a 30 00 00 00    	lea    0x30(%edx),%ecx
    1155:	8d 82 30 00 00 00    	lea    0x30(%edx),%eax
    115b:	83 ec 04             	sub    $0x4,%esp
    115e:	29 c8                	sub    %ecx,%eax
    1160:	89 c3                	mov    %eax,%ebx
    1162:	c1 e8 1f             	shr    $0x1f,%eax
    1165:	c1 fb 02             	sar    $0x2,%ebx
    1168:	01 d8                	add    %ebx,%eax
    116a:	d1 f8                	sar    %eax
    116c:	74 14                	je     1182 <register_tm_clones+0x42>
    116e:	8b 92 24 00 00 00    	mov    0x24(%edx),%edx
    1174:	85 d2                	test   %edx,%edx
    1176:	74 0a                	je     1182 <register_tm_clones+0x42>
    1178:	83 ec 08             	sub    $0x8,%esp
    117b:	50                   	push   %eax
    117c:	51                   	push   %ecx
    117d:	ff d2                	call   *%edx
    117f:	83 c4 10             	add    $0x10,%esp
    1182:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    1185:	c9                   	leave  
    1186:	c3                   	ret    
    1187:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    118e:	66 90                	xchg   %ax,%ax

00001190 <__do_global_dtors_aux>:
    1190:	f3 0f 1e fb          	endbr32 
    1194:	55                   	push   %ebp
    1195:	89 e5                	mov    %esp,%ebp
    1197:	53                   	push   %ebx
    1198:	e8 53 ff ff ff       	call   10f0 <__x86.get_pc_thunk.bx>
    119d:	81 c3 3b 2e 00 00    	add    $0x2e3b,%ebx
    11a3:	83 ec 04             	sub    $0x4,%esp
    11a6:	80 bb 30 00 00 00 00 	cmpb   $0x0,0x30(%ebx)
    11ad:	75 27                	jne    11d6 <__do_global_dtors_aux+0x46>
    11af:	8b 83 18 00 00 00    	mov    0x18(%ebx),%eax
    11b5:	85 c0                	test   %eax,%eax
    11b7:	74 11                	je     11ca <__do_global_dtors_aux+0x3a>
    11b9:	83 ec 0c             	sub    $0xc,%esp
    11bc:	ff b3 2c 00 00 00    	push   0x2c(%ebx)
    11c2:	e8 99 fe ff ff       	call   1060 <__cxa_finalize@plt>
    11c7:	83 c4 10             	add    $0x10,%esp
    11ca:	e8 31 ff ff ff       	call   1100 <deregister_tm_clones>
    11cf:	c6 83 30 00 00 00 01 	movb   $0x1,0x30(%ebx)
    11d6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    11d9:	c9                   	leave  
    11da:	c3                   	ret    
    11db:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    11df:	90                   	nop

000011e0 <frame_dummy>:
    11e0:	f3 0f 1e fb          	endbr32 
    11e4:	e9 57 ff ff ff       	jmp    1140 <register_tm_clones>

000011e9 <__x86.get_pc_thunk.dx>:
    11e9:	8b 14 24             	mov    (%esp),%edx
    11ec:	c3                   	ret    
    11ed:	66 90                	xchg   %ax,%ax
    11ef:	90                   	nop

000011f0 <proca>:
    11f0:	8b 44 24 04          	mov    0x4(%esp),%eax
    11f4:	c7 40 44 00 00 00 00 	movl   $0x0,0x44(%eax)
    11fb:	8b 40 20             	mov    0x20(%eax),%eax
    11fe:	c3                   	ret    
    11ff:	90                   	nop

00001200 <procb>:
    1200:	8b 44 24 04          	mov    0x4(%esp),%eax
    1204:	c7 40 1c 00 00 00 00 	movl   $0x0,0x1c(%eax)
    120b:	8b 40 18             	mov    0x18(%eax),%eax
    120e:	c3                   	ret    
    120f:	90                   	nop

00001210 <__stack_chk_fail_local>:
    1210:	f3 0f 1e fb          	endbr32 
    1214:	53                   	push   %ebx
    1215:	e8 d6 fe ff ff       	call   10f0 <__x86.get_pc_thunk.bx>
    121a:	81 c3 be 2d 00 00    	add    $0x2dbe,%ebx
    1220:	83 ec 08             	sub    $0x8,%esp
    1223:	e8 28 fe ff ff       	call   1050 <__stack_chk_fail@plt>

Disassembly of section .fini:

00001228 <_fini>:
    1228:	f3 0f 1e fb          	endbr32 
    122c:	53                   	push   %ebx
    122d:	83 ec 08             	sub    $0x8,%esp
    1230:	e8 bb fe ff ff       	call   10f0 <__x86.get_pc_thunk.bx>
    1235:	81 c3 a3 2d 00 00    	add    $0x2da3,%ebx
    123b:	83 c4 08             	add    $0x8,%esp
    123e:	5b                   	pop    %ebx
    123f:	c3                   	ret    
