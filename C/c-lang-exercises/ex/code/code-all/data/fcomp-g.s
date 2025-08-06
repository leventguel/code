	.file	"fcomp.c"
	.text
.Ltext0:
	.file 0 "/home/inline/cex/code/code-all/data" "fcomp.c"
	.p2align 4
	.globl	do_nothing
	.type	do_nothing, @function
do_nothing:
.LFB24:
	.file 1 "fcomp.c"
	.loc 1 5 19 view -0
	.cfi_startproc
	.loc 1 5 20 view .LVU1
	ret
	.cfi_endproc
.LFE24:
	.size	do_nothing, .-do_nothing
	.p2align 4
	.globl	set_fpu_double
	.type	set_fpu_double, @function
set_fpu_double:
.LFB25:
	.loc 1 9 23 view -0
	.cfi_startproc
	subl	$28, %esp
	.cfi_def_cfa_offset 32
	.loc 1 9 23 is_stmt 0 view .LVU3
	movl	%gs:20, %eax
	movl	%eax, 12(%esp)
	xorl	%eax, %eax
	.loc 1 10 5 is_stmt 1 view .LVU4
	.loc 1 10 14 is_stmt 0 view .LVU5
	movl	$639, 8(%esp)
	.loc 1 11 5 is_stmt 1 view .LVU6
#APP
# 11 "fcomp.c" 1
	fldcw 8(%esp)
# 0 "" 2
	.loc 1 12 1 is_stmt 0 view .LVU7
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
.LVL0:
	.cfi_endproc
.LFE25:
	.size	set_fpu_double, .-set_fpu_double
	.p2align 4
	.globl	recip
	.type	recip, @function
recip:
.LVL1:
.LFB26:
	.loc 1 18 25 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 19 5 view .LVU9
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
	.loc 1 20 16 is_stmt 0 view .LVU10
	fildl	4(%esp)
	.loc 1 20 15 view .LVU11
	fld1
	fdivp	%st, %st(1)
	.loc 1 19 9 view .LVU12
	movl	rcnt@GOTOFF(%eax), %edx
	addl	$1, %edx
	movl	%edx, rcnt@GOTOFF(%eax)
	.loc 1 20 5 is_stmt 1 view .LVU13
	.loc 1 21 1 is_stmt 0 view .LVU14
	ret
	.cfi_endproc
.LFE26:
	.size	recip, .-recip
	.p2align 4
	.globl	dequal
	.type	dequal, @function
dequal:
.LVL2:
.LFB27:
	.loc 1 23 32 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 24 5 view .LVU16
	.loc 1 24 13 is_stmt 0 view .LVU17
	fldl	4(%esp)
	fldl	12(%esp)
	xorl	%eax, %eax
	movl	$0, %edx
	fucomip	%st(1), %st
	fstp	%st(0)
	setnp	%al
	cmovne	%edx, %eax
	.loc 1 25 1 view .LVU18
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
.LVL3:
.LFB28:
	.loc 1 27 23 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 28 5 view .LVU20
	.loc 1 29 5 view .LVU21
	.loc 1 31 5 view .LVU22
	.loc 1 27 23 is_stmt 0 view .LVU23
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
	.loc 1 27 23 view .LVU24
	movl	36(%esp), %ecx
	.loc 1 31 10 view .LVU25
	pushl	%ecx
	.cfi_def_cfa_offset 40
	call	recip
.LVL4:
	.loc 1 32 5 is_stmt 1 view .LVU26
	.loc 1 32 10 is_stmt 0 view .LVU27
	movl	%ecx, (%esp)
	.loc 1 31 10 view .LVU28
	fstpl	8(%esp)
.LVL5:
	.loc 1 32 10 view .LVU29
	call	recip
.LVL6:
	.loc 1 33 5 is_stmt 1 view .LVU30
	.loc 1 34 5 view .LVU31
	.loc 1 34 10 is_stmt 0 view .LVU32
	subl	$8, %esp
	.cfi_def_cfa_offset 48
	fstl	(%esp)
	fstpl	24(%esp)
	pushl	20(%esp)
	.cfi_def_cfa_offset 52
	pushl	20(%esp)
	.cfi_def_cfa_offset 56
	call	dequal
.LVL7:
	.loc 1 35 5 view .LVU33
	fldl	32(%esp)
	fldl	24(%esp)
	addl	$24, %esp
	.cfi_def_cfa_offset 32
	.loc 1 34 10 view .LVU34
	movl	%eax, %esi
.LVL8:
	.loc 1 35 5 is_stmt 1 view .LVU35
	fucomip	%st(1), %st
	jp	.L15
	movl	$61, %eax
.LVL9:
	.loc 1 35 5 is_stmt 0 view .LVU36
	jne	.L15
.L10:
.LVL10:
.LBB16:
.LBI16:
	.file 2 "/usr/include/bits/stdio2.h"
	.loc 2 110 1 is_stmt 1 discriminator 4 view .LVU37
.LBB17:
	.loc 2 112 3 discriminator 4 view .LVU38
	.loc 2 112 10 is_stmt 0 discriminator 4 view .LVU39
	subl	$12, %esp
	.cfi_def_cfa_offset 44
	fstl	(%esp)
	fstpl	20(%esp)
.LVL11:
	.loc 2 112 10 discriminator 4 view .LVU40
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
.LVL12:
	.loc 2 112 10 discriminator 4 view .LVU41
.LBE17:
.LBE16:
	.loc 1 36 5 is_stmt 1 discriminator 4 view .LVU42
	addl	$20, %esp
	.cfi_def_cfa_offset 44
	cmpl	$1, %esi
.LBB18:
.LBB19:
	.loc 2 112 10 is_stmt 0 discriminator 4 view .LVU43
	fldl	20(%esp)
.LBE19:
.LBE18:
	.loc 1 36 5 discriminator 4 view .LVU44
	sbbl	%eax, %eax
	andl	$-28, %eax
	addl	$61, %eax
.LVL13:
.LBB21:
.LBI18:
	.loc 2 110 1 is_stmt 1 discriminator 4 view .LVU45
.LBB20:
	.loc 2 112 3 discriminator 4 view .LVU46
	.loc 2 112 10 is_stmt 0 discriminator 4 view .LVU47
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
.LVL14:
	.loc 2 112 10 discriminator 4 view .LVU48
.LBE20:
.LBE21:
	.loc 1 37 1 discriminator 4 view .LVU49
	addl	$52, %esp
	.cfi_def_cfa_offset 12
	popl	%ebx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
	popl	%esi
	.cfi_restore 6
	.cfi_def_cfa_offset 4
.LVL15:
	.loc 1 37 1 discriminator 4 view .LVU50
	ret
.LVL16:
	.p2align 4,,10
	.p2align 3
.L15:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -12
	.cfi_offset 6, -8
	.loc 1 35 5 view .LVU51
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
.LVL17:
.LFB29:
	.loc 1 41 23 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 42 5 view .LVU53
	.loc 1 43 5 view .LVU54
	.loc 1 44 5 view .LVU55
	.loc 1 41 23 is_stmt 0 view .LVU56
	pushl	%ebx
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	subl	$12, %esp
	.cfi_def_cfa_offset 20
	.loc 1 44 10 view .LVU57
	pushl	20(%esp)
	.cfi_def_cfa_offset 24
	call	recip
.LVL18:
	.loc 1 45 5 is_stmt 1 view .LVU58
	.loc 1 46 5 view .LVU59
	.loc 1 45 21 is_stmt 0 view .LVU60
	fildl	24(%esp)
.LVL19:
	.loc 1 45 20 view .LVU61
	fdivrs	.LC0@GOTOFF(%ebx)
	.loc 1 46 5 view .LVU62
	popl	%eax
	.cfi_def_cfa_offset 20
	popl	%edx
	.cfi_def_cfa_offset 16
	fucomip	%st(1), %st
	jp	.L21
	movl	$61, %eax
	jne	.L21
.L18:
.LVL20:
.LBB22:
.LBI22:
	.loc 2 110 1 is_stmt 1 discriminator 4 view .LVU63
.LBB23:
	.loc 2 112 3 discriminator 4 view .LVU64
	.loc 2 112 10 is_stmt 0 discriminator 4 view .LVU65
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
.LVL21:
	.loc 2 112 10 discriminator 4 view .LVU66
.LBE23:
.LBE22:
	.loc 1 47 1 discriminator 4 view .LVU67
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
	.loc 1 46 5 view .LVU68
	movl	$33, %eax
	jmp	.L18
	.cfi_endproc
.LFE29:
	.size	test2, .-test2
	.p2align 4
	.globl	recip_l
	.type	recip_l, @function
recip_l:
.LVL22:
.LFB30:
	.loc 1 53 32 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 54 5 view .LVU70
	.loc 1 54 16 is_stmt 0 view .LVU71
	fildl	4(%esp)
	.loc 1 54 15 view .LVU72
	fld1
	fdivp	%st, %st(1)
	.loc 1 55 1 view .LVU73
	ret
	.cfi_endproc
.LFE30:
	.size	recip_l, .-recip_l
	.p2align 4
	.globl	dlequal
	.type	dlequal, @function
dlequal:
.LVL23:
.LFB31:
	.loc 1 59 43 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 60 5 view .LVU75
	.loc 1 60 13 is_stmt 0 view .LVU76
	fldt	4(%esp)
	xorl	%eax, %eax
	movl	$0, %edx
	fldt	16(%esp)
	fucomip	%st(1), %st
	fstp	%st(0)
	setnp	%al
	cmovne	%edx, %eax
	.loc 1 61 1 view .LVU77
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
.LVL24:
.LFB32:
	.loc 1 63 23 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 63 23 is_stmt 0 view .LVU79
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
	.loc 1 64 5 is_stmt 1 view .LVU80
	.loc 1 65 5 view .LVU81
	.loc 1 67 5 view .LVU82
	.loc 1 67 10 is_stmt 0 view .LVU83
	pushl	32(%esp)
	.cfi_def_cfa_offset 36
	call	recip_l
.LVL25:
	subl	$20, %esp
	.cfi_def_cfa_offset 56
.LVL26:
	.loc 1 68 5 is_stmt 1 view .LVU84
	.loc 1 69 5 view .LVU85
	.loc 1 70 5 view .LVU86
	.loc 1 70 10 is_stmt 0 view .LVU87
	fld	%st(0)
	.loc 1 70 10 view .LVU88
	fstpt	12(%esp)
	fld	%st(0)
	.loc 1 70 10 view .LVU89
	fstpt	(%esp)
	fstpt	24(%esp)
	call	dlequal
.LVL27:
	.loc 1 72 5 view .LVU90
	fldt	24(%esp)
	.loc 1 70 10 view .LVU91
	addl	$12, %esp
	.cfi_def_cfa_offset 44
	.loc 1 72 5 view .LVU92
	movl	$33, %edx
	.loc 1 70 10 view .LVU93
	movl	%eax, %esi
.LVL28:
	.loc 1 71 5 is_stmt 1 view .LVU94
	.loc 1 72 5 view .LVU95
	movl	$61, %eax
.LVL29:
	.loc 1 72 5 is_stmt 0 view .LVU96
	fstl	12(%esp)
.LVL30:
	.loc 1 72 5 view .LVU97
	fldl	12(%esp)
.LVL31:
	.loc 1 72 5 view .LVU98
	fxch	%st(1)
	fucomip	%st(0), %st
	cmovp	%edx, %eax
.LVL32:
.LBB24:
.LBI24:
	.loc 2 110 1 is_stmt 1 view .LVU99
.LBB25:
	.loc 2 112 3 view .LVU100
	.loc 2 112 10 is_stmt 0 view .LVU101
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
.LVL33:
	.loc 2 112 10 view .LVU102
.LBE25:
.LBE24:
	.loc 1 74 5 is_stmt 1 view .LVU103
	addl	$20, %esp
	.cfi_def_cfa_offset 44
	cmpl	$1, %esi
.LBB26:
.LBB27:
	.loc 2 112 10 is_stmt 0 view .LVU104
	fldl	12(%esp)
.LBE27:
.LBE26:
	.loc 1 74 5 view .LVU105
	sbbl	%esi, %esi
.LVL34:
.LBB30:
.LBB28:
	.loc 2 112 10 view .LVU106
	leal	.LC5@GOTOFF(%ebx), %eax
.LBE28:
.LBE30:
	.loc 1 74 5 view .LVU107
	andl	$-28, %esi
	addl	$61, %esi
.LVL35:
.LBB31:
.LBI26:
	.loc 2 110 1 is_stmt 1 view .LVU108
.LBB29:
	.loc 2 112 3 view .LVU109
	.loc 2 112 10 is_stmt 0 view .LVU110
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
.LVL36:
	.loc 2 112 10 view .LVU111
.LBE29:
.LBE31:
	.loc 1 76 5 is_stmt 1 view .LVU112
.LBB32:
.LBI32:
	.loc 2 110 1 view .LVU113
.LBB33:
	.loc 2 112 3 view .LVU114
	.loc 2 112 10 is_stmt 0 view .LVU115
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
.LVL37:
	.loc 2 112 10 view .LVU116
.LBE33:
.LBE32:
	.loc 1 78 1 view .LVU117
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
.LVL38:
.LFB33:
	.loc 1 80 34 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 81 5 view .LVU119
	.loc 1 85 5 view .LVU120
	.loc 1 80 34 is_stmt 0 view .LVU121
	leal	4(%esp), %ecx
	.cfi_def_cfa 1, 0
.LVL39:
	.loc 1 80 34 view .LVU122
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	movl	%esp, %ebp
	.cfi_escape 0x10,0x5,0x2,0x75,0
	pushl	%ebx
	.cfi_escape 0x10,0x3,0x2,0x75,0x7c
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	.loc 1 85 8 view .LVU123
	cmpl	$1, (%ecx)
	.loc 1 80 34 view .LVU124
	pushl	%ecx
	.cfi_escape 0xf,0x3,0x75,0x78,0x6
	.loc 1 85 8 view .LVU125
	jle	.L32
	.loc 1 86 2 is_stmt 1 view .LVU126
	call	set_fpu_double
.LVL40:
.L32:
	.loc 1 87 5 view .LVU127
	subl	$12, %esp
	pushl	$10
	call	test1
.LVL41:
	.loc 1 89 5 view .LVU128
	movl	$10, (%esp)
	call	test2
.LVL42:
	.loc 1 91 5 view .LVU129
	movl	$10, (%esp)
	call	test3
.LVL43:
	.loc 1 93 5 view .LVU130
.LBB34:
.LBI34:
	.loc 2 110 1 view .LVU131
.LBB35:
	.loc 2 112 3 view .LVU132
	.loc 2 112 10 is_stmt 0 view .LVU133
	addl	$12, %esp
	leal	.LC7@GOTOFF(%ebx), %eax
	pushl	$12
	pushl	%eax
	pushl	$1
	call	__printf_chk@PLT
.LVL44:
	.loc 2 112 10 view .LVU134
.LBE35:
.LBE34:
	.loc 1 94 5 is_stmt 1 view .LVU135
	.loc 1 95 1 is_stmt 0 view .LVU136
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
	.text
.Letext0:
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x501
	.value	0x5
	.byte	0x1
	.byte	0x4
	.long	.Ldebug_abbrev0
	.uleb128 0xf
	.long	.LASF29
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.long	.LLRL21
	.long	0
	.long	.Ldebug_line0
	.uleb128 0x2
	.byte	0xc
	.byte	0x4
	.long	.LASF2
	.uleb128 0x2
	.byte	0x8
	.byte	0x4
	.long	.LASF3
	.uleb128 0x10
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.long	.LASF4
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.long	.LASF5
	.uleb128 0x11
	.long	0x42
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.long	.LASF6
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.long	.LASF7
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.long	.LASF8
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.long	.LASF9
	.uleb128 0x2
	.byte	0x2
	.byte	0x5
	.long	.LASF10
	.uleb128 0x12
	.long	0x34
	.uleb128 0x2
	.byte	0x8
	.byte	0x5
	.long	.LASF11
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.long	.LASF12
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.long	.LASF13
	.uleb128 0x9
	.long	0x42
	.uleb128 0xb
	.long	.LASF14
	.byte	0x10
	.long	0x71
	.uleb128 0x5
	.byte	0x3
	.long	rcnt
	.uleb128 0xb
	.long	.LASF15
	.byte	0x32
	.long	0x71
	.uleb128 0x5
	.byte	0x3
	.long	rlcnt
	.uleb128 0x13
	.long	.LASF30
	.byte	0x2
	.byte	0x5f
	.byte	0xc
	.long	0x34
	.long	0xcc
	.uleb128 0xc
	.long	0x34
	.uleb128 0xc
	.long	0xcc
	.uleb128 0xd
	.byte	0
	.uleb128 0x9
	.long	0x49
	.uleb128 0x14
	.long	0xcc
	.uleb128 0x6
	.long	.LASF18
	.byte	0x50
	.byte	0x5
	.long	0x34
	.long	.LFB33
	.long	.LFE33-.LFB33
	.uleb128 0x1
	.byte	0x9c
	.long	0x171
	.uleb128 0x5
	.long	.LASF16
	.byte	0x50
	.byte	0xe
	.long	0x34
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x15
	.long	.LASF31
	.byte	0x1
	.byte	0x50
	.byte	0x1a
	.long	0x171
	.long	.LLST19
	.long	.LVUS19
	.uleb128 0x16
	.long	.LASF17
	.byte	0x1
	.byte	0x51
	.byte	0x9
	.long	0x34
	.byte	0xa
	.uleb128 0x7
	.long	0x4dc
	.long	.LBI34
	.byte	.LVU131
	.long	.LBB34
	.long	.LBE34-.LBB34
	.byte	0x5d
	.long	0x14c
	.uleb128 0x4
	.long	0x4ed
	.long	.LLST20
	.long	.LVUS20
	.uleb128 0x1
	.long	.LVL44
	.long	0xb0
	.byte	0
	.uleb128 0x1
	.long	.LVL40
	.long	0x49b
	.uleb128 0x1
	.long	.LVL41
	.long	0x363
	.uleb128 0x1
	.long	.LVL42
	.long	0x2e5
	.uleb128 0x1
	.long	.LVL43
	.long	0x176
	.byte	0
	.uleb128 0x9
	.long	0x8b
	.uleb128 0xa
	.long	.LASF21
	.byte	0x3f
	.long	.LFB32
	.long	.LFE32-.LFB32
	.uleb128 0x1
	.byte	0x9c
	.long	0x28b
	.uleb128 0x5
	.long	.LASF17
	.byte	0x3f
	.byte	0x10
	.long	0x34
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.string	"r1"
	.byte	0x40
	.byte	0x11
	.long	0x26
	.long	.LLST10
	.long	.LVUS10
	.uleb128 0x3
	.string	"r2"
	.byte	0x40
	.byte	0x15
	.long	0x26
	.long	.LLST11
	.long	.LVUS11
	.uleb128 0x3
	.string	"t1"
	.byte	0x41
	.byte	0x9
	.long	0x34
	.long	.LLST12
	.long	.LVUS12
	.uleb128 0x3
	.string	"t2"
	.byte	0x41
	.byte	0xd
	.long	0x34
	.long	.LLST13
	.long	.LVUS13
	.uleb128 0x3
	.string	"t3"
	.byte	0x41
	.byte	0x11
	.long	0x34
	.long	.LLST14
	.long	.LVUS14
	.uleb128 0x7
	.long	0x4dc
	.long	.LBI24
	.byte	.LVU99
	.long	.LBB24
	.long	.LBE24-.LBB24
	.byte	0x48
	.long	0x220
	.uleb128 0x4
	.long	0x4ed
	.long	.LLST15
	.long	.LVUS15
	.uleb128 0x1
	.long	.LVL33
	.long	0xb0
	.byte	0
	.uleb128 0xe
	.long	0x4dc
	.long	.LBI26
	.byte	.LVU108
	.long	.LLRL16
	.byte	0x4a
	.long	0x24a
	.uleb128 0x4
	.long	0x4ed
	.long	.LLST17
	.long	.LVUS17
	.uleb128 0x1
	.long	.LVL36
	.long	0xb0
	.byte	0
	.uleb128 0x7
	.long	0x4dc
	.long	.LBI32
	.byte	.LVU113
	.long	.LBB32
	.long	.LBE32-.LBB32
	.byte	0x4c
	.long	0x278
	.uleb128 0x4
	.long	0x4ed
	.long	.LLST18
	.long	.LVUS18
	.uleb128 0x1
	.long	.LVL37
	.long	0xb0
	.byte	0
	.uleb128 0x1
	.long	.LVL25
	.long	0x2bd
	.uleb128 0x1
	.long	.LVL27
	.long	0x28b
	.byte	0
	.uleb128 0x6
	.long	.LASF19
	.byte	0x3b
	.byte	0x5
	.long	0x34
	.long	.LFB31
	.long	.LFE31-.LFB31
	.uleb128 0x1
	.byte	0x9c
	.long	0x2bd
	.uleb128 0x8
	.string	"x"
	.byte	0x3b
	.byte	0x19
	.long	0x26
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x8
	.string	"y"
	.byte	0x3b
	.byte	0x28
	.long	0x26
	.uleb128 0x2
	.byte	0x91
	.sleb128 12
	.byte	0
	.uleb128 0x6
	.long	.LASF20
	.byte	0x35
	.byte	0xd
	.long	0x26
	.long	.LFB30
	.long	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0x2e5
	.uleb128 0x5
	.long	.LASF17
	.byte	0x35
	.byte	0x19
	.long	0x34
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0
	.uleb128 0xa
	.long	.LASF22
	.byte	0x29
	.long	.LFB29
	.long	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0x363
	.uleb128 0x5
	.long	.LASF17
	.byte	0x29
	.byte	0x10
	.long	0x34
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.string	"r1"
	.byte	0x2a
	.byte	0xc
	.long	0x2d
	.long	.LLST7
	.long	.LVUS7
	.uleb128 0x3
	.string	"t1"
	.byte	0x2b
	.byte	0x9
	.long	0x34
	.long	.LLST8
	.long	.LVUS8
	.uleb128 0x7
	.long	0x4dc
	.long	.LBI22
	.byte	.LVU63
	.long	.LBB22
	.long	.LBE22-.LBB22
	.byte	0x2e
	.long	0x359
	.uleb128 0x4
	.long	0x4ed
	.long	.LLST9
	.long	.LVUS9
	.uleb128 0x1
	.long	.LVL21
	.long	0xb0
	.byte	0
	.uleb128 0x1
	.long	.LVL18
	.long	0x473
	.byte	0
	.uleb128 0xa
	.long	.LASF23
	.byte	0x1b
	.long	.LFB28
	.long	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0x441
	.uleb128 0x5
	.long	.LASF17
	.byte	0x1b
	.byte	0x10
	.long	0x34
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.string	"r1"
	.byte	0x1c
	.byte	0xc
	.long	0x2d
	.long	.LLST0
	.long	.LVUS0
	.uleb128 0x3
	.string	"r2"
	.byte	0x1c
	.byte	0x10
	.long	0x2d
	.long	.LLST1
	.long	.LVUS1
	.uleb128 0x3
	.string	"t1"
	.byte	0x1d
	.byte	0x9
	.long	0x34
	.long	.LLST2
	.long	.LVUS2
	.uleb128 0x3
	.string	"t2"
	.byte	0x1d
	.byte	0xd
	.long	0x34
	.long	.LLST3
	.long	.LVUS3
	.uleb128 0x7
	.long	0x4dc
	.long	.LBI16
	.byte	.LVU37
	.long	.LBB16
	.long	.LBE16-.LBB16
	.byte	0x23
	.long	0x3fb
	.uleb128 0x4
	.long	0x4ed
	.long	.LLST4
	.long	.LVUS4
	.uleb128 0x1
	.long	.LVL12
	.long	0xb0
	.byte	0
	.uleb128 0xe
	.long	0x4dc
	.long	.LBI18
	.byte	.LVU45
	.long	.LLRL5
	.byte	0x24
	.long	0x425
	.uleb128 0x4
	.long	0x4ed
	.long	.LLST6
	.long	.LVUS6
	.uleb128 0x1
	.long	.LVL14
	.long	0xb0
	.byte	0
	.uleb128 0x1
	.long	.LVL4
	.long	0x473
	.uleb128 0x1
	.long	.LVL6
	.long	0x473
	.uleb128 0x1
	.long	.LVL7
	.long	0x441
	.byte	0
	.uleb128 0x6
	.long	.LASF24
	.byte	0x17
	.byte	0x5
	.long	0x34
	.long	.LFB27
	.long	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x473
	.uleb128 0x8
	.string	"x"
	.byte	0x17
	.byte	0x13
	.long	0x2d
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x8
	.string	"y"
	.byte	0x17
	.byte	0x1d
	.long	0x2d
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.byte	0
	.uleb128 0x6
	.long	.LASF25
	.byte	0x12
	.byte	0x8
	.long	0x2d
	.long	.LFB26
	.long	.LFE26-.LFB26
	.uleb128 0x1
	.byte	0x9c
	.long	0x49b
	.uleb128 0x5
	.long	.LASF17
	.byte	0x12
	.byte	0x12
	.long	0x34
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0
	.uleb128 0x17
	.long	.LASF27
	.byte	0x1
	.byte	0x9
	.byte	0x6
	.long	.LFB25
	.long	.LFE25-.LFB25
	.uleb128 0x1
	.byte	0x9c
	.long	0x4ca
	.uleb128 0x18
	.long	.LASF26
	.byte	0x1
	.byte	0xa
	.byte	0xe
	.long	0x3b
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.long	.LVL0
	.long	0x4fb
	.byte	0
	.uleb128 0x19
	.long	.LASF32
	.byte	0x1
	.byte	0x5
	.byte	0x6
	.long	.LFB24
	.long	.LFE24-.LFB24
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x1a
	.long	.LASF28
	.byte	0x2
	.byte	0x6e
	.byte	0x1
	.long	0x34
	.byte	0x3
	.long	0x4fb
	.uleb128 0x1b
	.long	.LASF33
	.byte	0x2
	.byte	0x6e
	.byte	0x20
	.long	0xd1
	.uleb128 0xd
	.byte	0
	.uleb128 0x1c
	.long	.LASF34
	.long	.LASF34
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 14
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.value	0x5
	.byte	0x4
	.byte	0
	.long	0
.Ldebug_loc0:
.LVUS19:
	.uleb128 0
	.uleb128 .LVU122
	.uleb128 .LVU122
	.uleb128 .LVU127
	.uleb128 .LVU127
	.uleb128 0
.LLST19:
	.byte	0x6
	.long	.LVL38
	.byte	0x4
	.uleb128 .LVL38-.LVL38
	.uleb128 .LVL39-.LVL38
	.uleb128 0x2
	.byte	0x91
	.sleb128 4
	.byte	0x4
	.uleb128 .LVL39-.LVL38
	.uleb128 .LVL40-1-.LVL38
	.uleb128 0x2
	.byte	0x71
	.sleb128 4
	.byte	0x4
	.uleb128 .LVL40-1-.LVL38
	.uleb128 .LFE33-.LVL38
	.uleb128 0x2
	.byte	0x91
	.sleb128 4
	.byte	0
.LVUS20:
	.uleb128 .LVU131
	.uleb128 .LVU134
.LLST20:
	.byte	0x8
	.long	.LVL43
	.uleb128 .LVL44-.LVL43
	.uleb128 0x6
	.byte	0x3
	.long	.LC7
	.byte	0x9f
	.byte	0
.LVUS10:
	.uleb128 .LVU84
	.uleb128 .LVU90
	.uleb128 .LVU90
	.uleb128 .LVU97
	.uleb128 .LVU97
	.uleb128 .LVU98
.LLST10:
	.byte	0x6
	.long	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL27-1-.LVL26
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL27-1-.LVL26
	.uleb128 .LVL30-.LVL26
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0x4
	.uleb128 .LVL30-.LVL26
	.uleb128 .LVL31-.LVL26
	.uleb128 0x1
	.byte	0x5b
	.byte	0
.LVUS11:
	.uleb128 .LVU85
	.uleb128 .LVU90
	.uleb128 .LVU90
	.uleb128 .LVU97
	.uleb128 .LVU97
	.uleb128 .LVU98
.LLST11:
	.byte	0x6
	.long	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL27-1-.LVL26
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL27-1-.LVL26
	.uleb128 .LVL30-.LVL26
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0x4
	.uleb128 .LVL30-.LVL26
	.uleb128 .LVL31-.LVL26
	.uleb128 0x1
	.byte	0x5b
	.byte	0
.LVUS12:
	.uleb128 .LVU86
	.uleb128 .LVU90
	.uleb128 .LVU90
	.uleb128 .LVU97
	.uleb128 .LVU97
	.uleb128 .LVU98
.LLST12:
	.byte	0x6
	.long	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL27-1-.LVL26
	.uleb128 0xb
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x26
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x26
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL27-1-.LVL26
	.uleb128 .LVL30-.LVL26
	.uleb128 0xf
	.byte	0x91
	.sleb128 -32
	.byte	0xa6
	.byte	0xc
	.uleb128 0x26
	.byte	0x91
	.sleb128 -32
	.byte	0xa6
	.byte	0xc
	.uleb128 0x26
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.LVL26
	.uleb128 .LVL31-.LVL26
	.uleb128 0xb
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x26
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x26
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS13:
	.uleb128 .LVU94
	.uleb128 .LVU96
	.uleb128 .LVU96
	.uleb128 .LVU106
.LLST13:
	.byte	0x6
	.long	.LVL28
	.byte	0x4
	.uleb128 .LVL28-.LVL28
	.uleb128 .LVL29-.LVL28
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL29-.LVL28
	.uleb128 .LVL34-.LVL28
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS14:
	.uleb128 .LVU95
	.uleb128 .LVU97
	.uleb128 .LVU97
	.uleb128 .LVU98
.LLST14:
	.byte	0x6
	.long	.LVL28
	.byte	0x4
	.uleb128 .LVL28-.LVL28
	.uleb128 .LVL30-.LVL28
	.uleb128 0x21
	.byte	0xa4
	.uleb128 0x26
	.byte	0xc
	.long	0
	.long	0x80000000
	.long	0x3fff
	.byte	0x91
	.sleb128 0
	.byte	0x6
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0x26
	.byte	0x1b
	.byte	0x91
	.sleb128 -32
	.byte	0xa6
	.byte	0xc
	.uleb128 0x26
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.LVL28
	.uleb128 .LVL31-.LVL28
	.uleb128 0x1f
	.byte	0xa4
	.uleb128 0x26
	.byte	0xc
	.long	0
	.long	0x80000000
	.long	0x3fff
	.byte	0x91
	.sleb128 0
	.byte	0x6
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0x26
	.byte	0x1b
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x26
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS15:
	.uleb128 .LVU99
	.uleb128 .LVU102
.LLST15:
	.byte	0x8
	.long	.LVL32
	.uleb128 .LVL33-.LVL32
	.uleb128 0x6
	.byte	0x3
	.long	.LC4
	.byte	0x9f
	.byte	0
.LVUS17:
	.uleb128 .LVU108
	.uleb128 .LVU111
.LLST17:
	.byte	0x8
	.long	.LVL35
	.uleb128 .LVL36-.LVL35
	.uleb128 0x6
	.byte	0x3
	.long	.LC5
	.byte	0x9f
	.byte	0
.LVUS18:
	.uleb128 .LVU113
	.uleb128 .LVU116
.LLST18:
	.byte	0x8
	.long	.LVL36
	.uleb128 .LVL37-.LVL36
	.uleb128 0x6
	.byte	0x3
	.long	.LC6
	.byte	0x9f
	.byte	0
.LVUS7:
	.uleb128 .LVU58
	.uleb128 .LVU61
.LLST7:
	.byte	0x8
	.long	.LVL18
	.uleb128 .LVL19-.LVL18
	.uleb128 0x1
	.byte	0x5b
	.byte	0
.LVUS8:
	.uleb128 .LVU59
	.uleb128 .LVU61
.LLST8:
	.byte	0x8
	.long	.LVL18
	.uleb128 .LVL19-.LVL18
	.uleb128 0x1b
	.byte	0xa4
	.uleb128 0x2d
	.byte	0x8
	.long	0
	.long	0x3ff00000
	.byte	0x91
	.sleb128 0
	.byte	0x6
	.byte	0xa8
	.uleb128 0x34
	.byte	0xa8
	.uleb128 0x2d
	.byte	0x1b
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x2d
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS9:
	.uleb128 .LVU63
	.uleb128 .LVU66
.LLST9:
	.byte	0x8
	.long	.LVL20
	.uleb128 .LVL21-.LVL20
	.uleb128 0x6
	.byte	0x3
	.long	.LC3
	.byte	0x9f
	.byte	0
.LVUS0:
	.uleb128 .LVU26
	.uleb128 .LVU29
.LLST0:
	.byte	0x8
	.long	.LVL4
	.uleb128 .LVL5-.LVL4
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0
.LVUS1:
	.uleb128 .LVU30
	.uleb128 .LVU33
	.uleb128 .LVU33
	.uleb128 .LVU40
	.uleb128 .LVU51
	.uleb128 0
.LLST1:
	.byte	0x6
	.long	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL7-1-.LVL6
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL7-1-.LVL6
	.uleb128 .LVL11-.LVL6
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0x4
	.uleb128 .LVL16-.LVL6
	.uleb128 .LFE28-.LVL6
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
.LVUS2:
	.uleb128 .LVU31
	.uleb128 .LVU33
	.uleb128 .LVU33
	.uleb128 .LVU40
	.uleb128 .LVU51
	.uleb128 0
.LLST2:
	.byte	0x6
	.long	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL7-1-.LVL6
	.uleb128 0xd
	.byte	0x91
	.sleb128 -32
	.byte	0xa6
	.byte	0x8
	.uleb128 0x2d
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x2d
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL7-1-.LVL6
	.uleb128 .LVL11-.LVL6
	.uleb128 0xf
	.byte	0x91
	.sleb128 -32
	.byte	0xa6
	.byte	0x8
	.uleb128 0x2d
	.byte	0x91
	.sleb128 -24
	.byte	0xa6
	.byte	0x8
	.uleb128 0x2d
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL6
	.uleb128 .LFE28-.LVL6
	.uleb128 0xd
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x2d
	.byte	0x91
	.sleb128 -24
	.byte	0xa6
	.byte	0x8
	.uleb128 0x2d
	.byte	0x29
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 .LVU35
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU50
	.uleb128 .LVU51
	.uleb128 0
.LLST3:
	.byte	0x6
	.long	.LVL8
	.byte	0x4
	.uleb128 .LVL8-.LVL8
	.uleb128 .LVL9-.LVL8
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL9-.LVL8
	.uleb128 .LVL15-.LVL8
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL16-.LVL8
	.uleb128 .LFE28-.LVL8
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS4:
	.uleb128 .LVU37
	.uleb128 .LVU41
.LLST4:
	.byte	0x8
	.long	.LVL10
	.uleb128 .LVL12-.LVL10
	.uleb128 0x6
	.byte	0x3
	.long	.LC1
	.byte	0x9f
	.byte	0
.LVUS6:
	.uleb128 .LVU45
	.uleb128 .LVU48
.LLST6:
	.byte	0x8
	.long	.LVL13
	.uleb128 .LVL14-.LVL13
	.uleb128 0x6
	.byte	0x3
	.long	.LC2
	.byte	0x9f
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",@progbits
	.long	0x24
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x4
	.byte	0
	.value	0
	.value	0
	.long	.Ltext0
	.long	.Letext0-.Ltext0
	.long	.LFB33
	.long	.LFE33-.LFB33
	.long	0
	.long	0
	.section	.debug_rnglists,"",@progbits
.Ldebug_ranges0:
	.long	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.value	0x5
	.byte	0x4
	.byte	0
	.long	0
.LLRL5:
	.byte	0x5
	.long	.LBB18
	.byte	0x4
	.uleb128 .LBB18-.LBB18
	.uleb128 .LBE18-.LBB18
	.byte	0x4
	.uleb128 .LBB21-.LBB18
	.uleb128 .LBE21-.LBB18
	.byte	0
.LLRL16:
	.byte	0x5
	.long	.LBB26
	.byte	0x4
	.uleb128 .LBB26-.LBB26
	.uleb128 .LBE26-.LBB26
	.byte	0x4
	.uleb128 .LBB30-.LBB26
	.uleb128 .LBE30-.LBB26
	.byte	0x4
	.uleb128 .LBB31-.LBB26
	.uleb128 .LBE31-.LBB26
	.byte	0
.LLRL21:
	.byte	0x7
	.long	.Ltext0
	.uleb128 .Letext0-.Ltext0
	.byte	0x7
	.long	.LFB33
	.uleb128 .LFE33-.LFB33
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF24:
	.string	"dequal"
.LASF33:
	.string	"__fmt"
.LASF32:
	.string	"do_nothing"
.LASF10:
	.string	"short int"
.LASF30:
	.string	"__printf_chk"
.LASF17:
	.string	"denom"
.LASF29:
	.string	"GNU C17 11.3.0 -m32 -mtune=generic -march=i686 -g -O2 -fno-inline -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection"
.LASF20:
	.string	"recip_l"
.LASF8:
	.string	"long unsigned int"
.LASF7:
	.string	"short unsigned int"
.LASF6:
	.string	"unsigned char"
.LASF3:
	.string	"double"
.LASF19:
	.string	"dlequal"
.LASF18:
	.string	"main"
.LASF4:
	.string	"unsigned int"
.LASF12:
	.string	"long long unsigned int"
.LASF25:
	.string	"recip"
.LASF26:
	.string	"mode"
.LASF16:
	.string	"argc"
.LASF11:
	.string	"long long int"
.LASF5:
	.string	"char"
.LASF28:
	.string	"printf"
.LASF14:
	.string	"rcnt"
.LASF31:
	.string	"argv"
.LASF13:
	.string	"long int"
.LASF2:
	.string	"long double"
.LASF9:
	.string	"signed char"
.LASF34:
	.string	"__stack_chk_fail_local"
.LASF23:
	.string	"test1"
.LASF22:
	.string	"test2"
.LASF21:
	.string	"test3"
.LASF15:
	.string	"rlcnt"
.LASF27:
	.string	"set_fpu_double"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/inline/cex/code/code-all/data"
.LASF0:
	.string	"fcomp.c"
	.hidden	__stack_chk_fail_local
	.ident	"GCC: (Ubuntu 11.3.0-1ubuntu1~22.04) 11.3.0"
	.section	.note.GNU-stack,"",@progbits
