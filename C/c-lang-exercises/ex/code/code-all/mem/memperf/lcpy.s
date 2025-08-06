	.file	"lcpy.c"
	.text
	.p2align 4
	.globl	cpy_lsopt
	.type	cpy_lsopt, @function
cpy_lsopt:
.LFB63:
	.cfi_startproc
	subl	$12, %esp
	.cfi_def_cfa_offset 16
	movl	16(%esp), %eax
	fildl	20(%esp)
	faddl	(%eax)
	fnstcw	6(%esp)
	fildl	24(%esp)
	movzwl	6(%esp), %eax
	faddp	%st, %st(1)
	fildl	28(%esp)
	orb	$12, %ah
	movw	%ax, 4(%esp)
	faddp	%st, %st(1)
	fldcw	4(%esp)
	fistpl	(%esp)
	fldcw	6(%esp)
	movl	(%esp), %eax
	addl	$12, %esp
	.cfi_def_cfa_offset 4
	ret
	.cfi_endproc
.LFE63:
	.size	cpy_lsopt, .-cpy_lsopt
	.p2align 4
	.globl	cpy_vsopt
	.type	cpy_vsopt, @function
cpy_vsopt:
.LFB72:
	.cfi_startproc
	subl	$12, %esp
	.cfi_def_cfa_offset 16
	movl	16(%esp), %eax
	fildl	20(%esp)
	faddl	(%eax)
	fnstcw	6(%esp)
	fildl	24(%esp)
	movzwl	6(%esp), %eax
	faddp	%st, %st(1)
	fildl	28(%esp)
	orb	$12, %ah
	movw	%ax, 4(%esp)
	faddp	%st, %st(1)
	fldcw	4(%esp)
	fistpl	(%esp)
	fldcw	6(%esp)
	movl	(%esp), %eax
	addl	$12, %esp
	.cfi_def_cfa_offset 4
	ret
	.cfi_endproc
.LFE72:
	.size	cpy_vsopt, .-cpy_vsopt
	.p2align 4
	.globl	cpy_lcopt
	.type	cpy_lcopt, @function
cpy_lcopt:
.LFB65:
	.cfi_startproc
	subl	$12, %esp
	.cfi_def_cfa_offset 16
	movl	16(%esp), %eax
	fildl	24(%esp)
	faddl	(%eax)
	movl	20(%esp), %eax
	fildl	28(%esp)
	faddp	%st, %st(1)
	fildl	32(%esp)
	faddp	%st, %st(1)
	faddl	(%eax)
	fnstcw	6(%esp)
	movzwl	6(%esp), %eax
	orb	$12, %ah
	movw	%ax, 4(%esp)
	fldcw	4(%esp)
	fistpl	(%esp)
	fldcw	6(%esp)
	movl	(%esp), %eax
	addl	$12, %esp
	.cfi_def_cfa_offset 4
	ret
	.cfi_endproc
.LFE65:
	.size	cpy_lcopt, .-cpy_lcopt
	.p2align 4
	.globl	cpy_csopt
	.type	cpy_csopt, @function
cpy_csopt:
.LFB74:
	.cfi_startproc
	subl	$12, %esp
	.cfi_def_cfa_offset 16
	movl	16(%esp), %eax
	fildl	24(%esp)
	faddl	(%eax)
	movl	20(%esp), %eax
	fildl	28(%esp)
	faddp	%st, %st(1)
	fildl	32(%esp)
	faddp	%st, %st(1)
	faddl	(%eax)
	fnstcw	6(%esp)
	movzwl	6(%esp), %eax
	orb	$12, %ah
	movw	%ax, 4(%esp)
	fldcw	4(%esp)
	fistpl	(%esp)
	fldcw	6(%esp)
	movl	(%esp), %eax
	addl	$12, %esp
	.cfi_def_cfa_offset 4
	ret
	.cfi_endproc
.LFE74:
	.size	cpy_csopt, .-cpy_csopt
	.p2align 4
	.globl	getcpufrequency
	.type	getcpufrequency, @function
getcpufrequency:
.LFB67:
	.cfi_startproc
	fld1
	ret
	.cfi_endproc
.LFE67:
	.size	getcpufrequency, .-getcpufrequency
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	".out"
.LC2:
	.string	"f"
.LC3:
	.string	"wb"
.LC4:
	.string	"Can't open %s\n"
.LC5:
	.string	"Couldn't output temp data"
	.text
	.p2align 4
	.globl	memop
	.type	memop, @function
memop:
.LFB68:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	pushl	%edi
	.cfi_def_cfa_offset 12
	.cfi_offset 7, -12
	pushl	%esi
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushl	%ebx
	.cfi_def_cfa_offset 20
	.cfi_offset 3, -20
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	subl	$4104, %esp
	.cfi_def_cfa_offset 4124
	movl	%gs:20, %eax
	movl	%eax, 4088(%esp)
	xorl	%eax, %eax
	movl	4124(%esp), %edi
	movl	4(%edi), %ebp
	leal	0(,%ebp,8), %esi
	pushl	%esi
	.cfi_def_cfa_offset 4128
	call	malloc@PLT
	movl	%eax, 32(%esp)
	leal	8192(%esi), %eax
	movl	%eax, (%esp)
	call	malloc@PLT
	movl	%eax, 44(%esp)
	movl	32(%esp), %ecx
	addl	$16, %esp
	.cfi_def_cfa_offset 4112
	addl	%ecx, %esi
	testl	%ebp, %ebp
	jle	.L16
	movl	%eax, %edx
	fld1
	movl	%ecx, %eax
	.p2align 4,,10
	.p2align 3
.L15:
	fstl	(%eax)
	addl	$8, %eax
	addl	$8, %edx
	fstl	-8(%edx)
	cmpl	%eax, %esi
	jne	.L15
	fstp	%st(0)
.L16:
	movl	strdr@GOTOFF(%ebx), %eax
	movl	%eax, 20(%esp)
	cmpl	$-1, %eax
	je	.L14
	movl	$1, 32(%esp)
	movl	$0, 8(%esp)
	movl	$0, 56(%esp)
	movl	$0, 44(%esp)
	movl	$0, 36(%esp)
	movl	$0, 40(%esp)
	.p2align 4,,10
	.p2align 3
.L13:
	movl	32(%esp), %eax
	subl	$1, %eax
	cmpl	%eax, (%edi)
	jle	.L14
	fildl	20(%esp)
	movl	32(%esp), %eax
	fstl	48(%esp)
	fstpl	64(%esp,%eax,8)
	call	barrier@PLT
	call	barrier@PLT
	movl	8(%edi), %esi
	cmpl	4(%edi), %esi
	jg	.L19
	leal	224(%esp), %eax
	movl	%eax, 12(%esp)
	.p2align 4,,10
	.p2align 3
.L42:
	leal	0(,%esi,8), %eax
	movl	%eax, 24(%esp)
	fildl	24(%esp)
	movl	12(%esp), %eax
	fstpl	(%eax)
	call	barrier@PLT
	movl	12(%edi), %ebp
	cmpl	$1, %ebp
	jle	.L20
	cmpl	$127, %esi
	jg	.L21
	sall	$4, %ebp
.L22:
	leal	-65536(%esi), %eax
	cmpl	$196608, %eax
	ja	.L97
	movl	$4, %ebp
.L20:
	testl	%esi, %esi
	jle	.L32
.L24:
	movl	16(%esp), %ecx
	movl	28(%esp), %edx
	fld1
	movl	%ecx, %eax
	leal	(%ecx,%esi,8), %ecx
	.p2align 4,,10
	.p2align 3
.L31:
	fld	%st(0)
	fldl	(%eax)
	addl	$8, %eax
	addl	$8, %edx
	fadd	%st(1), %st
	fstpl	-8(%eax)
	faddl	-8(%edx)
	fstpl	-8(%edx)
	cmpl	%eax, %ecx
	jne	.L31
	fstp	%st(0)
.L32:
	call	barrier@PLT
	movl	20(%edi), %eax
	cmpl	$2, %eax
	je	.L25
	jg	.L26
	testl	%eax, %eax
	je	.L27
	cmpl	$1, %eax
	jne	.L29
	movl	28(%edi), %eax
	cmpl	$1, %eax
	je	.L36
	pushl	%ebp
	.cfi_def_cfa_offset 4116
	pushl	%esi
	.cfi_def_cfa_offset 4120
	pushl	28(%esp)
	.cfi_def_cfa_offset 4124
	pushl	28(%esp)
	.cfi_def_cfa_offset 4128
	call	cpy_vs1@PLT
	movl	%eax, 24(%esp)
	pushl	%ebp
	.cfi_def_cfa_offset 4132
	pushl	%esi
	.cfi_def_cfa_offset 4136
	pushl	44(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_vs2@PLT
	movl	%eax, 88(%esp)
	addl	$32, %esp
	.cfi_def_cfa_offset 4112
	pushl	%ebp
	.cfi_def_cfa_offset 4116
	pushl	%esi
	.cfi_def_cfa_offset 4120
	pushl	28(%esp)
	.cfi_def_cfa_offset 4124
	pushl	28(%esp)
	.cfi_def_cfa_offset 4128
	call	cpy_vs4@PLT
	movl	%eax, 60(%esp)
	pushl	%ebp
	.cfi_def_cfa_offset 4132
	pushl	%esi
	.cfi_def_cfa_offset 4136
	pushl	44(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_vs8@PLT
.L96:
	movl	%eax, 72(%esp)
	movl	28(%edi), %eax
	addl	$32, %esp
	.cfi_def_cfa_offset 4112
	testl	%eax, %eax
	jne	.L36
.L41:
	movl	40(%esp), %ecx
	movl	44(%esp), %eax
	cmpl	%eax, %ecx
	cmovle	%ecx, %eax
	movl	56(%esp), %ecx
	cmpl	%ecx, %eax
	cmovg	%ecx, %eax
	movl	8(%esp), %ecx
	cmpl	%eax, %ecx
	cmovle	%ecx, %eax
	movl	%eax, 8(%esp)
	.p2align 4,,10
	.p2align 3
.L40:
	movl	20(%esp), %ecx
	movl	%esi, %eax
	addl	%esi, %esi
	cltd
	idivl	%ecx
	imull	%ecx, %eax
	movl	32(%esp), %ecx
	imull	%ebp, %eax
	sall	$3, %eax
	movl	%eax, 24(%esp)
	movl	8(%esp), %eax
	fildl	24(%esp)
	subl	$4, %eax
	movl	%eax, 24(%esp)
	fildl	24(%esp)
	fdivl	tic@GOTOFF(%ebx)
	movl	12(%esp), %eax
	fdivrp	%st, %st(1)
	fstpl	(%eax,%ecx,8)
	addl	$160, %eax
	movl	%eax, 12(%esp)
	cmpl	%esi, 4(%edi)
	jge	.L42
.L19:
	addl	$1, 32(%esp)
	movl	32(%esp), %eax
	movl	-4+strdr@GOTOFF(%ebx,%eax,4), %eax
	movl	%eax, 20(%esp)
	cmpl	$-1, %eax
	jne	.L13
.L14:
	movzbl	20(%edi), %eax
	movl	$116, %esi
	movl	$3173678, 3906(%esp)
	leal	3916(%esp), %ebp
	movw	%si, 3920(%esp)
	leal	3906(%esp), %esi
	subl	$4, %esp
	.cfi_def_cfa_offset 4116
	movl	$1918986339, 3920(%esp)
	addl	$48, %eax
	movb	%al, 3912(%esp)
	pushl	$75
	.cfi_def_cfa_offset 4120
	pushl	%esi
	.cfi_def_cfa_offset 4124
	leal	3933(%esp), %eax
	pushl	%eax
	.cfi_def_cfa_offset 4128
	call	__stpcpy_chk@PLT
	movzbl	16(%edi), %ecx
	movl	$3174446, 3922(%esp)
	leal	48(%ecx), %edx
	movb	%dl, 3924(%esp)
	movl	%ebp, %edx
	addl	$12, %esp
	.cfi_def_cfa_offset 4116
	subl	%eax, %edx
	addl	$80, %edx
	pushl	%edx
	.cfi_def_cfa_offset 4120
	pushl	%esi
	.cfi_def_cfa_offset 4124
	pushl	%eax
	.cfi_def_cfa_offset 4128
	call	__stpcpy_chk@PLT
	movl	%ebp, 24(%esp)
	subl	%eax, %ebp
	movl	%eax, %edx
	leal	80(%ebp), %eax
	addl	$76, %ebp
	pushl	%eax
	.cfi_def_cfa_offset 4132
	leal	.LC1@GOTOFF(%ebx), %eax
	pushl	$5
	.cfi_def_cfa_offset 4136
	pushl	%eax
	.cfi_def_cfa_offset 4140
	pushl	%edx
	.cfi_def_cfa_offset 4144
	movl	%edx, 44(%esp)
	call	__memcpy_chk@PLT
	movzbl	32(%edi), %eax
	movl	$3174958, 3938(%esp)
	addl	$48, %eax
	movb	%al, 3940(%esp)
	addl	$28, %esp
	.cfi_def_cfa_offset 4116
	pushl	%ebp
	.cfi_def_cfa_offset 4120
	movl	$12334, %ebp
	pushl	%esi
	.cfi_def_cfa_offset 4124
	movl	24(%esp), %edx
	leal	4(%edx), %eax
	pushl	%eax
	.cfi_def_cfa_offset 4128
	call	__stpcpy_chk@PLT
	movl	24(%edi), %edi
	movw	%bp, 3922(%esp)
	movb	$0, 3924(%esp)
	leal	49(%edi), %edx
	movb	%dl, 3923(%esp)
	movl	24(%esp), %edx
	addl	$12, %esp
	.cfi_def_cfa_offset 4116
	subl	%eax, %edx
	addl	$80, %edx
	pushl	%edx
	.cfi_def_cfa_offset 4120
	pushl	%esi
	.cfi_def_cfa_offset 4124
	pushl	%eax
	.cfi_def_cfa_offset 4128
	call	__stpcpy_chk@PLT
	pushl	$80
	.cfi_def_cfa_offset 4132
	movl	28(%esp), %esi
	movl	%eax, %edx
	movl	%eax, %ebp
	subl	%esi, %edx
	leal	1(%edx), %eax
	movl	%edx, 32(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 4136
	movl	%esi, 32(%esp)
	pushl	%esi
	.cfi_def_cfa_offset 4140
	leal	4024(%esp), %esi
	pushl	%esi
	.cfi_def_cfa_offset 4144
	call	__memcpy_chk@PLT
	movl	40(%esp), %eax
	addl	$32, %esp
	.cfi_def_cfa_offset 4112
	subl	%ebp, %eax
	addl	$80, %eax
	pushl	%eax
	.cfi_def_cfa_offset 4116
	leal	.LC2@GOTOFF(%ebx), %eax
	pushl	$2
	.cfi_def_cfa_offset 4120
	pushl	%eax
	.cfi_def_cfa_offset 4124
	movl	24(%esp), %edx
	addl	%esi, %edx
	pushl	%edx
	.cfi_def_cfa_offset 4128
	call	__memcpy_chk@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 4112
	testl	%edi, %edi
	jne	.L98
.L18:
	subl	$8, %esp
	.cfi_def_cfa_offset 4120
	leal	.LC3@GOTOFF(%ebx), %eax
	pushl	%eax
	.cfi_def_cfa_offset 4124
	pushl	%esi
	.cfi_def_cfa_offset 4128
	call	fopen@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 4112
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L99
	pushl	%eax
	.cfi_def_cfa_offset 4116
	pushl	$480
	.cfi_def_cfa_offset 4120
	pushl	$8
	.cfi_def_cfa_offset 4124
	leal	76(%esp), %eax
	pushl	%eax
	.cfi_def_cfa_offset 4128
	call	fwrite@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 4112
	cmpl	$480, %eax
	je	.L45
	subl	$12, %esp
	.cfi_def_cfa_offset 4124
	leal	.LC5@GOTOFF(%ebx), %eax
	pushl	%eax
	.cfi_def_cfa_offset 4128
	call	puts@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 4112
.L45:
	subl	$12, %esp
	.cfi_def_cfa_offset 4124
	pushl	%edi
	.cfi_def_cfa_offset 4128
	call	fclose@PLT
	popl	%eax
	.cfi_def_cfa_offset 4124
	pushl	28(%esp)
	.cfi_def_cfa_offset 4128
	call	free@PLT
	popl	%edx
	.cfi_def_cfa_offset 4124
	pushl	40(%esp)
	.cfi_def_cfa_offset 4128
	call	free@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 4112
	movl	4076(%esp), %eax
	subl	%gs:20, %eax
	jne	.L100
	addl	$4092, %esp
	.cfi_remember_state
	.cfi_def_cfa_offset 20
	xorl	%eax, %eax
	popl	%ebx
	.cfi_restore 3
	.cfi_def_cfa_offset 16
	popl	%esi
	.cfi_restore 6
	.cfi_def_cfa_offset 12
	popl	%edi
	.cfi_restore 7
	.cfi_def_cfa_offset 8
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa_offset 4
	ret
	.p2align 4,,10
	.p2align 3
.L26:
	.cfi_restore_state
	cmpl	$3, %eax
	jne	.L29
	movl	28(%edi), %eax
	cmpl	$1, %eax
	je	.L38
	subl	$12, %esp
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_cs1@PLT
	movl	%eax, 40(%esp)
	addl	$20, %esp
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_cs2@PLT
	movl	%eax, 88(%esp)
	addl	$20, %esp
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_cs4@PLT
	movl	%eax, 76(%esp)
	addl	$20, %esp
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_cs8@PLT
.L94:
	movl	%eax, 72(%esp)
	movl	28(%edi), %eax
	addl	$32, %esp
	.cfi_def_cfa_offset 4112
	testl	%eax, %eax
	je	.L41
	.p2align 4,,10
	.p2align 3
.L38:
	movl	16(%esp), %edx
	fldl	48(%esp)
	movl	%esi, 24(%esp)
	faddl	(%edx)
	movl	28(%esp), %edx
	fildl	24(%esp)
	movl	%ebp, 24(%esp)
	faddp	%st, %st(1)
	fildl	24(%esp)
	faddp	%st, %st(1)
	faddl	(%edx)
.L92:
	fnstcw	62(%esp)
	movzwl	62(%esp), %edx
	orb	$12, %dh
	movw	%dx, 60(%esp)
	fldcw	60(%esp)
	fistpl	36(%esp)
	fldcw	62(%esp)
.L33:
	cmpl	$2, %eax
	je	.L39
	jg	.L40
	testl	%eax, %eax
	je	.L41
	cmpl	$1, %eax
	movl	8(%esp), %eax
	cmove	36(%esp), %eax
	movl	%eax, 8(%esp)
	jmp	.L40
.L97:
	cmpl	$262144, %esi
	jle	.L20
	movl	$1, %ebp
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L21:
	leal	-128(%esi), %eax
	cmpl	$896, %eax
	ja	.L22
	sall	$2, %ebp
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L39:
	movl	36(%esp), %edx
	movl	40(%esp), %eax
	movl	44(%esp), %ecx
	cmpl	%eax, %edx
	cmovle	%edx, %eax
	movl	56(%esp), %edx
	cmpl	%ecx, %eax
	cmovg	%ecx, %eax
	movl	8(%esp), %ecx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
	cmpl	%eax, %ecx
	cmovle	%ecx, %eax
	movl	%eax, 8(%esp)
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L36:
	movl	16(%esp), %edx
	fldl	48(%esp)
	movl	%esi, 24(%esp)
	faddl	(%edx)
	fildl	24(%esp)
	movl	%ebp, 24(%esp)
	faddp	%st, %st(1)
	fildl	24(%esp)
	faddp	%st, %st(1)
	jmp	.L92
	.p2align 4,,10
	.p2align 3
.L29:
	movl	28(%edi), %eax
	jmp	.L33
	.p2align 4,,10
	.p2align 3
.L27:
	movl	28(%edi), %eax
	cmpl	$1, %eax
	je	.L36
	pushl	%ebp
	.cfi_remember_state
	.cfi_def_cfa_offset 4116
	pushl	%esi
	.cfi_def_cfa_offset 4120
	pushl	28(%esp)
	.cfi_def_cfa_offset 4124
	pushl	28(%esp)
	.cfi_def_cfa_offset 4128
	call	cpy_ls1@PLT
	movl	%eax, 24(%esp)
	pushl	%ebp
	.cfi_def_cfa_offset 4132
	pushl	%esi
	.cfi_def_cfa_offset 4136
	pushl	44(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_ls2@PLT
	movl	%eax, 88(%esp)
	addl	$32, %esp
	.cfi_def_cfa_offset 4112
	pushl	%ebp
	.cfi_def_cfa_offset 4116
	pushl	%esi
	.cfi_def_cfa_offset 4120
	pushl	28(%esp)
	.cfi_def_cfa_offset 4124
	pushl	28(%esp)
	.cfi_def_cfa_offset 4128
	call	cpy_ls4@PLT
	movl	%eax, 60(%esp)
	pushl	%ebp
	.cfi_def_cfa_offset 4132
	pushl	%esi
	.cfi_def_cfa_offset 4136
	pushl	44(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_ls8@PLT
	jmp	.L96
	.p2align 4,,10
	.p2align 3
.L25:
	.cfi_restore_state
	movl	28(%edi), %eax
	cmpl	$1, %eax
	je	.L38
	subl	$12, %esp
	.cfi_remember_state
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_lc1@PLT
	movl	%eax, 40(%esp)
	addl	$20, %esp
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_lc2@PLT
	movl	%eax, 88(%esp)
	addl	$20, %esp
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_lc4@PLT
	movl	%eax, 76(%esp)
	addl	$20, %esp
	.cfi_def_cfa_offset 4124
	pushl	%ebp
	.cfi_def_cfa_offset 4128
	pushl	%esi
	.cfi_def_cfa_offset 4132
	pushl	40(%esp)
	.cfi_def_cfa_offset 4136
	pushl	52(%esp)
	.cfi_def_cfa_offset 4140
	pushl	44(%esp)
	.cfi_def_cfa_offset 4144
	call	cpy_lc8@PLT
	jmp	.L94
.L98:
	.cfi_restore_state
	imull	$10000, %edi, %edi
	subl	$12, %esp
	.cfi_def_cfa_offset 4124
	pushl	%edi
	.cfi_def_cfa_offset 4128
	call	usleep@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 4112
	jmp	.L18
.L99:
	leal	.LC4@GOTOFF(%ebx), %eax
	pushl	%ecx
	.cfi_remember_state
	.cfi_def_cfa_offset 4116
	pushl	%esi
	.cfi_def_cfa_offset 4120
	pushl	%eax
	.cfi_def_cfa_offset 4124
	pushl	$1
	.cfi_def_cfa_offset 4128
	call	__printf_chk@PLT
	movl	$0, (%esp)
	call	exit@PLT
.L100:
	.cfi_restore_state
	call	__stack_chk_fail_local
	.cfi_endproc
.LFE68:
	.size	memop, .-memop
	.section	.rodata.str1.1
.LC7:
	.string	"rb"
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align 4
.LC8:
	.string	"Can't open input file for reading %s\n"
	.section	.rodata.str1.1
.LC9:
	.string	"Couldn't read temp data"
.LC10:
	.string	".max"
	.section	.rodata.str1.4
	.align 4
.LC11:
	.string	"          Maximum reversed results in: %s\n"
	.align 4
.LC12:
	.string	"          Maximum results in: %s\n"
	.section	.rodata.str1.1
.LC13:
	.string	"w"
.LC14:
	.string	"Load sum   "
.LC15:
	.string	"Const store"
.LC16:
	.string	"Load copy  "
.LC17:
	.string	"Copy store "
.LC20:
	.string	"%6.1f K"
.LC22:
	.string	"%6d K"
.LC23:
	.string	"%6d M"
.LC24:
	.string	"%8d   "
.LC26:
	.string	"%8.2f"
	.section	.rodata.str1.4
	.align 4
.LC27:
	.string	"          %d outliers (values lower than %1.2f*max), out of %d values\n"
	.align 4
.LC29:
	.string	"          arithmetic mean of all (percentage) standard deviations: %4.2f %%\n"
	.align 4
.LC30:
	.string	"          after outlier exclusion: %4.2f %%\n"
	.align 4
.LC31:
	.string	"          warning: no repetitions, results likely contain badly wrong values"
	.text
	.p2align 4
	.globl	analyze_rep
	.type	analyze_rep, @function
analyze_rep:
.LFB69:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	pushl	%edi
	.cfi_def_cfa_offset 12
	.cfi_offset 7, -12
	pushl	%esi
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushl	%ebx
	.cfi_def_cfa_offset 20
	.cfi_offset 3, -20
	leal	-430080(%esp), %eax
	.cfi_def_cfa 0, 430100
.LPSRL0:
	subl	$4096, %esp
	orl	$0, (%esp)
	cmpl	%eax, %esp
	jne	.LPSRL0
	.cfi_def_cfa_register 4
	subl	$316, %esp
	.cfi_def_cfa_offset 430416
	call	__x86.get_pc_thunk.bp
	addl	$_GLOBAL_OFFSET_TABLE_, %ebp
	movl	430416(%esp), %eax
	movl	%eax, %esi
	movl	%eax, 16(%esp)
	movl	%gs:20, %eax
	movl	%eax, 430380(%esp)
	xorl	%eax, %eax
	cmpl	$-1, strdr@GOTOFF(%ebp)
	je	.L174
	movl	(%esi), %eax
	xorl	%edx, %edx
	jmp	.L103
.L104:
	addl	$1, %edx
	cmpl	$-1, strdr@GOTOFF(%ebp,%edx,4)
	je	.L208
.L103:
	cmpl	%edx, %eax
	jg	.L104
.L208:
	movl	%edx, 108(%esp)
.L102:
	movl	16(%esp), %esi
	movl	8(%esi), %eax
	movl	4(%esi), %edx
	cmpl	%edx, %eax
	jg	.L175
	xorl	%ecx, %ecx
.L106:
	addl	%eax, %eax
	addl	$1, %ecx
	cmpl	%edx, %eax
	jle	.L106
	movl	%ecx, 84(%esp)
.L105:
	movl	nrofrep@GOTOFF(%ebp), %ecx
	leal	430210(%esp), %edi
	testl	%ecx, %ecx
	jle	.L108
	movl	16(%esp), %eax
	movl	$0, 96(%esp)
	leal	430210(%esp), %edi
	movl	$0, 88(%esp)
	movl	16(%eax), %edx
	leal	.LC9@GOTOFF(%ebp), %eax
	movl	%eax, 80(%esp)
.L107:
	testl	%edx, %edx
	jle	.L113
	movzbl	88(%esp), %eax
	movl	$0, 8(%esp)
	leal	430300(%esp), %esi
	addl	$49, %eax
	movb	%al, 48(%esp)
	movl	96(%esp), %eax
	leal	128(%esp,%eax), %eax
	movl	%eax, 24(%esp)
	leal	430305(%esp), %eax
	movl	%eax, 76(%esp)
	leal	.LC1@GOTOFF(%ebp), %eax
	movl	%eax, 56(%esp)
	leal	.LC2@GOTOFF(%ebp), %eax
	movl	%eax, 64(%esp)
	leal	.LC7@GOTOFF(%ebp), %eax
	movl	%eax, 72(%esp)
	.p2align 4,,10
	.p2align 3
.L111:
	movl	$116, %eax
	movl	%edx, 44(%esp)
	subl	$4, %esp
	.cfi_def_cfa_offset 430420
	movl	%ebp, %ebx
	movw	%ax, 4(%esi)
	movl	20(%esp), %eax
	movl	$3173678, (%edi)
	movl	20(%eax), %eax
	movl	$1918986339, (%esi)
	movl	%eax, 36(%esp)
	movzbl	36(%esp), %eax
	addl	$48, %eax
	movb	%al, 430216(%esp)
	pushl	$75
	.cfi_def_cfa_offset 430424
	pushl	%edi
	.cfi_def_cfa_offset 430428
	pushl	88(%esp)
	.cfi_def_cfa_offset 430432
	call	__stpcpy_chk@PLT
	movl	60(%esp), %edx
	movl	$3174446, (%edi)
	addl	$48, %edx
	movb	%dl, 430228(%esp)
	movl	%esi, %edx
	addl	$12, %esp
	.cfi_def_cfa_offset 430420
	subl	%eax, %edx
	addl	$80, %edx
	pushl	%edx
	.cfi_def_cfa_offset 430424
	pushl	%edi
	.cfi_def_cfa_offset 430428
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	__stpcpy_chk@PLT
	movl	%esi, %ecx
	subl	%eax, %ecx
	movl	%eax, %edx
	leal	80(%ecx), %eax
	movl	%ecx, 60(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 430436
	pushl	$5
	.cfi_def_cfa_offset 430440
	pushl	80(%esp)
	.cfi_def_cfa_offset 430444
	pushl	%edx
	.cfi_def_cfa_offset 430448
	movl	%edx, 64(%esp)
	call	__memcpy_chk@PLT
	movzbl	80(%esp), %eax
	movl	$3174958, (%edi)
	movb	%al, 430244(%esp)
	movl	76(%esp), %ecx
	addl	$28, %esp
	.cfi_def_cfa_offset 430420
	addl	$76, %ecx
	pushl	%ecx
	.cfi_def_cfa_offset 430424
	pushl	%edi
	.cfi_def_cfa_offset 430428
	movl	44(%esp), %edx
	leal	4(%edx), %eax
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	__stpcpy_chk@PLT
	movzbl	24(%esp), %ebx
	movl	$12334, %edx
	movb	$0, 2(%edi)
	movw	%dx, (%edi)
	leal	49(%ebx), %edx
	movl	%ebp, %ebx
	movb	%dl, 430227(%esp)
	movl	%esi, %edx
	addl	$12, %esp
	.cfi_def_cfa_offset 430420
	subl	%eax, %edx
	addl	$80, %edx
	pushl	%edx
	.cfi_def_cfa_offset 430424
	pushl	%edi
	.cfi_def_cfa_offset 430428
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	__stpcpy_chk@PLT
	movl	%esi, %edx
	subl	%eax, %edx
	addl	$80, %edx
	pushl	%edx
	.cfi_def_cfa_offset 430436
	pushl	$2
	.cfi_def_cfa_offset 430440
	pushl	88(%esp)
	.cfi_def_cfa_offset 430444
	pushl	%eax
	.cfi_def_cfa_offset 430448
	call	__memcpy_chk@PLT
	addl	$24, %esp
	.cfi_def_cfa_offset 430424
	pushl	80(%esp)
	.cfi_def_cfa_offset 430428
	pushl	%esi
	.cfi_def_cfa_offset 430432
	call	fopen@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	testl	%eax, %eax
	je	.L217
	pushl	%eax
	.cfi_def_cfa_offset 430420
	movl	%eax, 36(%esp)
	pushl	$480
	.cfi_def_cfa_offset 430424
	pushl	$8
	.cfi_def_cfa_offset 430428
	pushl	36(%esp)
	.cfi_def_cfa_offset 430432
	call	fread@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	movl	32(%esp), %edx
	cmpl	$480, %eax
	je	.L110
	subl	$12, %esp
	.cfi_def_cfa_offset 430428
	pushl	92(%esp)
	.cfi_def_cfa_offset 430432
	call	puts@PLT
	movl	48(%esp), %edx
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
.L110:
	subl	$12, %esp
	.cfi_def_cfa_offset 430428
	movl	%ebp, %ebx
	pushl	%edx
	.cfi_def_cfa_offset 430432
	call	fclose@PLT
	movl	%esi, (%esp)
	call	remove@PLT
	movl	32(%esp), %ebx
	addl	$1, 24(%esp)
	movl	24(%esp), %eax
	addl	$3840, 40(%esp)
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	movl	16(%ebx), %edx
	cmpl	%eax, %edx
	jg	.L111
.L113:
	addl	$1, 88(%esp)
	movl	88(%esp), %eax
	addl	$61440, 96(%esp)
	cmpl	%eax, nrofrep@GOTOFF(%ebp)
	jg	.L107
.L108:
	movl	$116, %eax
	leal	430220(%esp), %esi
	movl	%ebp, %ebx
	movl	$3173678, 430210(%esp)
	movw	%ax, 430224(%esp)
	movl	16(%esp), %eax
	subl	$4, %esp
	.cfi_def_cfa_offset 430420
	movl	$1918986339, 430224(%esp)
	movl	20(%eax), %ecx
	movl	%ecx, 12(%esp)
	movzbl	12(%esp), %ecx
	leal	48(%ecx), %eax
	movb	%al, 430216(%esp)
	pushl	$75
	.cfi_def_cfa_offset 430424
	pushl	%edi
	.cfi_def_cfa_offset 430428
	leal	430237(%esp), %eax
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	__stpcpy_chk@PLT
	movl	32(%esp), %ebx
	movl	$3174446, 430226(%esp)
	movl	16(%ebx), %ebx
	movl	%ebx, 24(%esp)
	movzbl	24(%esp), %ebx
	leal	48(%ebx), %edx
	movl	%ebp, %ebx
	movb	%dl, 430228(%esp)
	movl	%esi, %edx
	addl	$12, %esp
	.cfi_def_cfa_offset 430420
	subl	%eax, %edx
	addl	$80, %edx
	pushl	%edx
	.cfi_def_cfa_offset 430424
	pushl	%edi
	.cfi_def_cfa_offset 430428
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	__stpcpy_chk@PLT
	movl	%esi, %edx
	subl	%eax, %edx
	addl	$80, %edx
	pushl	%edx
	.cfi_def_cfa_offset 430436
	leal	.LC10@GOTOFF(%ebp), %edx
	pushl	$5
	.cfi_def_cfa_offset 430440
	pushl	%edx
	.cfi_def_cfa_offset 430444
	pushl	%eax
	.cfi_def_cfa_offset 430448
	call	__memcpy_chk@PLT
	movl	chartrev@GOTOFF(%ebp), %eax
	addl	$32, %esp
	.cfi_def_cfa_offset 430416
	testl	%eax, %eax
	jne	.L218
	subl	$4, %esp
	.cfi_def_cfa_offset 430420
	leal	.LC12@GOTOFF(%ebp), %eax
	pushl	%esi
	.cfi_def_cfa_offset 430424
	pushl	%eax
	.cfi_def_cfa_offset 430428
	pushl	$1
	.cfi_def_cfa_offset 430432
	call	__printf_chk@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
.L115:
	subl	$8, %esp
	.cfi_def_cfa_offset 430424
	leal	.LC13@GOTOFF(%ebp), %eax
	movl	%ebp, %ebx
	pushl	%eax
	.cfi_def_cfa_offset 430428
	pushl	%esi
	.cfi_def_cfa_offset 430432
	call	fopen@PLT
	movl	%eax, 96(%esp)
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	testl	%eax, %eax
	je	.L219
	movl	16(%esp), %eax
	movl	20(%eax), %eax
	cmpl	$2, %eax
	je	.L117
	jg	.L118
	testl	%eax, %eax
	je	.L119
	cmpl	$1, %eax
	jne	.L121
	leal	.LC15@GOTOFF(%ebp), %eax
	pushl	80(%esp)
	.cfi_def_cfa_offset 430420
	pushl	$11
	.cfi_def_cfa_offset 430424
	pushl	$1
	.cfi_def_cfa_offset 430428
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	fwrite@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
.L121:
	movl	chartrev@GOTOFF(%ebp), %esi
	leal	.LC23@GOTOFF(%ebp), %ebx
	movl	84(%esp), %eax
	movl	$1, %edi
	movl	%ebx, 8(%esp)
	leal	.LC22@GOTOFF(%ebp), %ebx
	testl	%esi, %esi
	movl	%ebx, 24(%esp)
	movl	$1, %esi
	cmovne	%eax, %edi
	testl	%eax, %eax
	je	.L134
	movl	%esi, %eax
	movl	%edi, %esi
	movl	%eax, %edi
	jmp	.L124
.L221:
	subl	$1, %esi
	addl	$1, %edi
	cmpl	84(%esp), %edi
	jg	.L134
.L124:
	leal	(%esi,%esi,4), %eax
	sall	$5, %eax
	fldl	128(%esp,%eax)
	flds	.LC18@GOTOFF(%ebp)
	fcomip	%st(1), %st
	ja	.L220
	fnstcw	126(%esp)
	movzwl	126(%esp), %eax
	orb	$12, %ah
	movw	%ax, 124(%esp)
	fldcw	124(%esp)
	fistl	32(%esp)
	fldcw	126(%esp)
	flds	.LC21@GOTOFF(%ebp)
	movl	32(%esp), %eax
	fcomip	%st(1), %st
	fstp	%st(0)
	jbe	.L203
	testl	%eax, %eax
	leal	1023(%eax), %ecx
	cmovs	%ecx, %eax
	sarl	$10, %eax
	pushl	%eax
	.cfi_def_cfa_offset 430420
	pushl	28(%esp)
	.cfi_def_cfa_offset 430424
.L215:
	pushl	$1
	.cfi_def_cfa_offset 430428
	movl	%ebp, %ebx
	pushl	92(%esp)
	.cfi_def_cfa_offset 430432
	call	__fprintf_chk@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
.L129:
	movl	chartrev@GOTOFF(%ebp), %ecx
	testl	%ecx, %ecx
	jne	.L221
	addl	$1, %esi
	addl	$1, %edi
	cmpl	84(%esp), %edi
	jle	.L124
.L134:
	subl	$8, %esp
	.cfi_def_cfa_offset 430424
	movl	%ebp, %ebx
	pushl	88(%esp)
	.cfi_def_cfa_offset 430428
	pushl	$10
	.cfi_def_cfa_offset 430432
	call	fputc@PLT
	movl	124(%esp), %ebx
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	testl	%ebx, %ebx
	je	.L222
	movl	108(%esp), %eax
	fldz
	movl	$8, 112(%esp)
	xorl	%edi, %edi
	fstl	64(%esp)
	addl	$1, %eax
	movl	%eax, 116(%esp)
	leal	128(%esp), %eax
	movl	%eax, 104(%esp)
	leal	.LC24@GOTOFF(%ebp), %eax
	movl	%eax, 120(%esp)
	leal	.LC26@GOTOFF(%ebp), %eax
	fstpl	56(%esp)
	movl	$1, 96(%esp)
	movl	%eax, 100(%esp)
.L168:
	movl	104(%esp), %eax
	movl	112(%esp), %esi
	movl	%ebp, %ebx
	fldl	(%eax,%esi)
	fnstcw	126(%esp)
	movzwl	126(%esp), %eax
	orb	$12, %ah
	movw	%ax, 124(%esp)
	fldcw	124(%esp)
	fistpl	8(%esp)
	fldcw	126(%esp)
	movl	8(%esp), %eax
	pushl	%eax
	.cfi_def_cfa_offset 430420
	pushl	124(%esp)
	.cfi_def_cfa_offset 430424
	pushl	$1
	.cfi_def_cfa_offset 430428
	pushl	92(%esp)
	.cfi_def_cfa_offset 430432
	call	__fprintf_chk@PLT
	movl	chartrev@GOTOFF(%ebp), %edx
	movl	100(%esp), %esi
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	movl	$1, %eax
	movl	$1, 44(%esp)
	testl	%edx, %edx
	cmovne	%esi, %eax
	movl	%eax, 72(%esp)
	testl	%esi, %esi
	je	.L137
	movl	%edi, 76(%esp)
	.p2align 4,,10
	.p2align 3
.L136:
	movl	16(%esp), %eax
	movl	nrofrep@GOTOFF(%ebp), %edi
	movl	16(%eax), %esi
	movl	%edi, %eax
	movl	%edi, 8(%esp)
	imull	%esi, %eax
	movl	%eax, 24(%esp)
	fildl	24(%esp)
	fstpl	48(%esp)
	testl	%edi, %edi
	jle	.L166
	movl	72(%esp), %ebx
	imull	$480, %esi, %eax
	fldz
	addl	96(%esp), %eax
	fld	%st(0)
	leal	(%ebx,%ebx,4), %edx
	movl	104(%esp), %ebx
	leal	(%eax,%edx,4), %eax
	leal	(%ebx,%eax,8), %edx
	xorl	%ebx, %ebx
	imull	$-3840, %esi, %eax
	movl	%edx, 32(%esp)
	movl	%edx, %ecx
	movl	%edi, %edx
	movl	%eax, 24(%esp)
	movl	%eax, %edi
	jmp	.L167
	.p2align 4,,10
	.p2align 3
.L227:
	fxch	%st(1)
.L167:
	leal	(%ecx,%edi), %eax
	testl	%esi, %esi
	jle	.L225
	jmp	.L139
	.p2align 4,,10
	.p2align 3
.L226:
	fxch	%st(1)
.L139:
	fldl	(%eax)
	fxch	%st(2)
	fcomi	%st(2), %st
	fcmovbe	%st(2), %st
	fxch	%st(1)
	addl	$3840, %eax
	faddp	%st, %st(2)
	cmpl	%ecx, %eax
	jne	.L226
	jmp	.L142
	.p2align 4,,10
	.p2align 3
.L225:
	fxch	%st(1)
	.p2align 4,,10
	.p2align 3
.L142:
	addl	$1, %ebx
	addl	$61440, %ecx
	cmpl	%edx, %ebx
	jne	.L227
	fxch	%st(1)
	fdivl	48(%esp)
	movl	32(%esp), %edx
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	movl	76(%esp), %edi
	movl	%edx, %ecx
	movl	%eax, %edx
	fldz
	flds	.LC25@GOTOFF(%ebp)
	.p2align 4,,10
	.p2align 3
.L172:
	testl	%esi, %esi
	jle	.L149
	movl	24(%esp), %eax
	fld	%st(3)
	fmul	%st(1), %st
	addl	%ecx, %eax
	jmp	.L146
	.p2align 4,,10
	.p2align 3
.L223:
	fstp	%st(1)
	addl	$3840, %eax
	addl	$1, %edi
	cmpl	%ecx, %eax
	je	.L228
	jmp	.L146
	.p2align 4,,10
	.p2align 3
.L229:
	fxch	%st(2)
.L146:
	fldl	(%eax)
	fxch	%st(1)
	fcomi	%st(1), %st
	ja	.L223
	fxch	%st(3)
	addl	$3840, %eax
	faddp	%st, %st(1)
	addl	$1, %ebx
	cmpl	%ecx, %eax
	jne	.L229
	fstp	%st(2)
	jmp	.L149
	.p2align 4,,10
	.p2align 3
.L228:
	fstp	%st(0)
.L149:
	addl	$1, %edx
	addl	$61440, %ecx
	cmpl	8(%esp), %edx
	jne	.L172
	fstp	%st(0)
	movl	32(%esp), %edx
	movl	%ebx, 32(%esp)
	xorl	%ecx, %ecx
	fildl	32(%esp)
	movl	8(%esp), %ebx
	movl	%edi, 76(%esp)
	movl	24(%esp), %edi
	fstl	88(%esp)
	fdivrp	%st, %st(1)
	fldz
	fld	%st(0)
	flds	.LC25@GOTOFF(%ebp)
	fstps	32(%esp)
	.p2align 4,,10
	.p2align 3
.L171:
	testl	%esi, %esi
	jle	.L155
	flds	32(%esp)
	leal	(%edx,%edi), %eax
	fmul	%st(5), %st
	.p2align 4,,10
	.p2align 3
.L152:
	fldl	(%eax)
	fld	%st(5)
	fsub	%st(1), %st
	fmul	%st(0), %st
	faddp	%st, %st(4)
	fcomi	%st(1), %st
	jb	.L230
	fsubr	%st(4), %st
	fmul	%st(0), %st
	faddp	%st, %st(2)
	jmp	.L150
	.p2align 4,,10
	.p2align 3
.L230:
	fstp	%st(0)
.L150:
	addl	$3840, %eax
	cmpl	%edx, %eax
	jne	.L152
	fstp	%st(0)
.L155:
	addl	$1, %ecx
	addl	$61440, %edx
	cmpl	%ebx, %ecx
	jne	.L171
.L153:
	fldz
	fld	%st(0)
	fxch	%st(5)
	fucomi	%st(5), %st
	fstp	%st(5)
	jp	.L231
	jne	.L232
	fstp	%st(4)
	fstp	%st(0)
	fstp	%st(0)
	fstp	%st(0)
	fld	%st(0)
.L156:
	faddl	56(%esp)
	subl	$20, %esp
	.cfi_def_cfa_offset 430436
	movl	%ebp, %ebx
	fstpl	76(%esp)
	faddl	84(%esp)
	fstpl	84(%esp)
	fstpl	(%esp)
	pushl	120(%esp)
	.cfi_def_cfa_offset 430440
	pushl	$1
	.cfi_def_cfa_offset 430444
	pushl	108(%esp)
	.cfi_def_cfa_offset 430448
	call	__fprintf_chk@PLT
	movl	chartrev@GOTOFF(%ebp), %eax
	addl	$32, %esp
	.cfi_def_cfa_offset 430416
	testl	%eax, %eax
	je	.L164
	subl	$1, 72(%esp)
.L165:
	addl	$1, 44(%esp)
	movl	44(%esp), %eax
	cmpl	84(%esp), %eax
	jle	.L136
	movl	76(%esp), %edi
.L137:
	subl	$8, %esp
	.cfi_def_cfa_offset 430424
	movl	%ebp, %ebx
	pushl	88(%esp)
	.cfi_def_cfa_offset 430428
	pushl	$10
	.cfi_def_cfa_offset 430432
	call	fputc@PLT
	addl	$1, 112(%esp)
	movl	112(%esp), %eax
	addl	$8, 128(%esp)
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	cmpl	116(%esp), %eax
	jne	.L168
.L126:
	subl	$12, %esp
	.cfi_def_cfa_offset 430428
	movl	%ebp, %ebx
	pushl	92(%esp)
	.cfi_def_cfa_offset 430432
	call	fclose@PLT
	movl	32(%esp), %eax
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	movl	16(%eax), %edx
	movl	nrofrep@GOTOFF(%ebp), %eax
	movl	%edx, %ecx
	imull	%eax, %ecx
	cmpl	$1, %ecx
	jle	.L169
	movl	108(%esp), %esi
	imull	84(%esp), %esi
	subl	$8, %esp
	.cfi_def_cfa_offset 430424
	imull	%esi, %eax
	imull	%edx, %eax
	pushl	%eax
	.cfi_def_cfa_offset 430428
	leal	.LC27@GOTOFF(%ebp), %eax
	pushl	$1072168960
	.cfi_def_cfa_offset 430432
	pushl	$0
	.cfi_def_cfa_offset 430436
	pushl	%edi
	.cfi_def_cfa_offset 430440
	pushl	%eax
	.cfi_def_cfa_offset 430444
	pushl	$1
	.cfi_def_cfa_offset 430448
	call	__printf_chk@PLT
	movl	%esi, 40(%esp)
	fildl	40(%esp)
	addl	$24, %esp
	.cfi_def_cfa_offset 430424
	flds	.LC28@GOTOFF(%ebp)
	fldl	64(%esp)
	leal	.LC29@GOTOFF(%ebp), %eax
	fmul	%st(1), %st
	fxch	%st(1)
	fstpl	24(%esp)
	fdiv	%st(1), %st
	fxch	%st(1)
	fstpl	16(%esp)
	fstpl	(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 430428
	pushl	$1
	.cfi_def_cfa_offset 430432
	call	__printf_chk@PLT
	fldl	80(%esp)
	fldl	32(%esp)
	leal	.LC30@GOTOFF(%ebp), %eax
	fmulp	%st, %st(1)
	fldl	24(%esp)
	subl	$8, %esp
	.cfi_def_cfa_offset 430440
	fdivrp	%st, %st(1)
	fstpl	(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 430444
	pushl	$1
	.cfi_def_cfa_offset 430448
	call	__printf_chk@PLT
	addl	$32, %esp
	.cfi_def_cfa_offset 430416
.L101:
	movl	430380(%esp), %eax
	subl	%gs:20, %eax
	jne	.L224
	addl	$430396, %esp
	.cfi_remember_state
	.cfi_def_cfa_offset 20
	popl	%ebx
	.cfi_restore 3
	.cfi_def_cfa_offset 16
	popl	%esi
	.cfi_restore 6
	.cfi_def_cfa_offset 12
	popl	%edi
	.cfi_restore 7
	.cfi_def_cfa_offset 8
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa_offset 4
	ret
.L218:
	.cfi_restore_state
	subl	$4, %esp
	.cfi_def_cfa_offset 430420
	leal	.LC11@GOTOFF(%ebp), %eax
	pushl	%esi
	.cfi_def_cfa_offset 430424
	pushl	%eax
	.cfi_def_cfa_offset 430428
	pushl	$1
	.cfi_def_cfa_offset 430432
	call	__printf_chk@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	jmp	.L115
.L203:
	testl	%eax, %eax
	leal	1048575(%eax), %ecx
	cmovs	%ecx, %eax
	sarl	$20, %eax
	pushl	%eax
	.cfi_remember_state
	.cfi_def_cfa_offset 430420
	pushl	12(%esp)
	.cfi_def_cfa_offset 430424
	jmp	.L215
.L220:
	.cfi_restore_state
	fmuls	.LC19@GOTOFF(%ebp)
	subl	$20, %esp
	.cfi_def_cfa_offset 430436
	leal	.LC20@GOTOFF(%ebp), %eax
	movl	%ebp, %ebx
	fstpl	(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 430440
	pushl	$1
	.cfi_def_cfa_offset 430444
	pushl	108(%esp)
	.cfi_def_cfa_offset 430448
	call	__fprintf_chk@PLT
	addl	$32, %esp
	.cfi_def_cfa_offset 430416
	jmp	.L129
.L164:
	addl	$1, 72(%esp)
	jmp	.L165
.L231:
	fstp	%st(0)
	jmp	.L186
	.p2align 4,,10
	.p2align 3
.L232:
	fstp	%st(0)
.L186:
	fldl	48(%esp)
	fdivrp	%st, %st(2)
	fldz
	fucomip	%st(2), %st
	ja	.L205
	fxch	%st(1)
	fsqrt
.L160:
	fdivp	%st, %st(3)
	fdivl	88(%esp)
	fldz
	fucomip	%st(1), %st
	ja	.L206
	fsqrt
	fdivp	%st, %st(1)
	fxch	%st(1)
	jmp	.L156
.L166:
	fldz
	fldl	48(%esp)
	fdivr	%st(1), %st
	fld	%st(1)
	fdiv	%st(2), %st
	fld	%st(2)
	fstl	88(%esp)
	fld	%st(0)
	jmp	.L153
.L118:
	cmpl	$3, %eax
	jne	.L121
	leal	.LC17@GOTOFF(%ebp), %eax
	pushl	80(%esp)
	.cfi_def_cfa_offset 430420
	pushl	$11
	.cfi_def_cfa_offset 430424
	pushl	$1
	.cfi_def_cfa_offset 430428
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	fwrite@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	jmp	.L121
.L169:
	subl	$12, %esp
	.cfi_def_cfa_offset 430428
	leal	.LC31@GOTOFF(%ebp), %eax
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	puts@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	jmp	.L101
.L174:
	movl	$0, 108(%esp)
	jmp	.L102
.L175:
	movl	$0, 84(%esp)
	jmp	.L105
.L217:
	subl	$4, %esp
	.cfi_def_cfa_offset 430420
	leal	.LC8@GOTOFF(%ebp), %eax
	pushl	%esi
	.cfi_def_cfa_offset 430424
.L216:
	pushl	%eax
	.cfi_def_cfa_offset 430428
	pushl	$1
	.cfi_def_cfa_offset 430432
	call	__printf_chk@PLT
	movl	$0, (%esp)
	call	exit@PLT
.L119:
	.cfi_def_cfa_offset 430416
	leal	.LC14@GOTOFF(%ebp), %eax
	pushl	80(%esp)
	.cfi_def_cfa_offset 430420
	pushl	$11
	.cfi_def_cfa_offset 430424
	pushl	$1
	.cfi_def_cfa_offset 430428
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	fwrite@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	jmp	.L121
.L222:
	fldz
	xorl	%edi, %edi
	fstl	64(%esp)
	fstpl	56(%esp)
	jmp	.L126
.L117:
	leal	.LC16@GOTOFF(%ebp), %eax
	pushl	80(%esp)
	.cfi_def_cfa_offset 430420
	pushl	$11
	.cfi_def_cfa_offset 430424
	pushl	$1
	.cfi_def_cfa_offset 430428
	pushl	%eax
	.cfi_def_cfa_offset 430432
	call	fwrite@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	jmp	.L121
.L219:
	leal	.LC4@GOTOFF(%ebp), %eax
	pushl	%edi
	.cfi_remember_state
	.cfi_def_cfa_offset 430420
	pushl	%esi
	.cfi_def_cfa_offset 430424
	jmp	.L216
.L224:
	.cfi_restore_state
	call	__stack_chk_fail_local
	.p2align 4,,10
	.p2align 3
.L205:
	fxch	%st(4)
	fstpl	48(%esp)
	fxch	%st(3)
	subl	$16, %esp
	.cfi_def_cfa_offset 430432
	movl	%ebp, %ebx
	fstpl	48(%esp)
	fstpl	40(%esp)
	fstpl	24(%esp)
	fstpl	(%esp)
	call	sqrt@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	fldl	48(%esp)
	fldl	32(%esp)
	fldl	24(%esp)
	fldl	8(%esp)
	fxch	%st(3)
	fxch	%st(4)
	fxch	%st(1)
	fxch	%st(2)
	fxch	%st(1)
	jmp	.L160
.L206:
	fxch	%st(3)
	fstpl	32(%esp)
	fxch	%st(1)
	subl	$16, %esp
	.cfi_def_cfa_offset 430432
	movl	%ebp, %ebx
	fstpl	40(%esp)
	fstpl	24(%esp)
	fstpl	(%esp)
	call	sqrt@PLT
	addl	$16, %esp
	.cfi_def_cfa_offset 430416
	fldl	32(%esp)
	fldl	24(%esp)
	fldl	8(%esp)
	fdivrp	%st, %st(3)
	fxch	%st(1)
	fxch	%st(2)
	fxch	%st(1)
	jmp	.L156
	.cfi_endproc
.LFE69:
	.size	analyze_rep, .-analyze_rep
	.section	.rodata.str1.4
	.align 4
.LC32:
	.string	"\nECT memperf - Extended Copy Transfer Characterization"
	.section	.rodata.str1.1
.LC33:
	.string	"v0.9h"
	.section	.rodata.str1.4
	.align 4
.LC34:
	.string	"Memory Performance Characterization Toolkit %s\n\n"
	.align 4
.LC35:
	.string	"Usage: %s -m <mode> [-p] [-s] [-n] [-r] [-i] [-t] [-c] [-o]\n"
	.align 4
.LC36:
	.string	"       -m <mode>    :   0 = load sum test"
	.align 4
.LC37:
	.string	"                        1 = const store test"
	.align 4
.LC38:
	.string	"                        2 = load copy test"
	.align 4
.LC39:
	.string	"                        3 = copy store test"
	.align 4
.LC40:
	.string	"                        9 = all tests"
	.align 4
.LC41:
	.string	"       [-c <nofrep> ]   Default: %d\n"
	.align 4
.LC42:
	.string	"       [-p <nProc>  ]   Default: %d\n"
	.align 4
.LC43:
	.string	"       [-s <mxstrds>]   Default: %d\n"
	.align 4
.LC44:
	.string	"       [-n <mxsize> ]   Default: %d (%d Bytes)\n"
	.align 4
.LC45:
	.string	"       [-r <minsize>]   Default: %d (%d Bytes)\n"
	.align 4
.LC46:
	.string	"       [-i <mxiters>]   Default: %d\n"
	.align 4
.LC47:
	.string	"       [-o          ]   Reversed Output"
	.align 4
.LC48:
	.string	"       [-t <tics/us>]   Default: %.2f\n"
	.align 4
.LC49:
	.string	"Specified/Evaluated Clock Resolution (Option -t): %.2f MHz\n\n"
	.align 4
.LC51:
	.string	"Load Sum (%d)    - Working Set: %.0f KByte; Strides: %d\n"
	.align 4
.LC52:
	.string	"Const Store (%d) - Working Set: %.0f KByte; Strides: %d\n"
	.align 4
.LC53:
	.string	"Load Copy (%d)   - Working Set: 2*%.0f KByte; Strides: %d\n"
	.align 4
.LC54:
	.string	"Copy Store (%d)  - Working Set: 2*%.0f KByte; Strides: %d\n"
	.align 4
.LC55:
	.string	"                  Starting 1 process...\n                  Test running..."
	.align 4
.LC56:
	.string	"                  Starting %d processes...\n                  Tests running...\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB70:
	.cfi_startproc
	leal	4(%esp), %ecx
	.cfi_def_cfa 1, 0
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	movl	%esp, %ebp
	.cfi_escape 0x10,0x5,0x2,0x75,0
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	.cfi_escape 0x10,0x7,0x2,0x75,0x7c
	.cfi_escape 0x10,0x6,0x2,0x75,0x78
	.cfi_escape 0x10,0x3,0x2,0x75,0x74
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	pushl	%ecx
	.cfi_escape 0xf,0x3,0x75,0x70,0x6
	subl	$68, %esp
	movl	(%ecx), %edi
	movl	4(%ecx), %eax
	pushl	$576
	movl	%edi, -28(%ebp)
	movl	%eax, -32(%ebp)
	call	malloc@PLT
	movl	$0, chartrev@GOTOFF(%ebx)
	movl	$0, 20(%eax)
	movl	%eax, %esi
	movl	$1, 16(%eax)
	movl	$20, 4(%eax)
	movl	$6, 8(%eax)
	movl	$20, (%eax)
	movl	$16, 12(%eax)
	movl	$1, 32(%eax)
	movl	$0, 28(%eax)
	leal	.LC32@GOTOFF(%ebx), %eax
	movl	%eax, (%esp)
	call	puts@PLT
	addl	$12, %esp
	leal	.LC33@GOTOFF(%ebx), %eax
	pushl	%eax
	leal	.LC34@GOTOFF(%ebx), %eax
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$16, %esp
	fld1
	fstpl	tic@GOTOFF(%ebx)
	cmpl	$1, %edi
	jle	.L286
	movl	$0, -48(%ebp)
	movl	$1, %eax
	movl	%esi, -36(%ebp)
	jmp	.L234
	.p2align 4,,10
	.p2align 3
.L235:
	movl	%esi, %eax
	cmpl	%esi, -28(%ebp)
	jle	.L284
.L234:
	movl	-32(%ebp), %ecx
	leal	0(,%eax,4), %edi
	leal	1(%eax), %esi
	movl	(%ecx,%eax,4), %edx
	cmpb	$45, (%edx)
	jne	.L235
	movzbl	1(%edx), %ecx
	cmpb	$112, %cl
	je	.L287
.L236:
	cmpb	$115, %cl
	je	.L288
.L238:
	cmpb	$109, %cl
	jne	.L240
	leal	1(%eax), %esi
	cmpl	%esi, -28(%ebp)
	jg	.L289
	.p2align 4,,10
	.p2align 3
.L243:
	movl	-32(%ebp), %edi
	leal	0(,%eax,4), %edx
	movl	(%edi,%eax,4), %eax
	movzbl	1(%eax), %eax
	cmpb	$99, %al
	je	.L290
.L251:
	cmpb	$116, %al
	jne	.L235
	cmpl	%esi, -28(%ebp)
	jg	.L291
.L284:
	movl	-36(%ebp), %esi
	movl	$1, %eax
	subl	$4, %esp
	movl	%eax, %edi
	movl	4(%esi), %ecx
	sall	%cl, %edi
	movl	8(%esi), %ecx
	movl	%edi, 4(%esi)
	movl	%esi, %edi
	sall	%cl, %eax
	movl	%eax, 8(%esi)
	pushl	$-20
	pushl	$0
	pushl	$0
	call	setpriority@PLT
	leal	.LC49@GOTOFF(%ebx), %eax
	pushl	4+tic@GOTOFF(%ebx)
	pushl	tic@GOTOFF(%ebx)
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	movl	par_cid@GOT(%ebx), %eax
	movl	$0, -32(%ebp)
	addl	$32, %esp
	cmpl	$9, -48(%ebp)
	movl	%eax, -36(%ebp)
	leal	.LC53@GOTOFF(%ebx), %eax
	movl	%eax, -56(%ebp)
	sete	-49(%ebp)
.L265:
	movl	-32(%ebp), %ecx
	cmpl	%ecx, -48(%ebp)
	je	.L269
	cmpb	$0, -49(%ebp)
	jne	.L269
.L252:
	addl	$1, -32(%ebp)
	movl	-32(%ebp), %eax
	cmpl	$4, %eax
	jne	.L265
	subl	$12, %esp
	pushl	%edi
	call	free@PLT
	addl	$16, %esp
	leal	-16(%ebp), %esp
	xorl	%eax, %eax
	popl	%ecx
	.cfi_remember_state
	.cfi_restore 1
	.cfi_def_cfa 1, 0
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
.L269:
	.cfi_restore_state
	movl	-32(%ebp), %eax
	movl	%eax, 20(%edi)
	movl	nrofrep@GOTOFF(%ebx), %eax
	testl	%eax, %eax
	jle	.L264
	leal	36(%edi), %eax
	leal	576(%edi), %ecx
	movl	$1, -28(%ebp)
	movl	%edi, %esi
	movl	%eax, -40(%ebp)
	leal	.LC54@GOTOFF(%ebx), %eax
	movl	%eax, -60(%ebp)
	movl	%ecx, -44(%ebp)
	.p2align 4,,10
	.p2align 3
.L254:
	movl	-28(%ebp), %eax
	movl	-44(%ebp), %ecx
	movl	%eax, 32(%esi)
	movl	-40(%ebp), %eax
	.p2align 4,,10
	.p2align 3
.L255:
	movl	(%esi), %edx
	addl	$36, %eax
	movl	%edx, -36(%eax)
	movl	4(%esi), %edx
	movl	%edx, -32(%eax)
	movl	8(%esi), %edx
	movl	%edx, -28(%eax)
	movl	12(%esi), %edx
	movl	%edx, -24(%eax)
	movl	16(%esi), %edx
	movl	%edx, -20(%eax)
	movl	20(%esi), %edx
	movl	%edx, -16(%eax)
	movl	24(%esi), %edx
	movl	%edx, -12(%eax)
	movl	28(%esi), %edx
	movl	%edx, -8(%eax)
	movl	32(%esi), %edx
	movl	%edx, -4(%eax)
	cmpl	%eax, %ecx
	jne	.L255
	movl	20(%esi), %eax
	cmpl	$2, %eax
	je	.L256
	jg	.L257
	testl	%eax, %eax
	je	.L258
	cmpl	$1, %eax
	jne	.L260
	subl	$8, %esp
	pushl	(%esi)
	fildl	4(%esi)
	leal	.LC52@GOTOFF(%ebx), %eax
	fmuls	.LC50@GOTOFF(%ebx)
	fmuls	.LC19@GOTOFF(%ebx)
	subl	$8, %esp
	fstpl	(%esp)
	pushl	-28(%ebp)
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$32, %esp
.L260:
	movl	16(%esi), %edi
	cmpl	$1, %edi
	je	.L292
.L262:
	subl	$4, %esp
	leal	.LC56@GOTOFF(%ebx), %eax
	pushl	%edi
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$16, %esp
.L263:
	call	sem_init@PLT
	subl	$12, %esp
	pushl	%edi
	call	begin_parallel@PLT
	movl	-36(%ebp), %eax
	movl	(%eax), %eax
	leal	(%eax,%eax,8), %edi
	leal	(%esi,%edi,4), %edi
	movl	%eax, 24(%edi)
	movl	%edi, (%esp)
	call	memop
	call	barrier@PLT
	call	end_parallel@PLT
	call	sem_deinit@PLT
	addl	$1, -28(%ebp)
	addl	$16, %esp
	movl	-28(%ebp), %eax
	cmpl	%eax, nrofrep@GOTOFF(%ebx)
	jge	.L254
	movl	%esi, %edi
.L264:
	subl	$12, %esp
	pushl	%edi
	call	analyze_rep
	addl	$16, %esp
	jmp	.L252
	.p2align 4,,10
	.p2align 3
.L257:
	cmpl	$3, %eax
	jne	.L260
	subl	$8, %esp
	pushl	(%esi)
	fildl	4(%esi)
	fmuls	.LC50@GOTOFF(%ebx)
	fmuls	.LC19@GOTOFF(%ebx)
	subl	$8, %esp
	fstpl	(%esp)
	pushl	-28(%ebp)
	pushl	-60(%ebp)
	pushl	$1
	call	__printf_chk@PLT
	movl	16(%esi), %edi
	addl	$32, %esp
	cmpl	$1, %edi
	jne	.L262
.L292:
	subl	$12, %esp
	leal	.LC55@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	jmp	.L263
	.p2align 4,,10
	.p2align 3
.L256:
	subl	$8, %esp
	pushl	(%esi)
	fildl	4(%esi)
	fmuls	.LC50@GOTOFF(%ebx)
	fmuls	.LC19@GOTOFF(%ebx)
	subl	$8, %esp
	fstpl	(%esp)
	pushl	-28(%ebp)
	pushl	-56(%ebp)
	pushl	$1
	call	__printf_chk@PLT
	addl	$32, %esp
	jmp	.L260
	.p2align 4,,10
	.p2align 3
.L258:
	subl	$8, %esp
	pushl	(%esi)
	fildl	4(%esi)
	leal	.LC51@GOTOFF(%ebx), %eax
	fmuls	.LC50@GOTOFF(%ebx)
	fmuls	.LC19@GOTOFF(%ebx)
	subl	$8, %esp
	fstpl	(%esp)
	pushl	-28(%ebp)
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$32, %esp
	jmp	.L260
.L290:
	cmpl	%esi, -28(%ebp)
	jle	.L284
	leal	4(%edi,%edx), %edi
	pushl	%ecx
	addl	$1, %esi
	pushl	$10
	pushl	$0
	pushl	(%edi)
	call	strtol@PLT
	addl	$16, %esp
	movl	%eax, nrofrep@GOTOFF(%ebx)
	movl	(%edi), %eax
	movzbl	1(%eax), %eax
	jmp	.L251
.L288:
	leal	1(%eax), %esi
	cmpl	%esi, -28(%ebp)
	jle	.L243
	movl	-32(%ebp), %eax
	leal	(%eax,%esi,4), %edi
	pushl	%eax
	pushl	$10
	pushl	$0
	pushl	(%edi)
	call	strtol@PLT
	movl	-36(%ebp), %ecx
	movl	(%edi), %edx
	addl	$16, %esp
	movl	%eax, (%ecx)
	movl	%esi, %eax
	movzbl	1(%edx), %ecx
	jmp	.L238
.L287:
	cmpl	%esi, -28(%ebp)
	jle	.L243
	movl	-32(%ebp), %eax
	pushl	%edx
	pushl	$10
	leal	4(%eax,%edi), %edi
	pushl	$0
	pushl	(%edi)
	call	strtol@PLT
	movl	-36(%ebp), %ecx
	movl	(%edi), %edx
	addl	$16, %esp
	movl	%eax, 16(%ecx)
	movl	%esi, %eax
	movzbl	1(%edx), %ecx
	jmp	.L236
.L289:
	movl	-32(%ebp), %eax
	leal	(%eax,%esi,4), %edi
	pushl	%eax
	pushl	$10
	pushl	$0
	pushl	(%edi)
	call	strtol@PLT
	movl	(%edi), %edx
	addl	$16, %esp
	movl	%eax, -48(%ebp)
	movl	%esi, %eax
	movzbl	1(%edx), %ecx
.L240:
	cmpb	$110, %cl
	jne	.L242
	leal	1(%eax), %esi
	cmpl	%esi, -28(%ebp)
	jle	.L243
	movl	-32(%ebp), %eax
	leal	(%eax,%esi,4), %edi
	pushl	%eax
	pushl	$10
	pushl	$0
	pushl	(%edi)
	call	strtol@PLT
	movl	-36(%ebp), %ecx
	movl	(%edi), %edx
	addl	$16, %esp
	movl	%eax, 4(%ecx)
	movzbl	1(%edx), %ecx
	movl	%esi, %eax
.L242:
	cmpb	$114, %cl
	jne	.L245
	leal	1(%eax), %esi
	cmpl	%esi, -28(%ebp)
	jle	.L243
	movl	-32(%ebp), %eax
	leal	(%eax,%esi,4), %edi
	pushl	%eax
	pushl	$10
	pushl	$0
	pushl	(%edi)
	call	strtol@PLT
	movl	-36(%ebp), %ecx
	movl	(%edi), %edx
	addl	$16, %esp
	movl	%eax, 8(%ecx)
	movzbl	1(%edx), %ecx
	movl	%esi, %eax
.L245:
	cmpb	$105, %cl
	jne	.L247
	leal	1(%eax), %esi
	cmpl	%esi, -28(%ebp)
	jle	.L243
	movl	-32(%ebp), %eax
	leal	(%eax,%esi,4), %edi
	pushl	%eax
	pushl	$10
	pushl	$0
	pushl	(%edi)
	call	strtol@PLT
	movl	-36(%ebp), %ecx
	movl	(%edi), %edx
	addl	$16, %esp
	movl	%eax, 12(%ecx)
	movzbl	1(%edx), %ecx
	movl	%esi, %eax
.L247:
	cmpb	$111, %cl
	jne	.L249
	movl	$1, chartrev@GOTOFF(%ebx)
	movzbl	1(%edx), %ecx
.L249:
	leal	1(%eax), %esi
	cmpb	$97, %cl
	jne	.L243
	cmpl	%esi, -28(%ebp)
	jle	.L293
	movl	%esi, %eax
	leal	1(%esi), %esi
	jmp	.L243
.L293:
	movl	-32(%ebp), %edi
	movl	(%edi,%eax,4), %eax
	cmpb	$116, 1(%eax)
	jne	.L235
	jmp	.L284
.L291:
	movl	-32(%ebp), %eax
	pushl	%edx
	pushl	%edx
	pushl	$0
	pushl	(%eax,%esi,4)
	addl	$1, %esi
	call	strtod@PLT
	addl	$16, %esp
	fstpl	tic@GOTOFF(%ebx)
	jmp	.L235
.L286:
	movl	-32(%ebp), %eax
	pushl	%ecx
	pushl	(%eax)
	leal	.LC35@GOTOFF(%ebx), %eax
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	leal	.LC36@GOTOFF(%ebx), %eax
	movl	%eax, (%esp)
	call	puts@PLT
	leal	.LC37@GOTOFF(%ebx), %eax
	movl	%eax, (%esp)
	call	puts@PLT
	leal	.LC38@GOTOFF(%ebx), %eax
	movl	%eax, (%esp)
	call	puts@PLT
	leal	.LC39@GOTOFF(%ebx), %eax
	movl	%eax, (%esp)
	call	puts@PLT
	leal	.LC40@GOTOFF(%ebx), %eax
	movl	%eax, (%esp)
	call	puts@PLT
	addl	$12, %esp
	leal	.LC41@GOTOFF(%ebx), %eax
	pushl	$3
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$12, %esp
	leal	.LC42@GOTOFF(%ebx), %eax
	pushl	$1
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$12, %esp
	leal	.LC43@GOTOFF(%ebx), %eax
	pushl	$20
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	leal	.LC44@GOTOFF(%ebx), %eax
	pushl	$8388608
	pushl	$20
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$32, %esp
	leal	.LC45@GOTOFF(%ebx), %eax
	pushl	$512
	pushl	$6
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$12, %esp
	leal	.LC46@GOTOFF(%ebx), %eax
	pushl	$16
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	leal	.LC47@GOTOFF(%ebx), %eax
	movl	%eax, (%esp)
	call	puts@PLT
	leal	.LC48@GOTOFF(%ebx), %eax
	pushl	4+tic@GOTOFF(%ebx)
	pushl	tic@GOTOFF(%ebx)
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$20, %esp
	pushl	$2
	call	exit@PLT
	.cfi_endproc
.LFE70:
	.size	main, .-main
	.globl	nrofrep
	.data
	.align 4
	.type	nrofrep, @object
	.size	nrofrep, 4
nrofrep:
	.long	3
	.globl	shared
	.bss
	.align 4
	.type	shared, @object
	.size	shared, 4
shared:
	.zero	4
	.globl	tic
	.align 8
	.type	tic, @object
	.size	tic, 8
tic:
	.zero	8
	.globl	chartrev
	.align 4
	.type	chartrev, @object
	.size	chartrev, 4
chartrev:
	.zero	4
	.globl	strdr
	.data
	.align 32
	.type	strdr, @object
	.size	strdr, 76
strdr:
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.long	8
	.long	9
	.long	10
	.long	11
	.long	12
	.long	13
	.long	14
	.long	15
	.long	16
	.long	32
	.long	64
	.long	-1
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC18:
	.long	1149239296
	.align 4
.LC19:
	.long	981467136
	.align 4
.LC21:
	.long	1233125376
	.align 4
.LC25:
	.long	1061158912
	.align 4
.LC28:
	.long	1120403456
	.align 4
.LC50:
	.long	1090519040
	.section	.text.__x86.get_pc_thunk.bx,"axG",@progbits,__x86.get_pc_thunk.bx,comdat
	.globl	__x86.get_pc_thunk.bx
	.hidden	__x86.get_pc_thunk.bx
	.type	__x86.get_pc_thunk.bx, @function
__x86.get_pc_thunk.bx:
.LFB77:
	.cfi_startproc
	movl	(%esp), %ebx
	ret
	.cfi_endproc
.LFE77:
	.section	.text.__x86.get_pc_thunk.bp,"axG",@progbits,__x86.get_pc_thunk.bp,comdat
	.globl	__x86.get_pc_thunk.bp
	.hidden	__x86.get_pc_thunk.bp
	.type	__x86.get_pc_thunk.bp, @function
__x86.get_pc_thunk.bp:
.LFB78:
	.cfi_startproc
	movl	(%esp), %ebp
	ret
	.cfi_endproc
.LFE78:
	.hidden	__stack_chk_fail_local
	.ident	"GCC: (Ubuntu 11.3.0-1ubuntu1~22.04) 11.3.0"
	.section	.note.GNU-stack,"",@progbits
