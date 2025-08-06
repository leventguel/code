	.file	"fcomp.c"
	.text
	.p2align 4
	.globl	do_nothing
	.type	do_nothing, @function
do_nothing:
.LFB24:
	.cfi_startproc
	ret
	.cfi_endproc
.LFE24:
	.size	do_nothing, .-do_nothing
	.p2align 4
	.globl	set_fpu_double
	.type	set_fpu_double, @function
set_fpu_double:
.LFB25:
	.cfi_startproc
	subl	$28, %esp
	.cfi_def_cfa_offset 32
	movl	%gs:20, %eax
	movl	%eax, 12(%esp)
	xorl	%eax, %eax
	movl	$639, 8(%esp)
#APP
# 11 "fcomp.c" 1
	fldcw 8(%esp)
# 0 "" 2
#NO_APP
	movl	12(%esp), %eax
	subl	%gs:20, %eax
	jne	.L6
	addl	$28, %esp
	.cfi_remember_state
	.cfi_def_cfa_offset 4
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail_local
	.cfi_endproc
.LFE25:
	.size	set_fpu_double, .-set_fpu_double
	.p2align 4
	.globl	recip
	.type	recip, @function
recip:
.LFB26:
	.cfi_startproc
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
	fildl	4(%esp)
	fld1
	fdivp	%st, %st(1)
	movl	rcnt@GOTOFF(%eax), %edx
	addl	$1, %edx
	movl	%edx, rcnt@GOTOFF(%eax)
	ret
	.cfi_endproc
.LFE26:
	.size	recip, .-recip
	.p2align 4
	.globl	dequal
	.type	dequal, @function
dequal:
.LFB27:
	.cfi_startproc
	fldl	4(%esp)
	fldl	12(%esp)
	xorl	%eax, %eax
	movl	$0, %edx
	fucomip	%st(1), %st
	fstp	%st(0)
	setnp	%al
	cmovne	%edx, %eax
	ret
	.cfi_endproc
.LFE27:
	.size	dequal, .-dequal
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"test1 t1: r1 %f %c= r2 %f\n"
.LC2:
	.string	"test1 t2: r1 %f %c= r2 %f\n"
	.text
	.p2align 4
	.globl	test1
	.type	test1, @function
test1:
.LFB28:
	.cfi_startproc
	pushl	%esi
	.cfi_def_cfa_offset 8
	.cfi_offset 6, -8
	pushl	%ebx
	.cfi_def_cfa_offset 12
	.cfi_offset 3, -12
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	subl	$24, %esp
	.cfi_def_cfa_offset 36
	movl	36(%esp), %ecx
	pushl	%ecx
	.cfi_def_cfa_offset 40
	call	recip
	movl	%ecx, (%esp)
	fstpl	8(%esp)
	call	recip
	subl	$8, %esp
	.cfi_def_cfa_offset 48
	fstl	(%esp)
	fstpl	24(%esp)
	pushl	20(%esp)
	.cfi_def_cfa_offset 52
	pushl	20(%esp)
	.cfi_def_cfa_offset 56
	call	dequal
	fldl	32(%esp)
	fldl	24(%esp)
	addl	$24, %esp
	.cfi_def_cfa_offset 32
	movl	%eax, %esi
	fucomip	%st(1), %st
	jp	.L15
	movl	$61, %eax
	jne	.L15
.L10:
	subl	$12, %esp
	.cfi_def_cfa_offset 44
	fstl	(%esp)
	fstpl	20(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 48
	leal	.LC1@GOTOFF(%ebx), %eax
	pushl	20(%esp)
	.cfi_def_cfa_offset 52
	pushl	20(%esp)
	.cfi_def_cfa_offset 56
	pushl	%eax
	.cfi_def_cfa_offset 60
	pushl	$1
	.cfi_def_cfa_offset 64
	call	__printf_chk@PLT
	addl	$20, %esp
	.cfi_def_cfa_offset 44
	cmpl	$1, %esi
	fldl	20(%esp)
	sbbl	%eax, %eax
	andl	$-28, %eax
	addl	$61, %eax
	fstpl	(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 48
	leal	.LC2@GOTOFF(%ebx), %eax
	pushl	20(%esp)
	.cfi_def_cfa_offset 52
	pushl	20(%esp)
	.cfi_def_cfa_offset 56
	pushl	%eax
	.cfi_def_cfa_offset 60
	pushl	$1
	.cfi_def_cfa_offset 64
	call	__printf_chk@PLT
	addl	$52, %esp
	.cfi_def_cfa_offset 12
	popl	%ebx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
	popl	%esi
	.cfi_restore 6
	.cfi_def_cfa_offset 4
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -12
	.cfi_offset 6, -8
	movl	$33, %eax
	jmp	.L10
	.cfi_endproc
.LFE28:
	.size	test1, .-test1
	.section	.rodata.str1.1
.LC3:
	.string	"test2 t1: r1 %f %c= 1.0/10.0\n"
	.text
	.p2align 4
	.globl	test2
	.type	test2, @function
test2:
.LFB29:
	.cfi_startproc
	pushl	%ebx
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	subl	$12, %esp
	.cfi_def_cfa_offset 20
	pushl	20(%esp)
	.cfi_def_cfa_offset 24
	call	recip
	fildl	24(%esp)
	fdivrs	.LC0@GOTOFF(%ebx)
	popl	%eax
	.cfi_def_cfa_offset 20
	popl	%edx
	.cfi_def_cfa_offset 16
	fucomip	%st(1), %st
	jp	.L21
	movl	$61, %eax
	jne	.L21
.L18:
	subl	$12, %esp
	.cfi_def_cfa_offset 28
	pushl	%eax
	.cfi_def_cfa_offset 32
	leal	.LC3@GOTOFF(%ebx), %eax
	subl	$8, %esp
	.cfi_def_cfa_offset 40
	fstpl	(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 44
	pushl	$1
	.cfi_def_cfa_offset 48
	call	__printf_chk@PLT
	addl	$40, %esp
	.cfi_def_cfa_offset 8
	popl	%ebx
	.cfi_restore 3
	.cfi_def_cfa_offset 4
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -8
	movl	$33, %eax
	jmp	.L18
	.cfi_endproc
.LFE29:
	.size	test2, .-test2
	.p2align 4
	.globl	recip_l
	.type	recip_l, @function
recip_l:
.LFB30:
	.cfi_startproc
	fildl	4(%esp)
	fld1
	fdivp	%st, %st(1)
	ret
	.cfi_endproc
.LFE30:
	.size	recip_l, .-recip_l
	.p2align 4
	.globl	dlequal
	.type	dlequal, @function
dlequal:
.LFB31:
	.cfi_startproc
	fldt	4(%esp)
	xorl	%eax, %eax
	movl	$0, %edx
	fldt	16(%esp)
	fucomip	%st(1), %st
	fstp	%st(0)
	setnp	%al
	cmovne	%edx, %eax
	ret
	.cfi_endproc
.LFE31:
	.size	dlequal, .-dlequal
	.section	.rodata.str1.1
.LC4:
	.string	"test3 t1: r1 %f %c= r2 %f\n"
.LC5:
	.string	"test3 t2: r1 %f %c= r2 %f\n"
.LC6:
	.string	"test3 t3: r1 %f %c= 1.0/10.0\n"
	.text
	.p2align 4
	.globl	test3
	.type	test3, @function
test3:
.LFB32:
	.cfi_startproc
	pushl	%esi
	.cfi_def_cfa_offset 8
	.cfi_offset 6, -8
	pushl	%ebx
	.cfi_def_cfa_offset 12
	.cfi_offset 3, -12
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	subl	$20, %esp
	.cfi_def_cfa_offset 32
	pushl	32(%esp)
	.cfi_def_cfa_offset 36
	call	recip_l
	subl	$20, %esp
	.cfi_def_cfa_offset 56
	fld	%st(0)
	fstpt	12(%esp)
	fld	%st(0)
	fstpt	(%esp)
	fstpt	24(%esp)
	call	dlequal
	fldt	24(%esp)
	addl	$12, %esp
	.cfi_def_cfa_offset 44
	movl	$33, %edx
	movl	%eax, %esi
	movl	$61, %eax
	fstl	12(%esp)
	fldl	12(%esp)
	fxch	%st(1)
	fucomip	%st(0), %st
	cmovp	%edx, %eax
	fstl	(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 48
	leal	.LC4@GOTOFF(%ebx), %eax
	subl	$8, %esp
	.cfi_def_cfa_offset 56
	fstl	(%esp)
	fstpl	24(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 60
	pushl	$1
	.cfi_def_cfa_offset 64
	call	__printf_chk@PLT
	addl	$20, %esp
	.cfi_def_cfa_offset 44
	cmpl	$1, %esi
	fldl	12(%esp)
	sbbl	%esi, %esi
	leal	.LC5@GOTOFF(%ebx), %eax
	andl	$-28, %esi
	addl	$61, %esi
	fstl	(%esp)
	pushl	%esi
	.cfi_def_cfa_offset 48
	subl	$8, %esp
	.cfi_def_cfa_offset 56
	fstl	(%esp)
	fstpl	24(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 60
	pushl	$1
	.cfi_def_cfa_offset 64
	call	__printf_chk@PLT
	addl	$20, %esp
	.cfi_def_cfa_offset 44
	leal	.LC6@GOTOFF(%ebx), %eax
	pushl	%esi
	.cfi_def_cfa_offset 48
	fldl	16(%esp)
	subl	$8, %esp
	.cfi_def_cfa_offset 56
	fstpl	(%esp)
	pushl	%eax
	.cfi_def_cfa_offset 60
	pushl	$1
	.cfi_def_cfa_offset 64
	call	__printf_chk@PLT
	addl	$52, %esp
	.cfi_def_cfa_offset 12
	popl	%ebx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
	popl	%esi
	.cfi_restore 6
	.cfi_def_cfa_offset 4
	ret
	.cfi_endproc
.LFE32:
	.size	test3, .-test3
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align 4
.LC7:
	.string	"A long double on this machine requires %d bytes\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB33:
	.cfi_startproc
	leal	4(%esp), %ecx
	.cfi_def_cfa 1, 0
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	movl	%esp, %ebp
	.cfi_escape 0x10,0x5,0x2,0x75,0
	pushl	%ebx
	.cfi_escape 0x10,0x3,0x2,0x75,0x7c
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	cmpl	$1, (%ecx)
	pushl	%ecx
	.cfi_escape 0xf,0x3,0x75,0x78,0x6
	jle	.L32
	call	set_fpu_double
.L32:
	subl	$12, %esp
	pushl	$10
	call	test1
	movl	$10, (%esp)
	call	test2
	movl	$10, (%esp)
	call	test3
	addl	$12, %esp
	leal	.LC7@GOTOFF(%ebx), %eax
	pushl	$12
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
	addl	$16, %esp
	leal	-8(%ebp), %esp
	xorl	%eax, %eax
	popl	%ecx
	.cfi_restore 1
	.cfi_def_cfa 1, 0
	popl	%ebx
	.cfi_restore 3
	popl	%ebp
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE33:
	.size	main, .-main
	.globl	rlcnt
	.bss
	.align 4
	.type	rlcnt, @object
	.size	rlcnt, 4
rlcnt:
	.zero	4
	.globl	rcnt
	.align 4
	.type	rcnt, @object
	.size	rcnt, 4
rcnt:
	.zero	4
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353216
	.section	.text.__x86.get_pc_thunk.ax,"axG",@progbits,__x86.get_pc_thunk.ax,comdat
	.globl	__x86.get_pc_thunk.ax
	.hidden	__x86.get_pc_thunk.ax
	.type	__x86.get_pc_thunk.ax, @function
__x86.get_pc_thunk.ax:
.LFB34:
	.cfi_startproc
	movl	(%esp), %eax
	ret
	.cfi_endproc
.LFE34:
	.section	.text.__x86.get_pc_thunk.bx,"axG",@progbits,__x86.get_pc_thunk.bx,comdat
	.globl	__x86.get_pc_thunk.bx
	.hidden	__x86.get_pc_thunk.bx
	.type	__x86.get_pc_thunk.bx, @function
__x86.get_pc_thunk.bx:
.LFB35:
	.cfi_startproc
	movl	(%esp), %ebx
	ret
	.cfi_endproc
.LFE35:
	.hidden	__stack_chk_fail_local
	.ident	"GCC: (Ubuntu 11.3.0-1ubuntu1~22.04) 11.3.0"
	.section	.note.GNU-stack,"",@progbits
