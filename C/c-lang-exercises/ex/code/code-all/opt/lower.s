	.file	"lower.c"
	.text
.Ltext0:
	.file 0 "/home/inline/cex/code/code-all/opt" "lower.c"
	.type	init, @function
init:
.LFB36:
	.file 1 "lower.c"
	.loc 1 24 1 view -0
	.cfi_startproc
	.loc 1 25 3 view .LVU1
	.loc 1 26 3 view .LVU2
.LVL0:
	.loc 1 26 17 view .LVU3
	.loc 1 24 1 is_stmt 0 view .LVU4
	movl	$0, %edx
	.loc 1 27 13 view .LVU5
	leaq	data(%rip), %rsi
.LVL1:
.L2:
	.loc 1 27 5 is_stmt 1 discriminator 3 view .LVU6
	.loc 1 27 22 is_stmt 0 discriminator 3 view .LVU7
	movslq	%edx, %rax
	imulq	$1321528399, %rax, %rax
	sarq	$35, %rax
	movl	%edx, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$26, %eax, %eax
	movl	%edx, %ecx
	subl	%eax, %ecx
	.loc 1 27 19 discriminator 3 view .LVU8
	leal	97(%rcx), %eax
	movb	%al, (%rsi,%rdx)
	.loc 1 26 27 is_stmt 1 discriminator 3 view .LVU9
.LVL2:
	.loc 1 26 17 discriminator 3 view .LVU10
	addq	$1, %rdx
.LVL3:
	.loc 1 26 17 is_stmt 0 discriminator 3 view .LVU11
	cmpq	$1048576, %rdx
	jne	.L2
	.loc 1 28 1 view .LVU12
	ret
	.cfi_endproc
.LFE36:
	.size	init, .-init
	.type	set_len, @function
set_len:
.LVL4:
.LFB37:
	.loc 1 31 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 32 3 view .LVU14
	.loc 1 32 13 is_stmt 0 view .LVU15
	movslq	%edi, %rdi
	.loc 1 32 13 view .LVU16
	leaq	data(%rip), %rax
	movb	$0, (%rax,%rdi)
	.loc 1 33 1 view .LVU17
	ret
	.cfi_endproc
.LFE37:
	.size	set_len, .-set_len
	.type	unset_len, @function
unset_len:
.LVL5:
.LFB38:
	.loc 1 36 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 37 3 view .LVU19
	.loc 1 37 13 is_stmt 0 view .LVU20
	movslq	%edi, %rdx
	.loc 1 37 24 view .LVU21
	imulq	$1321528399, %rdx, %rax
	sarq	$35, %rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$26, %eax, %eax
	subl	%eax, %edi
.LVL6:
	.loc 1 37 19 view .LVU22
	addl	$97, %edi
	leaq	data(%rip), %rax
	movb	%dil, (%rax,%rdx)
	.loc 1 38 1 view .LVU23
	ret
	.cfi_endproc
.LFE38:
	.size	unset_len, .-unset_len
	.type	run_test, @function
run_test:
.LVL7:
.LFB44:
	.loc 1 93 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 93 1 is_stmt 0 view .LVU25
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, %rbx
	movl	%esi, 12(%rsp)
	.loc 1 94 3 is_stmt 1 view .LVU26
	.loc 1 95 3 view .LVU27
	.loc 1 97 3 view .LVU28
	movl	$0, %edi
.LVL8:
	.loc 1 97 3 is_stmt 0 view .LVU29
	call	set_fcyc_compensate@PLT
.LVL9:
	.loc 1 98 3 is_stmt 1 view .LVU30
	.loc 1 98 10 is_stmt 0 view .LVU31
	leaq	12(%rsp), %rsi
	movq	%rbx, %rdi
	call	fcyc@PLT
.LVL10:
	.loc 1 99 3 is_stmt 1 view .LVU32
	.loc 1 100 3 view .LVU33
	.loc 1 99 26 is_stmt 0 view .LVU34
	movsd	.LC0(%rip), %xmm1
	mulsd	clock_rate(%rip), %xmm1
	.loc 1 99 8 view .LVU35
	divsd	%xmm1, %xmm0
.LVL11:
	.loc 1 101 1 view .LVU36
	addq	$16, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
.LVL12:
	.loc 1 101 1 view .LVU37
	ret
	.cfi_endproc
.LFE44:
	.size	run_test, .-run_test
	.globl	strlen
	.type	strlen, @function
strlen:
.LVL13:
.LFB41:
	.loc 1 65 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 65 1 is_stmt 0 view .LVU39
	endbr64
	.loc 1 66 5 is_stmt 1 view .LVU40
.LVL14:
	.loc 1 67 5 view .LVU41
	.loc 1 67 15 view .LVU42
	cmpb	$0, (%rdi)
	je	.L11
	.loc 1 66 9 is_stmt 0 view .LVU43
	movl	$0, %eax
.LVL15:
.L10:
	.loc 1 68 2 is_stmt 1 view .LVU44
	.loc 1 68 3 is_stmt 0 view .LVU45
	addq	$1, %rdi
.LVL16:
	.loc 1 69 2 is_stmt 1 view .LVU46
	.loc 1 69 8 is_stmt 0 view .LVU47
	addl	$1, %eax
.LVL17:
	.loc 1 67 15 is_stmt 1 view .LVU48
	cmpb	$0, (%rdi)
	jne	.L10
.LVL18:
.L9:
	.loc 1 71 5 view .LVU49
	.loc 1 71 12 is_stmt 0 view .LVU50
	cltq
	.loc 1 72 1 view .LVU51
	ret
.LVL19:
.L11:
	.loc 1 66 9 view .LVU52
	movl	$0, %eax
	jmp	.L9
	.cfi_endproc
.LFE41:
	.size	strlen, .-strlen
	.globl	lower1
	.type	lower1, @function
lower1:
.LVL20:
.LFB39:
	.loc 1 43 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 43 1 is_stmt 0 view .LVU54
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbp
	.loc 1 44 5 is_stmt 1 view .LVU55
	.loc 1 46 5 view .LVU56
.LVL21:
	.loc 1 46 5 is_stmt 0 view .LVU57
	movl	$0, %ebx
	jmp	.L14
.LVL22:
.L15:
	.loc 1 46 33 is_stmt 1 discriminator 2 view .LVU58
	.loc 1 46 33 is_stmt 0 discriminator 2 view .LVU59
	addq	$1, %rbx
.LVL23:
.L14:
	.loc 1 46 19 is_stmt 1 discriminator 1 view .LVU60
	.loc 1 46 21 is_stmt 0 discriminator 1 view .LVU61
	movq	%rbp, %rdi
	call	strlen
.LVL24:
	.loc 1 46 19 discriminator 1 view .LVU62
	cmpq	%rbx, %rax
	jbe	.L18
	.loc 1 47 2 is_stmt 1 view .LVU63
	.loc 1 47 18 is_stmt 0 view .LVU64
	movzbl	0(%rbp,%rbx), %eax
	leal	-65(%rax), %edx
	.loc 1 47 5 view .LVU65
	cmpb	$25, %dl
	ja	.L15
	.loc 1 48 6 is_stmt 1 view .LVU66
	.loc 1 48 11 is_stmt 0 view .LVU67
	addl	$32, %eax
	movb	%al, 0(%rbp,%rbx)
	jmp	.L15
.L18:
	.loc 1 49 1 view .LVU68
	popq	%rbx
	.cfi_def_cfa_offset 16
.LVL25:
	.loc 1 49 1 view .LVU69
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL26:
	.loc 1 49 1 view .LVU70
	ret
	.cfi_endproc
.LFE39:
	.size	lower1, .-lower1
	.globl	test_lower1
	.type	test_lower1, @function
test_lower1:
.LVL27:
.LFB42:
	.loc 1 76 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 76 1 is_stmt 0 view .LVU72
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	.loc 1 77 3 is_stmt 1 view .LVU73
	.loc 1 77 7 is_stmt 0 view .LVU74
	movl	(%rdi), %ebx
.LVL28:
	.loc 1 78 3 is_stmt 1 view .LVU75
	movl	%ebx, %edi
.LVL29:
	.loc 1 78 3 is_stmt 0 view .LVU76
	call	set_len
.LVL30:
	.loc 1 79 3 is_stmt 1 view .LVU77
	leaq	data(%rip), %rdi
	call	lower1
.LVL31:
	.loc 1 80 3 view .LVU78
	movl	%ebx, %edi
	call	unset_len
.LVL32:
	.loc 1 81 1 is_stmt 0 view .LVU79
	popq	%rbx
	.cfi_def_cfa_offset 8
.LVL33:
	.loc 1 81 1 view .LVU80
	ret
	.cfi_endproc
.LFE42:
	.size	test_lower1, .-test_lower1
	.globl	lower2
	.type	lower2, @function
lower2:
.LVL34:
.LFB40:
	.loc 1 53 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 53 1 is_stmt 0 view .LVU82
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	.loc 1 54 5 is_stmt 1 view .LVU83
	.loc 1 55 5 view .LVU84
	.loc 1 55 15 is_stmt 0 view .LVU85
	call	strlen
.LVL35:
	.loc 1 57 5 is_stmt 1 view .LVU86
	.loc 1 57 19 view .LVU87
	testl	%eax, %eax
	jle	.L21
	movq	%rbx, %rdx
	leal	-1(%rax), %eax
.LVL36:
	.loc 1 57 19 is_stmt 0 view .LVU88
	leaq	1(%rbx,%rax), %rsi
	jmp	.L24
.LVL37:
.L23:
	.loc 1 57 27 is_stmt 1 discriminator 2 view .LVU89
	.loc 1 57 19 discriminator 2 view .LVU90
	addq	$1, %rdx
.LVL38:
	.loc 1 57 19 is_stmt 0 discriminator 2 view .LVU91
	cmpq	%rsi, %rdx
	je	.L21
.L24:
.LVL39:
	.loc 1 58 2 is_stmt 1 view .LVU92
	.loc 1 58 18 is_stmt 0 view .LVU93
	movzbl	(%rdx), %eax
	leal	-65(%rax), %ecx
	.loc 1 58 5 view .LVU94
	cmpb	$25, %cl
	ja	.L23
	.loc 1 59 6 is_stmt 1 view .LVU95
	.loc 1 59 11 is_stmt 0 view .LVU96
	addl	$32, %eax
	movb	%al, (%rdx)
	jmp	.L23
.LVL40:
.L21:
	.loc 1 60 1 view .LVU97
	popq	%rbx
	.cfi_def_cfa_offset 8
.LVL41:
	.loc 1 60 1 view .LVU98
	ret
	.cfi_endproc
.LFE40:
	.size	lower2, .-lower2
	.globl	test_lower2
	.type	test_lower2, @function
test_lower2:
.LVL42:
.LFB43:
	.loc 1 84 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 84 1 is_stmt 0 view .LVU100
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	.loc 1 85 3 is_stmt 1 view .LVU101
	.loc 1 85 7 is_stmt 0 view .LVU102
	movl	(%rdi), %ebx
.LVL43:
	.loc 1 86 3 is_stmt 1 view .LVU103
	movl	%ebx, %edi
.LVL44:
	.loc 1 86 3 is_stmt 0 view .LVU104
	call	set_len
.LVL45:
	.loc 1 87 3 is_stmt 1 view .LVU105
	leaq	data(%rip), %rdi
	call	lower2
.LVL46:
	.loc 1 88 3 view .LVU106
	movl	%ebx, %edi
	call	unset_len
.LVL47:
	.loc 1 89 1 is_stmt 0 view .LVU107
	popq	%rbx
	.cfi_def_cfa_offset 8
.LVL48:
	.loc 1 89 1 view .LVU108
	ret
	.cfi_endproc
.LFE43:
	.size	test_lower2, .-test_lower2
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"Length\tlower1\tlower2"
.LC2:
	.string	"%d"
.LC3:
	.string	"\t%f"
.LC4:
	.string	"\t%f\n"
	.text
	.globl	linear
	.type	linear, @function
linear:
.LFB45:
	.loc 1 106 1 is_stmt 1 view -0
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	.loc 1 107 3 view .LVU110
	.loc 1 108 3 view .LVU111
.LVL49:
.LBB22:
.LBI22:
	.file 2 "/usr/include/x86_64-linux-gnu/bits/stdio2.h"
	.loc 2 110 1 view .LVU112
.LBB23:
	.loc 2 112 3 view .LVU113
	.loc 2 112 10 is_stmt 0 view .LVU114
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
.LVL50:
	.loc 2 112 10 view .LVU115
.LBE23:
.LBE22:
	.loc 1 109 3 is_stmt 1 view .LVU116
	.loc 1 109 27 view .LVU117
	.loc 1 109 13 is_stmt 0 view .LVU118
	movl	$20000, %ebx
.LBB24:
.LBB25:
	.loc 2 112 10 view .LVU119
	leaq	.LC2(%rip), %r14
.LBE25:
.LBE24:
	.loc 1 111 5 view .LVU120
	leaq	test_lower1(%rip), %r13
.LBB27:
.LBB28:
	.loc 2 112 10 view .LVU121
	leaq	.LC3(%rip), %r12
.LBE28:
.LBE27:
	.loc 1 112 5 view .LVU122
	leaq	test_lower2(%rip), %rbp
.LVL51:
.L30:
	.loc 1 110 5 is_stmt 1 view .LVU123
.LBB30:
.LBI24:
	.loc 2 110 1 view .LVU124
.LBB26:
	.loc 2 112 3 view .LVU125
	.loc 2 112 10 is_stmt 0 view .LVU126
	movl	%ebx, %edx
	movq	%r14, %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
.LVL52:
	.loc 2 112 10 view .LVU127
.LBE26:
.LBE30:
	.loc 1 111 5 is_stmt 1 view .LVU128
	movl	%ebx, %esi
	movq	%r13, %rdi
	call	run_test
.LVL53:
.LBB31:
.LBI27:
	.loc 2 110 1 view .LVU129
.LBB29:
	.loc 2 112 3 view .LVU130
	.loc 2 112 10 is_stmt 0 view .LVU131
	movq	%r12, %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL54:
	.loc 2 112 10 view .LVU132
.LBE29:
.LBE31:
	.loc 1 112 5 is_stmt 1 view .LVU133
	movl	%ebx, %esi
	movq	%rbp, %rdi
	call	run_test
.LVL55:
.LBB32:
.LBI32:
	.loc 2 110 1 view .LVU134
.LBB33:
	.loc 2 112 3 view .LVU135
	.loc 2 112 10 is_stmt 0 view .LVU136
	leaq	.LC4(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL56:
	.loc 2 112 10 view .LVU137
.LBE33:
.LBE32:
	.loc 1 109 41 is_stmt 1 view .LVU138
	addl	$20000, %ebx
.LVL57:
	.loc 1 109 27 view .LVU139
	cmpl	$520000, %ebx
	jne	.L30
	.loc 1 114 1 is_stmt 0 view .LVU140
	popq	%rbx
	.cfi_def_cfa_offset 40
.LVL58:
	.loc 1 114 1 view .LVU141
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE45:
	.size	linear, .-linear
	.section	.rodata.str1.1
.LC5:
	.string	"& %d "
.LC6:
	.string	" \\\\"
.LC7:
	.string	"& %.2f "
.LC8:
	.string	"& %.4f "
	.text
	.globl	expo
	.type	expo, @function
expo:
.LFB46:
	.loc 1 117 1 is_stmt 1 view -0
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	.loc 1 118 3 view .LVU143
	.loc 1 119 3 view .LVU144
.LVL59:
	.loc 1 119 26 view .LVU145
	.loc 1 117 1 is_stmt 0 view .LVU146
	movl	$7, %ebp
	.loc 1 119 13 view .LVU147
	movl	$16384, %ebx
.LBB34:
.LBB35:
	.loc 2 112 10 view .LVU148
	leaq	.LC5(%rip), %r12
.LVL60:
.L34:
	.loc 2 112 10 view .LVU149
.LBE35:
.LBE34:
	.loc 1 120 5 is_stmt 1 view .LVU150
.LBB37:
.LBI34:
	.loc 2 110 1 view .LVU151
.LBB36:
	.loc 2 112 3 view .LVU152
	.loc 2 112 10 is_stmt 0 view .LVU153
	movl	%ebx, %edx
	movq	%r12, %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
.LVL61:
	.loc 2 112 10 view .LVU154
.LBE36:
.LBE37:
	.loc 1 119 41 is_stmt 1 view .LVU155
	addl	%ebx, %ebx
.LVL62:
	.loc 1 119 26 view .LVU156
	subl	$1, %ebp
	jne	.L34
	.loc 1 121 3 view .LVU157
.LVL63:
.LBB38:
.LBI38:
	.loc 2 110 1 view .LVU158
.LBB39:
	.loc 2 112 3 view .LVU159
	.loc 2 112 10 is_stmt 0 view .LVU160
	leaq	.LC6(%rip), %rdi
	call	puts@PLT
.LVL64:
	.loc 2 112 10 view .LVU161
.LBE39:
.LBE38:
	.loc 1 122 3 is_stmt 1 view .LVU162
	.loc 1 122 26 view .LVU163
.LBB41:
.LBB40:
	.loc 2 112 10 is_stmt 0 view .LVU164
	movl	$7, %ebp
.LBE40:
.LBE41:
	.loc 1 122 13 view .LVU165
	movl	$16384, %ebx
	.loc 1 123 5 view .LVU166
	leaq	test_lower1(%rip), %r13
.LBB42:
.LBB43:
	.loc 2 112 10 view .LVU167
	leaq	.LC7(%rip), %r12
.LVL65:
.L35:
	.loc 2 112 10 view .LVU168
.LBE43:
.LBE42:
	.loc 1 123 5 is_stmt 1 discriminator 3 view .LVU169
	movl	%ebx, %esi
	movq	%r13, %rdi
	call	run_test
.LVL66:
.LBB45:
.LBI42:
	.loc 2 110 1 discriminator 3 view .LVU170
.LBB44:
	.loc 2 112 3 discriminator 3 view .LVU171
	.loc 2 112 10 is_stmt 0 discriminator 3 view .LVU172
	movq	%r12, %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL67:
	.loc 2 112 10 discriminator 3 view .LVU173
.LBE44:
.LBE45:
	.loc 1 122 41 is_stmt 1 discriminator 3 view .LVU174
	addl	%ebx, %ebx
.LVL68:
	.loc 1 122 26 discriminator 3 view .LVU175
	subl	$1, %ebp
	jne	.L35
	.loc 1 124 3 view .LVU176
.LVL69:
.LBB46:
.LBI46:
	.loc 2 110 1 view .LVU177
.LBB47:
	.loc 2 112 3 view .LVU178
	.loc 2 112 10 is_stmt 0 view .LVU179
	leaq	.LC6(%rip), %rdi
	call	puts@PLT
.LVL70:
	.loc 2 112 10 view .LVU180
.LBE47:
.LBE46:
	.loc 1 125 3 is_stmt 1 view .LVU181
	.loc 1 125 26 view .LVU182
.LBB49:
.LBB48:
	.loc 2 112 10 is_stmt 0 view .LVU183
	movl	$7, %ebp
.LBE48:
.LBE49:
	.loc 1 125 13 view .LVU184
	movl	$16384, %ebx
	.loc 1 126 5 view .LVU185
	leaq	test_lower2(%rip), %r13
.LBB50:
.LBB51:
	.loc 2 112 10 view .LVU186
	leaq	.LC8(%rip), %r12
.LVL71:
.L36:
	.loc 2 112 10 view .LVU187
.LBE51:
.LBE50:
	.loc 1 126 5 is_stmt 1 discriminator 3 view .LVU188
	movl	%ebx, %esi
	movq	%r13, %rdi
	call	run_test
.LVL72:
.LBB53:
.LBI50:
	.loc 2 110 1 discriminator 3 view .LVU189
.LBB52:
	.loc 2 112 3 discriminator 3 view .LVU190
	.loc 2 112 10 is_stmt 0 discriminator 3 view .LVU191
	movq	%r12, %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL73:
	.loc 2 112 10 discriminator 3 view .LVU192
.LBE52:
.LBE53:
	.loc 1 125 41 is_stmt 1 discriminator 3 view .LVU193
	addl	%ebx, %ebx
.LVL74:
	.loc 1 125 26 discriminator 3 view .LVU194
	subl	$1, %ebp
	jne	.L36
	.loc 1 127 3 view .LVU195
.LVL75:
.LBB54:
.LBI54:
	.loc 2 110 1 view .LVU196
.LBB55:
	.loc 2 112 3 view .LVU197
	.loc 2 112 10 is_stmt 0 view .LVU198
	leaq	.LC6(%rip), %rdi
	call	puts@PLT
.LVL76:
	.loc 2 112 10 view .LVU199
.LBE55:
.LBE54:
	.loc 1 128 1 view .LVU200
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
.LVL77:
	.loc 1 128 1 view .LVU201
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE46:
	.size	expo, .-expo
	.globl	main
	.type	main, @function
main:
.LVL78:
.LFB47:
	.loc 1 131 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 131 1 is_stmt 0 view .LVU203
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%edi, %ebx
	.loc 1 132 3 is_stmt 1 view .LVU204
	movl	$0, %eax
	call	init
.LVL79:
	.loc 1 133 3 view .LVU205
	.loc 1 133 16 is_stmt 0 view .LVU206
	movl	$1, %edi
	call	mhz@PLT
.LVL80:
	.loc 1 133 14 view .LVU207
	movsd	%xmm0, clock_rate(%rip)
	.loc 1 134 3 is_stmt 1 view .LVU208
	.loc 1 134 6 is_stmt 0 view .LVU209
	cmpl	$1, %ebx
	jle	.L42
	.loc 1 135 5 is_stmt 1 view .LVU210
	movl	$0, %eax
	call	expo
.LVL81:
.L43:
	.loc 1 138 3 view .LVU211
	.loc 1 139 1 is_stmt 0 view .LVU212
	movl	$0, %eax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
.LVL82:
	.loc 1 139 1 view .LVU213
	ret
.LVL83:
.L42:
	.cfi_restore_state
	.loc 1 137 5 is_stmt 1 view .LVU214
	movl	$0, %eax
	call	linear
.LVL84:
	jmp	.L43
	.cfi_endproc
.LFE47:
	.size	main, .-main
	.local	clock_rate
	.comm	clock_rate,8,8
	.local	data
	.comm	data,1048576,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1093567616
	.text
.Letext0:
	.file 3 "/usr/lib/gcc/x86_64-linux-gnu/11/include/stddef.h"
	.file 4 "../include/fcyc.h"
	.file 5 "/usr/include/string.h"
	.file 6 "../include/clock.h"
	.file 7 "<built-in>"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x902
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x17
	.long	.LASF37
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x3
	.byte	0x8
	.byte	0x4
	.long	.LASF2
	.uleb128 0x10
	.long	.LASF13
	.byte	0x3
	.byte	0xd1
	.byte	0x17
	.long	0x41
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.long	.LASF3
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.long	.LASF4
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.long	.LASF5
	.uleb128 0x3
	.byte	0x2
	.byte	0x7
	.long	.LASF6
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.long	.LASF7
	.uleb128 0x3
	.byte	0x2
	.byte	0x5
	.long	.LASF8
	.uleb128 0x18
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.long	.LASF9
	.uleb128 0xa
	.long	0x7e
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.long	.LASF10
	.uleb128 0x19
	.long	0x7e
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.long	.LASF11
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.long	.LASF12
	.uleb128 0xa
	.long	0x85
	.uleb128 0x1a
	.long	0x98
	.uleb128 0x10
	.long	.LASF14
	.byte	0x4
	.byte	0x7
	.byte	0x10
	.long	0xae
	.uleb128 0xa
	.long	0xb3
	.uleb128 0x1b
	.long	0xbe
	.uleb128 0x6
	.long	0xbe
	.byte	0
	.uleb128 0xa
	.long	0x6b
	.uleb128 0x1c
	.long	0x7e
	.long	0xd6
	.uleb128 0x1d
	.long	0x41
	.long	0xfffff
	.byte	0
	.uleb128 0x11
	.long	.LASF15
	.byte	0x13
	.byte	0xd
	.long	0xc3
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.uleb128 0x11
	.long	.LASF16
	.byte	0x15
	.byte	0xf
	.long	0x2e
	.uleb128 0x9
	.byte	0x3
	.quad	clock_rate
	.uleb128 0x1e
	.string	"mhz"
	.byte	0x6
	.byte	0xd
	.byte	0x8
	.long	0x2e
	.long	0x116
	.uleb128 0x6
	.long	0x6b
	.byte	0
	.uleb128 0x12
	.long	.LASF17
	.byte	0x2
	.byte	0x5f
	.byte	0xc
	.long	0x6b
	.long	0x132
	.uleb128 0x6
	.long	0x6b
	.uleb128 0x6
	.long	0x98
	.uleb128 0x13
	.byte	0
	.uleb128 0x12
	.long	.LASF18
	.byte	0x4
	.byte	0xa
	.byte	0x8
	.long	0x2e
	.long	0x14d
	.uleb128 0x6
	.long	0xa2
	.uleb128 0x6
	.long	0xbe
	.byte	0
	.uleb128 0x1f
	.long	.LASF38
	.byte	0x4
	.byte	0x22
	.byte	0x6
	.long	0x15f
	.uleb128 0x6
	.long	0x6b
	.byte	0
	.uleb128 0x20
	.long	.LASF29
	.byte	0x1
	.byte	0x82
	.byte	0x5
	.long	0x6b
	.quad	.LFB47
	.quad	.LFE47-.LFB47
	.uleb128 0x1
	.byte	0x9c
	.long	0x1e6
	.uleb128 0xc
	.long	.LASF19
	.byte	0x82
	.byte	0xe
	.long	0x6b
	.long	.LLST36
	.long	.LVUS36
	.uleb128 0xc
	.long	.LASF20
	.byte	0x82
	.byte	0x1a
	.long	0x1e6
	.long	.LLST37
	.long	.LVUS37
	.uleb128 0xe
	.quad	.LVL79
	.long	0x888
	.uleb128 0x5
	.quad	.LVL80
	.long	0x100
	.long	0x1cb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0xe
	.quad	.LVL81
	.long	0x1eb
	.uleb128 0xe
	.quad	.LVL84
	.long	0x3e5
	.byte	0
	.uleb128 0xa
	.long	0x79
	.uleb128 0x14
	.long	.LASF21
	.byte	0x74
	.quad	.LFB46
	.quad	.LFE46-.LFB46
	.uleb128 0x1
	.byte	0x9c
	.long	0x3e5
	.uleb128 0xb
	.long	.LASF23
	.byte	0x76
	.byte	0x7
	.long	0x6b
	.long	.LLST24
	.long	.LVUS24
	.uleb128 0x7
	.long	0x8b8
	.quad	.LBI34
	.byte	.LVU151
	.long	.LLRL25
	.byte	0x78
	.byte	0x5
	.long	0x25f
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST26
	.long	.LVUS26
	.uleb128 0x2
	.quad	.LVL61
	.long	0x116
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x7
	.long	0x8b8
	.quad	.LBI38
	.byte	.LVU158
	.long	.LLRL27
	.byte	0x79
	.byte	0x3
	.long	0x2a0
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST28
	.long	.LVUS28
	.uleb128 0x2
	.quad	.LVL64
	.long	0x8e0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	.LC6
	.byte	0
	.byte	0
	.uleb128 0x7
	.long	0x8b8
	.quad	.LBI42
	.byte	.LVU170
	.long	.LLRL29
	.byte	0x7b
	.byte	0x5
	.long	0x2df
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST30
	.long	.LVUS30
	.uleb128 0x2
	.quad	.LVL67
	.long	0x116
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x7
	.long	0x8b8
	.quad	.LBI46
	.byte	.LVU177
	.long	.LLRL31
	.byte	0x7c
	.byte	0x3
	.long	0x320
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST32
	.long	.LVUS32
	.uleb128 0x2
	.quad	.LVL70
	.long	0x8e0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	.LC6
	.byte	0
	.byte	0
	.uleb128 0x7
	.long	0x8b8
	.quad	.LBI50
	.byte	.LVU189
	.long	.LLRL33
	.byte	0x7e
	.byte	0x5
	.long	0x35f
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST34
	.long	.LVUS34
	.uleb128 0x2
	.quad	.LVL73
	.long	0x116
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xf
	.long	0x8b8
	.quad	.LBI54
	.byte	.LVU196
	.quad	.LBB54
	.quad	.LBE54-.LBB54
	.byte	0x7f
	.byte	0x3
	.long	0x3ac
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST35
	.long	.LVUS35
	.uleb128 0x2
	.quad	.LVL76
	.long	0x8e0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	.LC6
	.byte	0
	.byte	0
	.uleb128 0x5
	.quad	.LVL66
	.long	0x570
	.long	0x3ca
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL72
	.long	0x570
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x14
	.long	.LASF22
	.byte	0x69
	.quad	.LFB45
	.quad	.LFE45-.LFB45
	.uleb128 0x1
	.byte	0x9c
	.long	0x570
	.uleb128 0xb
	.long	.LASF23
	.byte	0x6b
	.byte	0x7
	.long	0x6b
	.long	.LLST17
	.long	.LVUS17
	.uleb128 0xf
	.long	0x8b8
	.quad	.LBI22
	.byte	.LVU112
	.quad	.LBB22
	.quad	.LBE22-.LBB22
	.byte	0x6c
	.byte	0x3
	.long	0x461
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST18
	.long	.LVUS18
	.uleb128 0x2
	.quad	.LVL50
	.long	0x8e0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	.LC1
	.byte	0
	.byte	0
	.uleb128 0x7
	.long	0x8b8
	.quad	.LBI24
	.byte	.LVU124
	.long	.LLRL19
	.byte	0x6e
	.byte	0x5
	.long	0x4a6
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST20
	.long	.LVUS20
	.uleb128 0x2
	.quad	.LVL52
	.long	0x116
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x7e
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x7
	.long	0x8b8
	.quad	.LBI27
	.byte	.LVU129
	.long	.LLRL21
	.byte	0x6f
	.byte	0x5
	.long	0x4e5
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST22
	.long	.LVUS22
	.uleb128 0x2
	.quad	.LVL54
	.long	0x116
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xf
	.long	0x8b8
	.quad	.LBI32
	.byte	.LVU134
	.quad	.LBB32
	.quad	.LBE32-.LBB32
	.byte	0x70
	.byte	0x5
	.long	0x537
	.uleb128 0x4
	.long	0x8c9
	.long	.LLST23
	.long	.LVUS23
	.uleb128 0x2
	.quad	.LVL56
	.long	0x116
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	.LC4
	.byte	0
	.byte	0
	.uleb128 0x5
	.quad	.LVL53
	.long	0x570
	.long	0x555
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL55
	.long	0x570
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x21
	.long	.LASF39
	.byte	0x1
	.byte	0x5c
	.byte	0xf
	.long	0x2e
	.quad	.LFB44
	.quad	.LFE44-.LFB44
	.uleb128 0x1
	.byte	0x9c
	.long	0x610
	.uleb128 0x8
	.string	"fun"
	.byte	0x5c
	.byte	0x23
	.long	0xa2
	.long	.LLST2
	.long	.LVUS2
	.uleb128 0x8
	.string	"len"
	.byte	0x5c
	.byte	0x2c
	.long	0x6b
	.long	.LLST3
	.long	.LVUS3
	.uleb128 0xb
	.long	.LASF24
	.byte	0x5e
	.byte	0xa
	.long	0x2e
	.long	.LLST4
	.long	.LVUS4
	.uleb128 0xb
	.long	.LASF25
	.byte	0x5f
	.byte	0xa
	.long	0x2e
	.long	.LLST5
	.long	.LVUS5
	.uleb128 0x5
	.quad	.LVL9
	.long	0x14d
	.long	0x5f5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.byte	0x30
	.byte	0
	.uleb128 0x2
	.quad	.LVL10
	.long	0x132
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.byte	0
	.byte	0
	.uleb128 0xd
	.long	.LASF27
	.byte	0x53
	.quad	.LFB43
	.quad	.LFE43-.LFB43
	.uleb128 0x1
	.byte	0x9c
	.long	0x69e
	.uleb128 0xc
	.long	.LASF26
	.byte	0x53
	.byte	0x17
	.long	0xbe
	.long	.LLST15
	.long	.LVUS15
	.uleb128 0x9
	.string	"len"
	.byte	0x55
	.byte	0x7
	.long	0x6b
	.long	.LLST16
	.long	.LVUS16
	.uleb128 0x5
	.quad	.LVL45
	.long	0x85d
	.long	0x66a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x5
	.quad	.LVL46
	.long	0x774
	.long	0x689
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.byte	0
	.uleb128 0x2
	.quad	.LVL47
	.long	0x82d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xd
	.long	.LASF28
	.byte	0x4b
	.quad	.LFB42
	.quad	.LFE42-.LFB42
	.uleb128 0x1
	.byte	0x9c
	.long	0x72c
	.uleb128 0xc
	.long	.LASF26
	.byte	0x4b
	.byte	0x17
	.long	0xbe
	.long	.LLST10
	.long	.LVUS10
	.uleb128 0x9
	.string	"len"
	.byte	0x4d
	.byte	0x7
	.long	0x6b
	.long	.LLST11
	.long	.LVUS11
	.uleb128 0x5
	.quad	.LVL30
	.long	0x85d
	.long	0x6f8
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x5
	.quad	.LVL31
	.long	0x7da
	.long	0x717
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.byte	0
	.uleb128 0x2
	.quad	.LVL32
	.long	0x82d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x22
	.long	.LASF30
	.byte	0x5
	.value	0x197
	.byte	0xf
	.long	0x35
	.quad	.LFB41
	.quad	.LFE41-.LFB41
	.uleb128 0x1
	.byte	0x9c
	.long	0x774
	.uleb128 0x8
	.string	"s"
	.byte	0x40
	.byte	0x1b
	.long	0x98
	.long	.LLST6
	.long	.LVUS6
	.uleb128 0xb
	.long	.LASF31
	.byte	0x42
	.byte	0x9
	.long	0x6b
	.long	.LLST7
	.long	.LVUS7
	.byte	0
	.uleb128 0xd
	.long	.LASF32
	.byte	0x34
	.quad	.LFB40
	.quad	.LFE40-.LFB40
	.uleb128 0x1
	.byte	0x9c
	.long	0x7da
	.uleb128 0x8
	.string	"s"
	.byte	0x34
	.byte	0x13
	.long	0x79
	.long	.LLST12
	.long	.LVUS12
	.uleb128 0x9
	.string	"i"
	.byte	0x36
	.byte	0x9
	.long	0x6b
	.long	.LLST13
	.long	.LVUS13
	.uleb128 0x9
	.string	"len"
	.byte	0x37
	.byte	0x9
	.long	0x6b
	.long	.LLST14
	.long	.LVUS14
	.uleb128 0x2
	.quad	.LVL35
	.long	0x72c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xd
	.long	.LASF33
	.byte	0x2a
	.quad	.LFB39
	.quad	.LFE39-.LFB39
	.uleb128 0x1
	.byte	0x9c
	.long	0x82d
	.uleb128 0x8
	.string	"s"
	.byte	0x2a
	.byte	0x13
	.long	0x79
	.long	.LLST8
	.long	.LVUS8
	.uleb128 0x9
	.string	"i"
	.byte	0x2c
	.byte	0x9
	.long	0x6b
	.long	.LLST9
	.long	.LVUS9
	.uleb128 0x2
	.quad	.LVL24
	.long	0x72c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x15
	.long	.LASF34
	.byte	0x23
	.quad	.LFB38
	.quad	.LFE38-.LFB38
	.uleb128 0x1
	.byte	0x9c
	.long	0x85d
	.uleb128 0x8
	.string	"len"
	.byte	0x23
	.byte	0x1b
	.long	0x6b
	.long	.LLST1
	.long	.LVUS1
	.byte	0
	.uleb128 0x15
	.long	.LASF35
	.byte	0x1e
	.quad	.LFB37
	.quad	.LFE37-.LFB37
	.uleb128 0x1
	.byte	0x9c
	.long	0x888
	.uleb128 0x23
	.string	"len"
	.byte	0x1
	.byte	0x1e
	.byte	0x19
	.long	0x6b
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.uleb128 0x24
	.long	.LASF40
	.byte	0x1
	.byte	0x17
	.byte	0xd
	.quad	.LFB36
	.quad	.LFE36-.LFB36
	.uleb128 0x1
	.byte	0x9c
	.long	0x8b8
	.uleb128 0x9
	.string	"i"
	.byte	0x19
	.byte	0x7
	.long	0x6b
	.long	.LLST0
	.long	.LVUS0
	.byte	0
	.uleb128 0x25
	.long	.LASF36
	.byte	0x2
	.byte	0x6e
	.byte	0x1
	.long	0x6b
	.byte	0x3
	.long	0x8d7
	.uleb128 0x26
	.long	.LASF41
	.byte	0x2
	.byte	0x6e
	.byte	0x20
	.long	0x9d
	.uleb128 0x13
	.byte	0
	.uleb128 0x16
	.uleb128 0x7
	.byte	0x9e
	.uleb128 0x5
	.byte	0x20
	.byte	0x5c
	.byte	0x5c
	.byte	0xa
	.byte	0
	.uleb128 0x27
	.long	.LASF42
	.long	.LASF43
	.byte	0x7
	.byte	0
	.uleb128 0x16
	.uleb128 0x18
	.byte	0x9e
	.uleb128 0x16
	.byte	0x4c
	.byte	0x65
	.byte	0x6e
	.byte	0x67
	.byte	0x74
	.byte	0x68
	.byte	0x9
	.byte	0x6c
	.byte	0x6f
	.byte	0x77
	.byte	0x65
	.byte	0x72
	.byte	0x31
	.byte	0x9
	.byte	0x6c
	.byte	0x6f
	.byte	0x77
	.byte	0x65
	.byte	0x72
	.byte	0x32
	.byte	0xa
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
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
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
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
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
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
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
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
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xd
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
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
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
	.uleb128 0x7
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x16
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
	.uleb128 0x11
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
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.uleb128 0x13
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x14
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
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x36
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x17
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
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x18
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
	.uleb128 0x19
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x1f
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
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x20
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
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x2e
	.byte	0x1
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
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x24
	.uleb128 0x2e
	.byte	0x1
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
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x25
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
	.uleb128 0x26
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
	.uleb128 0x27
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
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.value	0x5
	.byte	0x8
	.byte	0
	.long	0
.Ldebug_loc0:
.LVUS36:
	.uleb128 0
	.uleb128 .LVU205
	.uleb128 .LVU205
	.uleb128 .LVU213
	.uleb128 .LVU213
	.uleb128 .LVU214
	.uleb128 .LVU214
	.uleb128 0
.LLST36:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL79-1-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL79-1-.Ltext0
	.uleb128 .LVL82-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL82-.Ltext0
	.uleb128 .LVL83-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL83-.Ltext0
	.uleb128 .LFE47-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS37:
	.uleb128 0
	.uleb128 .LVU205
	.uleb128 .LVU205
	.uleb128 0
.LLST37:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL79-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL79-1-.Ltext0
	.uleb128 .LFE47-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS24:
	.uleb128 .LVU145
	.uleb128 .LVU149
	.uleb128 .LVU149
	.uleb128 .LVU163
	.uleb128 .LVU163
	.uleb128 .LVU168
	.uleb128 .LVU168
	.uleb128 .LVU182
	.uleb128 .LVU182
	.uleb128 .LVU187
	.uleb128 .LVU187
	.uleb128 .LVU201
.LLST24:
	.byte	0x4
	.uleb128 .LVL59-.Ltext0
	.uleb128 .LVL60-.Ltext0
	.uleb128 0x4
	.byte	0xa
	.value	0x4000
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL60-.Ltext0
	.uleb128 .LVL64-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL64-.Ltext0
	.uleb128 .LVL65-.Ltext0
	.uleb128 0x4
	.byte	0xa
	.value	0x4000
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL65-.Ltext0
	.uleb128 .LVL70-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL70-.Ltext0
	.uleb128 .LVL71-.Ltext0
	.uleb128 0x4
	.byte	0xa
	.value	0x4000
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL71-.Ltext0
	.uleb128 .LVL77-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS26:
	.uleb128 .LVU151
	.uleb128 .LVU154
.LLST26:
	.byte	0x4
	.uleb128 .LVL60-.Ltext0
	.uleb128 .LVL61-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC5
	.byte	0x9f
	.byte	0
.LVUS28:
	.uleb128 .LVU158
	.uleb128 .LVU161
.LLST28:
	.byte	0x4
	.uleb128 .LVL63-.Ltext0
	.uleb128 .LVL64-.Ltext0
	.uleb128 0x6
	.byte	0xa0
	.long	.Ldebug_info0+2263
	.sleb128 0
	.byte	0
.LVUS30:
	.uleb128 .LVU170
	.uleb128 .LVU173
.LLST30:
	.byte	0x4
	.uleb128 .LVL66-.Ltext0
	.uleb128 .LVL67-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC7
	.byte	0x9f
	.byte	0
.LVUS32:
	.uleb128 .LVU177
	.uleb128 .LVU180
.LLST32:
	.byte	0x4
	.uleb128 .LVL69-.Ltext0
	.uleb128 .LVL70-.Ltext0
	.uleb128 0x6
	.byte	0xa0
	.long	.Ldebug_info0+2263
	.sleb128 0
	.byte	0
.LVUS34:
	.uleb128 .LVU189
	.uleb128 .LVU192
.LLST34:
	.byte	0x4
	.uleb128 .LVL72-.Ltext0
	.uleb128 .LVL73-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC8
	.byte	0x9f
	.byte	0
.LVUS35:
	.uleb128 .LVU196
	.uleb128 .LVU199
.LLST35:
	.byte	0x4
	.uleb128 .LVL75-.Ltext0
	.uleb128 .LVL76-.Ltext0
	.uleb128 0x6
	.byte	0xa0
	.long	.Ldebug_info0+2263
	.sleb128 0
	.byte	0
.LVUS17:
	.uleb128 .LVU117
	.uleb128 .LVU123
	.uleb128 .LVU123
	.uleb128 .LVU141
.LLST17:
	.byte	0x4
	.uleb128 .LVL50-.Ltext0
	.uleb128 .LVL51-.Ltext0
	.uleb128 0x4
	.byte	0xa
	.value	0x4e20
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LVL58-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS18:
	.uleb128 .LVU112
	.uleb128 .LVU115
.LLST18:
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x6
	.byte	0xa0
	.long	.Ldebug_info0+2283
	.sleb128 0
	.byte	0
.LVUS20:
	.uleb128 .LVU124
	.uleb128 .LVU127
.LLST20:
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LVL52-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC2
	.byte	0x9f
	.byte	0
.LVUS22:
	.uleb128 .LVU129
	.uleb128 .LVU132
.LLST22:
	.byte	0x4
	.uleb128 .LVL53-.Ltext0
	.uleb128 .LVL54-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC3
	.byte	0x9f
	.byte	0
.LVUS23:
	.uleb128 .LVU134
	.uleb128 .LVU137
.LLST23:
	.byte	0x4
	.uleb128 .LVL55-.Ltext0
	.uleb128 .LVL56-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC4
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 0
.LLST2:
	.byte	0x4
	.uleb128 .LVL7-.Ltext0
	.uleb128 .LVL8-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL8-.Ltext0
	.uleb128 .LVL12-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL12-.Ltext0
	.uleb128 .LFE44-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU30
.LLST3:
	.byte	0x4
	.uleb128 .LVL7-.Ltext0
	.uleb128 .LVL9-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS4:
	.uleb128 .LVU32
	.uleb128 .LVU36
.LLST4:
	.byte	0x4
	.uleb128 .LVL10-.Ltext0
	.uleb128 .LVL11-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS5:
	.uleb128 .LVU33
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 0
.LLST5:
	.byte	0x4
	.uleb128 .LVL10-.Ltext0
	.uleb128 .LVL11-.Ltext0
	.uleb128 0x1d
	.byte	0xa5
	.uleb128 0x11
	.uleb128 0x2e
	.byte	0x3
	.quad	clock_rate
	.byte	0xa6
	.byte	0x8
	.uleb128 0x2e
	.byte	0xa4
	.uleb128 0x2e
	.byte	0x8
	.long	0
	.long	0x412e8480
	.byte	0x1e
	.byte	0x1b
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.Ltext0
	.uleb128 .LFE44-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS15:
	.uleb128 0
	.uleb128 .LVU104
	.uleb128 .LVU104
	.uleb128 0
.LLST15:
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LVL44-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL44-.Ltext0
	.uleb128 .LFE43-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS16:
	.uleb128 .LVU103
	.uleb128 .LVU108
.LLST16:
	.byte	0x4
	.uleb128 .LVL43-.Ltext0
	.uleb128 .LVL48-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS10:
	.uleb128 0
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 0
.LLST10:
	.byte	0x4
	.uleb128 .LVL27-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL29-.Ltext0
	.uleb128 .LFE42-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS11:
	.uleb128 .LVU75
	.uleb128 .LVU80
.LLST11:
	.byte	0x4
	.uleb128 .LVL28-.Ltext0
	.uleb128 .LVL33-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS6:
	.uleb128 0
	.uleb128 .LVU46
	.uleb128 .LVU46
	.uleb128 0
.LLST6:
	.byte	0x4
	.uleb128 .LVL13-.Ltext0
	.uleb128 .LVL16-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL16-.Ltext0
	.uleb128 .LFE41-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS7:
	.uleb128 .LVU41
	.uleb128 .LVU44
	.uleb128 .LVU44
	.uleb128 .LVU49
	.uleb128 .LVU52
	.uleb128 0
.LLST7:
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL15-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL15-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL19-.Ltext0
	.uleb128 .LFE41-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS12:
	.uleb128 0
	.uleb128 .LVU86
	.uleb128 .LVU86
	.uleb128 .LVU98
	.uleb128 .LVU98
	.uleb128 0
.LLST12:
	.byte	0x4
	.uleb128 .LVL34-.Ltext0
	.uleb128 .LVL35-1-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL35-1-.Ltext0
	.uleb128 .LVL41-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL41-.Ltext0
	.uleb128 .LFE40-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS13:
	.uleb128 .LVU87
	.uleb128 .LVU89
	.uleb128 .LVU89
	.uleb128 .LVU90
	.uleb128 .LVU90
	.uleb128 .LVU91
	.uleb128 .LVU92
	.uleb128 .LVU97
.LLST13:
	.byte	0x4
	.uleb128 .LVL35-.Ltext0
	.uleb128 .LVL37-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL37-.Ltext0
	.uleb128 .LVL37-.Ltext0
	.uleb128 0x6
	.byte	0x71
	.sleb128 0
	.byte	0x73
	.sleb128 0
	.byte	0x1c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL37-.Ltext0
	.uleb128 .LVL38-.Ltext0
	.uleb128 0x8
	.byte	0x71
	.sleb128 0
	.byte	0x73
	.sleb128 0
	.byte	0x1c
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL39-.Ltext0
	.uleb128 .LVL40-.Ltext0
	.uleb128 0x6
	.byte	0x71
	.sleb128 0
	.byte	0x73
	.sleb128 0
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS14:
	.uleb128 .LVU86
	.uleb128 .LVU88
.LLST14:
	.byte	0x4
	.uleb128 .LVL35-.Ltext0
	.uleb128 .LVL36-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS8:
	.uleb128 0
	.uleb128 .LVU58
	.uleb128 .LVU58
	.uleb128 .LVU70
	.uleb128 .LVU70
	.uleb128 0
.LLST8:
	.byte	0x4
	.uleb128 .LVL20-.Ltext0
	.uleb128 .LVL22-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL22-.Ltext0
	.uleb128 .LVL26-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL26-.Ltext0
	.uleb128 .LFE39-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS9:
	.uleb128 .LVU57
	.uleb128 .LVU58
	.uleb128 .LVU58
	.uleb128 .LVU59
	.uleb128 .LVU59
	.uleb128 .LVU60
	.uleb128 .LVU60
	.uleb128 .LVU69
.LLST9:
	.byte	0x4
	.uleb128 .LVL21-.Ltext0
	.uleb128 .LVL22-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.Ltext0
	.uleb128 .LVL22-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL22-.Ltext0
	.uleb128 .LVL23-.Ltext0
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL23-.Ltext0
	.uleb128 .LVL25-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 .LVU22
	.uleb128 .LVU22
	.uleb128 0
.LLST1:
	.byte	0x4
	.uleb128 .LVL5-.Ltext0
	.uleb128 .LVL6-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL6-.Ltext0
	.uleb128 .LFE38-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS0:
	.uleb128 .LVU3
	.uleb128 .LVU6
	.uleb128 .LVU6
	.uleb128 .LVU10
	.uleb128 .LVU10
	.uleb128 .LVU11
.LLST0:
	.byte	0x4
	.uleb128 .LVL0-.Ltext0
	.uleb128 .LVL1-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL2-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LVL3-.Ltext0
	.uleb128 0x3
	.byte	0x71
	.sleb128 1
	.byte	0x9f
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",@progbits
	.long	0x2c
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x8
	.byte	0
	.value	0
	.value	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	0
	.quad	0
	.section	.debug_rnglists,"",@progbits
.Ldebug_ranges0:
	.long	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.value	0x5
	.byte	0x8
	.byte	0
	.long	0
.LLRL19:
	.byte	0x4
	.uleb128 .LBB24-.Ltext0
	.uleb128 .LBE24-.Ltext0
	.byte	0x4
	.uleb128 .LBB30-.Ltext0
	.uleb128 .LBE30-.Ltext0
	.byte	0
.LLRL21:
	.byte	0x4
	.uleb128 .LBB27-.Ltext0
	.uleb128 .LBE27-.Ltext0
	.byte	0x4
	.uleb128 .LBB31-.Ltext0
	.uleb128 .LBE31-.Ltext0
	.byte	0
.LLRL25:
	.byte	0x4
	.uleb128 .LBB34-.Ltext0
	.uleb128 .LBE34-.Ltext0
	.byte	0x4
	.uleb128 .LBB37-.Ltext0
	.uleb128 .LBE37-.Ltext0
	.byte	0
.LLRL27:
	.byte	0x4
	.uleb128 .LBB38-.Ltext0
	.uleb128 .LBE38-.Ltext0
	.byte	0x4
	.uleb128 .LBB41-.Ltext0
	.uleb128 .LBE41-.Ltext0
	.byte	0
.LLRL29:
	.byte	0x4
	.uleb128 .LBB42-.Ltext0
	.uleb128 .LBE42-.Ltext0
	.byte	0x4
	.uleb128 .LBB45-.Ltext0
	.uleb128 .LBE45-.Ltext0
	.byte	0
.LLRL31:
	.byte	0x4
	.uleb128 .LBB46-.Ltext0
	.uleb128 .LBE46-.Ltext0
	.byte	0x4
	.uleb128 .LBB49-.Ltext0
	.uleb128 .LBE49-.Ltext0
	.byte	0
.LLRL33:
	.byte	0x4
	.uleb128 .LBB50-.Ltext0
	.uleb128 .LBE50-.Ltext0
	.byte	0x4
	.uleb128 .LBB53-.Ltext0
	.uleb128 .LBE53-.Ltext0
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF14:
	.string	"test_funct"
.LASF41:
	.string	"__fmt"
.LASF18:
	.string	"fcyc"
.LASF16:
	.string	"clock_rate"
.LASF39:
	.string	"run_test"
.LASF33:
	.string	"lower1"
.LASF32:
	.string	"lower2"
.LASF37:
	.string	"GNU C17 11.3.0 -msse4 -mfpmath=sse -m64 -mtune=generic -march=x86-64 -g -O1 -fno-inline -fno-optimize-sibling-calls -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection"
.LASF40:
	.string	"init"
.LASF17:
	.string	"__printf_chk"
.LASF35:
	.string	"set_len"
.LASF30:
	.string	"strlen"
.LASF15:
	.string	"data"
.LASF43:
	.string	"__builtin_puts"
.LASF22:
	.string	"linear"
.LASF23:
	.string	"size"
.LASF26:
	.string	"lenp"
.LASF34:
	.string	"unset_len"
.LASF21:
	.string	"expo"
.LASF3:
	.string	"long unsigned int"
.LASF6:
	.string	"short unsigned int"
.LASF13:
	.string	"size_t"
.LASF5:
	.string	"unsigned char"
.LASF2:
	.string	"double"
.LASF29:
	.string	"main"
.LASF28:
	.string	"test_lower1"
.LASF27:
	.string	"test_lower2"
.LASF4:
	.string	"unsigned int"
.LASF12:
	.string	"long long unsigned int"
.LASF38:
	.string	"set_fcyc_compensate"
.LASF25:
	.string	"time"
.LASF19:
	.string	"argc"
.LASF11:
	.string	"long long int"
.LASF10:
	.string	"char"
.LASF36:
	.string	"printf"
.LASF8:
	.string	"short int"
.LASF20:
	.string	"argv"
.LASF9:
	.string	"long int"
.LASF42:
	.string	"puts"
.LASF7:
	.string	"signed char"
.LASF31:
	.string	"length"
.LASF24:
	.string	"cycs"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/inline/cex/code/code-all/opt"
.LASF0:
	.string	"lower.c"
	.ident	"GCC: (Ubuntu 11.3.0-1ubuntu1~22.04) 11.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
