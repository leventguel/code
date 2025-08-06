	.file	"div.c"
	.text
.Ltext0:
	.file 0 "/home/inline/cex/code/code-all/opt" "div.c"
	.globl	itest
	.type	itest, @function
itest:
.LVL0:
.LFB25:
	.file 1 "div.c"
	.loc 1 52 1 view -0
	.cfi_startproc
	.loc 1 52 1 is_stmt 0 view .LVU1
	endbr64
	.loc 1 53 3 is_stmt 1 view .LVU2
.LVL1:
	.loc 1 54 3 view .LVU3
	.loc 1 55 3 view .LVU4
	.loc 1 56 3 view .LVU5
	.loc 1 56 8 is_stmt 0 view .LVU6
	movl	(%rdi), %r9d
	salq	$11, %r9
	leaq	ival(%rip), %rax
	addq	%rax, %r9
.LVL2:
	.loc 1 57 3 is_stmt 1 view .LVU7
	.loc 1 57 8 is_stmt 0 view .LVU8
	movl	4(%rdi), %r8d
	salq	$11, %r8
	addq	%rax, %r8
.LVL3:
	.loc 1 58 3 is_stmt 1 view .LVU9
	.loc 1 59 3 view .LVU10
	.loc 1 60 3 view .LVU11
	.loc 1 60 6 is_stmt 0 view .LVU12
	cmpl	$0, 8(%rdi)
	je	.L6
	movl	$0, %ecx
	.loc 1 62 29 view .LVU13
	movl	$1, %edi
.LVL4:
	.loc 1 62 29 view .LVU14
	jmp	.L4
.LVL5:
.L3:
	.loc 1 62 12 discriminator 4 view .LVU15
	movl	%eax, -4(%rsp)
	.loc 1 61 28 is_stmt 1 discriminator 4 view .LVU16
.LVL6:
	.loc 1 61 19 discriminator 4 view .LVU17
	addq	$4, %rcx
.LVL7:
	.loc 1 61 19 is_stmt 0 discriminator 4 view .LVU18
	cmpq	$2048, %rcx
	je	.L10
.LVL8:
.L4:
	.loc 1 62 7 is_stmt 1 view .LVU19
	.loc 1 62 17 is_stmt 0 view .LVU20
	movl	(%r8,%rcx), %esi
	.loc 1 62 29 view .LVU21
	movl	%edi, %eax
	testl	%esi, %esi
	js	.L3
	.loc 1 62 29 discriminator 1 view .LVU22
	movl	(%r9,%rcx), %eax
	cltd
	idivl	%esi
	jmp	.L3
.LVL9:
.L10:
	.loc 1 62 29 discriminator 1 view .LVU23
	ret
.LVL10:
.L6:
	.loc 1 62 29 discriminator 1 view .LVU24
	movl	$0, %ecx
.L2:
.LVL11:
	.loc 1 65 7 is_stmt 1 discriminator 3 view .LVU25
	.loc 1 65 21 is_stmt 0 discriminator 3 view .LVU26
	movl	(%r9,%rcx), %eax
	cltd
	idivl	(%r8,%rcx)
	.loc 1 65 12 discriminator 3 view .LVU27
	movl	%eax, -4(%rsp)
	.loc 1 64 28 is_stmt 1 discriminator 3 view .LVU28
.LVL12:
	.loc 1 64 19 discriminator 3 view .LVU29
	addq	$4, %rcx
.LVL13:
	.loc 1 64 19 is_stmt 0 discriminator 3 view .LVU30
	cmpq	$2048, %rcx
	jne	.L2
	.loc 1 67 1 view .LVU31
	ret
	.cfi_endproc
.LFE25:
	.size	itest, .-itest
	.globl	ltest
	.type	ltest, @function
ltest:
.LVL14:
.LFB26:
	.loc 1 70 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 70 1 is_stmt 0 view .LVU33
	endbr64
	.loc 1 71 3 is_stmt 1 view .LVU34
.LVL15:
	.loc 1 72 3 view .LVU35
	.loc 1 73 3 view .LVU36
	.loc 1 74 3 view .LVU37
	.loc 1 74 9 is_stmt 0 view .LVU38
	movl	(%rdi), %r9d
	salq	$12, %r9
	leaq	lval(%rip), %rax
	addq	%rax, %r9
.LVL16:
	.loc 1 75 3 is_stmt 1 view .LVU39
	.loc 1 75 9 is_stmt 0 view .LVU40
	movl	4(%rdi), %r8d
	salq	$12, %r8
	addq	%rax, %r8
.LVL17:
	.loc 1 76 3 is_stmt 1 view .LVU41
	.loc 1 77 3 view .LVU42
	.loc 1 78 3 view .LVU43
	.loc 1 78 6 is_stmt 0 view .LVU44
	cmpl	$0, 8(%rdi)
	je	.L16
	movl	$0, %ecx
	.loc 1 80 29 view .LVU45
	movl	$1, %edi
.LVL18:
	.loc 1 80 29 view .LVU46
	jmp	.L14
.LVL19:
.L13:
	.loc 1 80 12 discriminator 4 view .LVU47
	movq	%rax, -8(%rsp)
	.loc 1 79 28 is_stmt 1 discriminator 4 view .LVU48
.LVL20:
	.loc 1 79 19 discriminator 4 view .LVU49
	addq	$8, %rcx
.LVL21:
	.loc 1 79 19 is_stmt 0 discriminator 4 view .LVU50
	cmpq	$4096, %rcx
	je	.L20
.LVL22:
.L14:
	.loc 1 80 7 is_stmt 1 view .LVU51
	.loc 1 80 17 is_stmt 0 view .LVU52
	movq	(%r8,%rcx), %rsi
	.loc 1 80 29 view .LVU53
	movq	%rdi, %rax
	testq	%rsi, %rsi
	js	.L13
	.loc 1 80 29 discriminator 1 view .LVU54
	movq	(%r9,%rcx), %rax
	cqto
	idivq	%rsi
	jmp	.L13
.LVL23:
.L20:
	.loc 1 80 29 discriminator 1 view .LVU55
	ret
.LVL24:
.L16:
	.loc 1 80 29 discriminator 1 view .LVU56
	movl	$0, %ecx
.L12:
.LVL25:
	.loc 1 83 7 is_stmt 1 discriminator 3 view .LVU57
	.loc 1 83 21 is_stmt 0 discriminator 3 view .LVU58
	movq	(%r9,%rcx), %rax
	cqto
	idivq	(%r8,%rcx)
	.loc 1 83 12 discriminator 3 view .LVU59
	movq	%rax, -8(%rsp)
	.loc 1 82 28 is_stmt 1 discriminator 3 view .LVU60
.LVL26:
	.loc 1 82 19 discriminator 3 view .LVU61
	addq	$8, %rcx
.LVL27:
	.loc 1 82 19 is_stmt 0 discriminator 3 view .LVU62
	cmpq	$4096, %rcx
	jne	.L12
	.loc 1 85 1 view .LVU63
	ret
	.cfi_endproc
.LFE26:
	.size	ltest, .-ltest
	.globl	ftest
	.type	ftest, @function
ftest:
.LVL28:
.LFB27:
	.loc 1 88 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 88 1 is_stmt 0 view .LVU65
	endbr64
	.loc 1 89 3 is_stmt 1 view .LVU66
.LVL29:
	.loc 1 90 3 view .LVU67
	.loc 1 91 3 view .LVU68
	.loc 1 92 3 view .LVU69
	.loc 1 92 10 is_stmt 0 view .LVU70
	movl	(%rdi), %ecx
	salq	$11, %rcx
	leaq	fval(%rip), %rax
	addq	%rax, %rcx
.LVL30:
	.loc 1 93 3 is_stmt 1 view .LVU71
	.loc 1 93 10 is_stmt 0 view .LVU72
	movl	4(%rdi), %edx
	salq	$11, %rdx
	addq	%rax, %rdx
.LVL31:
	.loc 1 94 3 is_stmt 1 view .LVU73
	.loc 1 95 3 view .LVU74
	.loc 1 96 3 view .LVU75
	.loc 1 96 6 is_stmt 0 view .LVU76
	cmpl	$0, 8(%rdi)
	je	.L26
	movl	$0, %eax
	.loc 1 98 29 view .LVU77
	pxor	%xmm3, %xmm3
	movss	.LC0(%rip), %xmm2
	jmp	.L24
.LVL32:
.L23:
	.loc 1 98 12 discriminator 4 view .LVU78
	movss	%xmm0, -4(%rsp)
	.loc 1 97 28 is_stmt 1 discriminator 4 view .LVU79
.LVL33:
	.loc 1 97 19 discriminator 4 view .LVU80
	addq	$4, %rax
.LVL34:
	.loc 1 97 19 is_stmt 0 discriminator 4 view .LVU81
	cmpq	$2048, %rax
	je	.L30
.LVL35:
.L24:
	.loc 1 98 7 is_stmt 1 view .LVU82
	.loc 1 98 17 is_stmt 0 view .LVU83
	movss	(%rdx,%rax), %xmm1
	.loc 1 98 29 view .LVU84
	movaps	%xmm2, %xmm0
	comiss	%xmm1, %xmm3
	ja	.L23
	.loc 1 98 29 discriminator 2 view .LVU85
	movss	(%rcx,%rax), %xmm0
	divss	%xmm1, %xmm0
	jmp	.L23
.LVL36:
.L30:
	.loc 1 98 29 discriminator 2 view .LVU86
	ret
.LVL37:
.L26:
	.loc 1 98 29 discriminator 2 view .LVU87
	movl	$0, %eax
.L22:
.LVL38:
	.loc 1 101 7 is_stmt 1 discriminator 3 view .LVU88
	.loc 1 101 21 is_stmt 0 discriminator 3 view .LVU89
	movss	(%rcx,%rax), %xmm0
	divss	(%rdx,%rax), %xmm0
	.loc 1 101 12 discriminator 3 view .LVU90
	movss	%xmm0, -4(%rsp)
	.loc 1 100 28 is_stmt 1 discriminator 3 view .LVU91
.LVL39:
	.loc 1 100 19 discriminator 3 view .LVU92
	addq	$4, %rax
.LVL40:
	.loc 1 100 19 is_stmt 0 discriminator 3 view .LVU93
	cmpq	$2048, %rax
	jne	.L22
	.loc 1 103 1 view .LVU94
	ret
	.cfi_endproc
.LFE27:
	.size	ftest, .-ftest
	.globl	dtest
	.type	dtest, @function
dtest:
.LVL41:
.LFB28:
	.loc 1 106 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 106 1 is_stmt 0 view .LVU96
	endbr64
	.loc 1 107 3 is_stmt 1 view .LVU97
.LVL42:
	.loc 1 108 3 view .LVU98
	.loc 1 109 3 view .LVU99
	.loc 1 110 3 view .LVU100
	.loc 1 110 11 is_stmt 0 view .LVU101
	movl	(%rdi), %ecx
	salq	$12, %rcx
	leaq	dval(%rip), %rax
	addq	%rax, %rcx
.LVL43:
	.loc 1 111 3 is_stmt 1 view .LVU102
	.loc 1 111 11 is_stmt 0 view .LVU103
	movl	4(%rdi), %edx
	salq	$12, %rdx
	addq	%rax, %rdx
.LVL44:
	.loc 1 112 3 is_stmt 1 view .LVU104
	.loc 1 113 3 view .LVU105
	.loc 1 114 3 view .LVU106
	.loc 1 114 6 is_stmt 0 view .LVU107
	cmpl	$0, 8(%rdi)
	je	.L36
	movl	$0, %eax
	.loc 1 116 29 view .LVU108
	pxor	%xmm3, %xmm3
	movsd	.LC2(%rip), %xmm2
	jmp	.L34
.LVL45:
.L33:
	.loc 1 116 12 discriminator 4 view .LVU109
	movsd	%xmm0, -8(%rsp)
	.loc 1 115 28 is_stmt 1 discriminator 4 view .LVU110
.LVL46:
	.loc 1 115 19 discriminator 4 view .LVU111
	addq	$8, %rax
.LVL47:
	.loc 1 115 19 is_stmt 0 discriminator 4 view .LVU112
	cmpq	$4096, %rax
	je	.L40
.LVL48:
.L34:
	.loc 1 116 7 is_stmt 1 view .LVU113
	.loc 1 116 17 is_stmt 0 view .LVU114
	movsd	(%rdx,%rax), %xmm1
	.loc 1 116 29 view .LVU115
	movapd	%xmm2, %xmm0
	comisd	%xmm1, %xmm3
	ja	.L33
	.loc 1 116 29 discriminator 2 view .LVU116
	movsd	(%rcx,%rax), %xmm0
	divsd	%xmm1, %xmm0
	jmp	.L33
.LVL49:
.L40:
	.loc 1 116 29 discriminator 2 view .LVU117
	ret
.LVL50:
.L36:
	.loc 1 116 29 discriminator 2 view .LVU118
	movl	$0, %eax
.L32:
.LVL51:
	.loc 1 119 7 is_stmt 1 discriminator 3 view .LVU119
	.loc 1 119 21 is_stmt 0 discriminator 3 view .LVU120
	movsd	(%rcx,%rax), %xmm0
	divsd	(%rdx,%rax), %xmm0
	.loc 1 119 12 discriminator 3 view .LVU121
	movsd	%xmm0, -8(%rsp)
	.loc 1 118 28 is_stmt 1 discriminator 3 view .LVU122
.LVL52:
	.loc 1 118 19 discriminator 3 view .LVU123
	addq	$8, %rax
.LVL53:
	.loc 1 118 19 is_stmt 0 discriminator 3 view .LVU124
	cmpq	$4096, %rax
	jne	.L32
	.loc 1 121 1 view .LVU125
	ret
	.cfi_endproc
.LFE28:
	.size	dtest, .-dtest
	.type	init, @function
init:
.LFB24:
	.loc 1 17 1 is_stmt 1 view -0
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	.loc 1 18 3 view .LVU127
	.loc 1 19 3 view .LVU128
.LVL54:
	.loc 1 19 17 view .LVU129
	leaq	ival(%rip), %rax
	movq	%rax, 8(%rsp)
	.loc 1 17 1 is_stmt 0 view .LVU130
	movq	$0, 16(%rsp)
	jmp	.L42
.LVL55:
.L45:
.LBB12:
	.loc 1 26 7 view .LVU131
	cmpl	$3, %ebx
	jne	.L48
	.loc 1 37 15 view .LVU132
	movl	%eax, %ebp
	.loc 1 37 2 is_stmt 1 view .LVU133
	.loc 1 37 15 is_stmt 0 view .LVU134
	call	random@PLT
.LVL56:
	.loc 1 37 15 view .LVU135
	movq	%rax, %rdx
	.loc 1 37 36 view .LVU136
	movl	%ebp, %eax
	negl	%eax
	testb	$1, %dl
	cmove	%eax, %ebp
.LVL57:
	.loc 1 37 13 view .LVU137
	movq	8(%rsp), %rax
.LVL58:
	.loc 1 37 13 view .LVU138
	movl	%ebp, 6144(%rax)
	.loc 1 38 2 is_stmt 1 view .LVU139
	.loc 1 40 7 view .LVU140
	.loc 1 40 34 is_stmt 0 view .LVU141
	movslq	24(%rsp), %rax
	addq	$1536, %rax
	leaq	ival(%rip), %rsi
	movl	(%rsi,%rax,4), %edx
	.loc 1 40 20 view .LVU142
	movslq	%edx, %rcx
	leaq	lval(%rip), %rdi
	movq	%rcx, (%rdi,%rax,8)
	.loc 1 41 7 is_stmt 1 view .LVU143
	.loc 1 41 20 is_stmt 0 view .LVU144
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%edx, %xmm0
	leaq	fval(%rip), %rcx
	movss	%xmm0, (%rcx,%rax,4)
	.loc 1 42 7 is_stmt 1 view .LVU145
	.loc 1 42 20 is_stmt 0 view .LVU146
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%edx, %xmm0
	leaq	dval(%rip), %rsi
	movsd	%xmm0, (%rsi,%rax,8)
.LBE12:
	.loc 1 20 25 is_stmt 1 view .LVU147
.LVL59:
	.loc 1 20 19 view .LVU148
.L53:
	.loc 1 19 26 discriminator 2 view .LVU149
	.loc 1 19 17 discriminator 2 view .LVU150
	addq	$1, 16(%rsp)
.LVL60:
	.loc 1 19 17 is_stmt 0 discriminator 2 view .LVU151
	movq	16(%rsp), %rax
	addq	$4, 8(%rsp)
	cmpq	$512, %rax
	je	.L41
.L42:
	.loc 1 19 17 discriminator 2 view .LVU152
	movq	16(%rsp), %rdi
	movl	%edi, %esi
	movl	%edi, 24(%rsp)
.LVL61:
	.loc 1 20 19 is_stmt 1 view .LVU153
	leaq	0(,%rdi,8), %rax
	leaq	lval(%rip), %rcx
	leaq	(%rax,%rcx), %r15
	leaq	fval(%rip), %rcx
	leaq	(%rcx,%rdi,4), %r14
	leaq	dval(%rip), %rcx
	leaq	(%rax,%rcx), %rbp
	.loc 1 17 1 is_stmt 0 view .LVU154
	movq	8(%rsp), %r13
	movl	$1, %r12d
.LBB13:
	.loc 1 34 17 view .LVU155
	andl	$1, %esi
.LVL62:
	.loc 1 34 17 view .LVU156
	movl	%esi, 28(%rsp)
	jmp	.L55
.LVL63:
.L46:
	.loc 1 28 2 is_stmt 1 view .LVU157
	.loc 1 28 15 is_stmt 0 view .LVU158
	negl	%eax
.LVL64:
	.loc 1 28 15 view .LVU159
	movq	8(%rsp), %rsi
	movl	%eax, (%rsi)
	.loc 1 29 2 is_stmt 1 view .LVU160
.LVL65:
.L50:
	.loc 1 40 7 view .LVU161
	.loc 1 40 34 is_stmt 0 view .LVU162
	movl	0(%r13), %eax
	.loc 1 40 20 view .LVU163
	movslq	%eax, %rdx
	movq	%rdx, (%r15)
	.loc 1 41 7 is_stmt 1 view .LVU164
	.loc 1 41 20 is_stmt 0 view .LVU165
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%eax, %xmm0
	movss	%xmm0, (%r14)
	.loc 1 42 7 is_stmt 1 view .LVU166
	.loc 1 42 20 is_stmt 0 view .LVU167
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	movsd	%xmm0, 0(%rbp)
.LBE13:
	.loc 1 20 25 is_stmt 1 view .LVU168
.LVL66:
	.loc 1 20 19 view .LVU169
.L56:
	.loc 1 20 19 is_stmt 0 view .LVU170
	addl	$1, %r12d
	addq	$2048, %r13
	addq	$4096, %r15
	addq	$2048, %r14
	addq	$4096, %rbp
.L55:
	.loc 1 20 19 view .LVU171
	leal	-1(%r12), %ebx
.LVL67:
.LBB14:
	.loc 1 22 14 is_stmt 1 view .LVU172
.L43:
	.loc 1 23 2 view .LVU173
	.loc 1 23 8 is_stmt 0 view .LVU174
	call	random@PLT
.LVL68:
	.loc 1 23 6 view .LVU175
	movl	%eax, %edx
.LVL69:
	.loc 1 22 14 is_stmt 1 view .LVU176
	testl	%eax, %eax
	je	.L43
	.loc 1 24 7 view .LVU177
	negl	%eax
.LVL70:
	.loc 1 24 7 is_stmt 0 view .LVU178
	cmovs	%edx, %eax
.LVL71:
	.loc 1 26 7 is_stmt 1 view .LVU179
	cmpl	$2, %ebx
	je	.L44
	jg	.L45
	testl	%ebx, %ebx
	je	.L46
	cmpl	$1, %ebx
	jne	.L48
	.loc 1 31 2 view .LVU180
	.loc 1 31 13 is_stmt 0 view .LVU181
	movq	8(%rsp), %rsi
	movl	%eax, 2048(%rsi)
	.loc 1 32 2 is_stmt 1 view .LVU182
	jmp	.L50
.L44:
	.loc 1 34 2 view .LVU183
	.loc 1 34 29 is_stmt 0 view .LVU184
	movl	%eax, %edx
	negl	%edx
	cmpl	$0, 28(%rsp)
	cmove	%edx, %eax
.LVL72:
	.loc 1 34 13 view .LVU185
	movq	8(%rsp), %rcx
	movl	%eax, 4096(%rcx)
	.loc 1 35 2 is_stmt 1 view .LVU186
	jmp	.L50
.LVL73:
.L48:
	.loc 1 40 7 discriminator 2 view .LVU187
	.loc 1 40 34 is_stmt 0 discriminator 2 view .LVU188
	movl	0(%r13), %eax
.LVL74:
	.loc 1 40 20 discriminator 2 view .LVU189
	movslq	%eax, %rdx
.LVL75:
	.loc 1 40 20 discriminator 2 view .LVU190
	movq	%rdx, (%r15)
	.loc 1 41 7 is_stmt 1 discriminator 2 view .LVU191
	.loc 1 41 20 is_stmt 0 discriminator 2 view .LVU192
	pxor	%xmm0, %xmm0
	cvtsi2ssl	%eax, %xmm0
	movss	%xmm0, (%r14)
	.loc 1 42 7 is_stmt 1 discriminator 2 view .LVU193
	.loc 1 42 20 is_stmt 0 discriminator 2 view .LVU194
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	movsd	%xmm0, 0(%rbp)
.LBE14:
	.loc 1 20 25 is_stmt 1 discriminator 2 view .LVU195
.LVL76:
	.loc 1 20 19 discriminator 2 view .LVU196
	cmpl	$3, %r12d
	jle	.L56
	jmp	.L53
.LVL77:
.L41:
	.loc 1 45 1 is_stmt 0 view .LVU197
	addq	$40, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE24:
	.size	init, .-init
	.globl	cpt
	.type	cpt, @function
cpt:
.LVL78:
.LFB29:
	.loc 1 124 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 124 1 is_stmt 0 view .LVU199
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	.loc 1 124 1 view .LVU200
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	.loc 1 125 3 is_stmt 1 view .LVU201
	.loc 1 125 7 is_stmt 0 view .LVU202
	movl	%esi, 12(%rsp)
	movl	%edx, 16(%rsp)
	movl	%ecx, 20(%rsp)
	.loc 1 126 3 is_stmt 1 view .LVU203
	.loc 1 126 14 is_stmt 0 view .LVU204
	leaq	12(%rsp), %rsi
.LVL79:
	.loc 1 126 14 view .LVU205
	call	fcyc@PLT
.LVL80:
	.loc 1 127 3 is_stmt 1 view .LVU206
	.loc 1 127 11 is_stmt 0 view .LVU207
	mulsd	.LC4(%rip), %xmm0
.LVL81:
	.loc 1 128 1 view .LVU208
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L62
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L62:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
.LVL82:
	.cfi_endproc
.LFE29:
	.size	cpt, .-cpt
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC5:
	.string	"Function: %s\t  div(+,   -)\tCPD = %.2f\n"
	.align 8
.LC6:
	.string	"Function: %s\t cdiv(+,   -)\tCPD = %.2f\n"
	.align 8
.LC7:
	.string	"Function: %s\t cdiv(-,   +)\tCPD = %.2f\n"
	.align 8
.LC8:
	.string	"Function: %s\t cdiv(+, a+-)\tCPD = %.2f\n"
	.align 8
.LC9:
	.string	"Function: %s\t cdiv(+, r+-)\tCPD = %.2f\n"
	.text
	.globl	run_tests
	.type	run_tests, @function
run_tests:
.LVL83:
.LFB30:
	.loc 1 131 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 131 1 is_stmt 0 view .LVU210
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, %rbp
	movq	%rsi, %rbx
	.loc 1 132 3 is_stmt 1 view .LVU211
	movl	$0, %ecx
	movl	$0, %edx
	movl	$1, %esi
.LVL84:
	.loc 1 132 3 is_stmt 0 view .LVU212
	call	cpt
.LVL85:
.LBB15:
.LBI15:
	.file 2 "/usr/include/x86_64-linux-gnu/bits/stdio2.h"
	.loc 2 110 1 is_stmt 1 view .LVU213
.LBB16:
	.loc 2 112 3 view .LVU214
	.loc 2 112 10 is_stmt 0 view .LVU215
	movq	%rbx, %rdx
	leaq	.LC5(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL86:
	.loc 2 112 10 view .LVU216
.LBE16:
.LBE15:
	.loc 1 134 3 is_stmt 1 view .LVU217
	movl	$1, %ecx
	movl	$0, %edx
	movl	$1, %esi
	movq	%rbp, %rdi
	call	cpt
.LVL87:
.LBB17:
.LBI17:
	.loc 2 110 1 view .LVU218
.LBB18:
	.loc 2 112 3 view .LVU219
	.loc 2 112 10 is_stmt 0 view .LVU220
	movq	%rbx, %rdx
	leaq	.LC6(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL88:
	.loc 2 112 10 view .LVU221
.LBE18:
.LBE17:
	.loc 1 136 3 is_stmt 1 view .LVU222
	movl	$1, %ecx
	movl	$1, %edx
	movl	$0, %esi
	movq	%rbp, %rdi
	call	cpt
.LVL89:
.LBB19:
.LBI19:
	.loc 2 110 1 view .LVU223
.LBB20:
	.loc 2 112 3 view .LVU224
	.loc 2 112 10 is_stmt 0 view .LVU225
	movq	%rbx, %rdx
	leaq	.LC7(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL90:
	.loc 2 112 10 view .LVU226
.LBE20:
.LBE19:
	.loc 1 138 3 is_stmt 1 view .LVU227
	movl	$1, %ecx
	movl	$2, %edx
	movl	$1, %esi
	movq	%rbp, %rdi
	call	cpt
.LVL91:
.LBB21:
.LBI21:
	.loc 2 110 1 view .LVU228
.LBB22:
	.loc 2 112 3 view .LVU229
	.loc 2 112 10 is_stmt 0 view .LVU230
	movq	%rbx, %rdx
	leaq	.LC8(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL92:
	.loc 2 112 10 view .LVU231
.LBE22:
.LBE21:
	.loc 1 140 3 is_stmt 1 view .LVU232
	movl	$1, %ecx
	movl	$3, %edx
	movl	$1, %esi
	movq	%rbp, %rdi
	call	cpt
.LVL93:
.LBB23:
.LBI23:
	.loc 2 110 1 view .LVU233
.LBB24:
	.loc 2 112 3 view .LVU234
	.loc 2 112 10 is_stmt 0 view .LVU235
	movq	%rbx, %rdx
	leaq	.LC9(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL94:
	.loc 2 112 10 view .LVU236
.LBE24:
.LBE23:
	.loc 1 142 1 view .LVU237
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
.LVL95:
	.loc 1 142 1 view .LVU238
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL96:
	.loc 1 142 1 view .LVU239
	ret
	.cfi_endproc
.LFE30:
	.size	run_tests, .-run_tests
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC10:
	.string	"int   "
.LC11:
	.string	"long  "
.LC12:
	.string	"float "
.LC13:
	.string	"double"
	.text
	.globl	main
	.type	main, @function
main:
.LFB31:
	.loc 1 145 1 is_stmt 1 view -0
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	.loc 1 146 5 view .LVU241
	movl	$0, %eax
	call	init
.LVL97:
	.loc 1 147 5 view .LVU242
	leaq	.LC10(%rip), %rsi
	leaq	itest(%rip), %rdi
	call	run_tests
.LVL98:
	.loc 1 148 5 view .LVU243
	leaq	.LC11(%rip), %rsi
	leaq	ltest(%rip), %rdi
	call	run_tests
.LVL99:
	.loc 1 149 5 view .LVU244
	leaq	.LC12(%rip), %rsi
	leaq	ftest(%rip), %rdi
	call	run_tests
.LVL100:
	.loc 1 150 5 view .LVU245
	leaq	.LC13(%rip), %rsi
	leaq	dtest(%rip), %rdi
	call	run_tests
.LVL101:
	.loc 1 151 5 view .LVU246
	.loc 1 152 1 is_stmt 0 view .LVU247
	movl	$0, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE31:
	.size	main, .-main
	.globl	use_cond
	.bss
	.align 4
	.type	use_cond, @object
	.size	use_cond, 4
use_cond:
	.zero	4
	.globl	den_type
	.align 4
	.type	den_type, @object
	.size	den_type, 4
den_type:
	.zero	4
	.globl	num_type
	.align 4
	.type	num_type, @object
	.size	num_type, 4
num_type:
	.zero	4
	.globl	dval
	.align 32
	.type	dval, @object
	.size	dval, 20480
dval:
	.zero	20480
	.globl	fval
	.align 32
	.type	fval, @object
	.size	fval, 10240
fval:
	.zero	10240
	.globl	lval
	.align 32
	.type	lval, @object
	.size	lval, 20480
lval:
	.zero	20480
	.globl	ival
	.align 32
	.type	ival, @object
	.size	ival, 10240
ival:
	.zero	10240
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353216
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.align 8
.LC4:
	.long	0
	.long	1063256064
	.text
.Letext0:
	.file 3 "../include/fcyc.h"
	.file 4 "/usr/include/stdlib.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x9e1
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x1a
	.long	.LASF40
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.long	.LASF2
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.long	.LASF3
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.long	.LASF4
	.uleb128 0x3
	.byte	0x2
	.byte	0x7
	.long	.LASF5
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.long	.LASF6
	.uleb128 0x3
	.byte	0x2
	.byte	0x5
	.long	.LASF7
	.uleb128 0x1b
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x12
	.long	0x58
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0x12
	.long	0x64
	.uleb128 0x6
	.long	0x75
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.long	.LASF9
	.uleb128 0x1c
	.long	0x75
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.long	.LASF10
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.long	.LASF11
	.uleb128 0x15
	.long	.LASF17
	.byte	0x3
	.byte	0x7
	.byte	0x10
	.long	0x9b
	.uleb128 0x6
	.long	0xa0
	.uleb128 0x1d
	.long	0xab
	.uleb128 0xa
	.long	0xab
	.byte	0
	.uleb128 0x6
	.long	0x58
	.uleb128 0x1e
	.byte	0x7
	.byte	0x4
	.long	0x35
	.byte	0x1
	.byte	0x8
	.byte	0xe
	.long	0xdd
	.uleb128 0xb
	.long	.LASF12
	.byte	0
	.uleb128 0xb
	.long	.LASF13
	.byte	0x1
	.uleb128 0xb
	.long	.LASF14
	.byte	0x2
	.uleb128 0xb
	.long	.LASF15
	.byte	0x3
	.uleb128 0xb
	.long	.LASF16
	.byte	0x4
	.byte	0
	.uleb128 0x15
	.long	.LASF18
	.byte	0x1
	.byte	0x8
	.byte	0x41
	.long	0xb0
	.uleb128 0xc
	.long	0x58
	.long	0xfe
	.uleb128 0xd
	.long	0x2e
	.byte	0x4
	.uleb128 0x13
	.long	0x2e
	.byte	0
	.uleb128 0x7
	.long	.LASF19
	.byte	0xb
	.byte	0x5
	.long	0xe9
	.uleb128 0x9
	.byte	0x3
	.quad	ival
	.uleb128 0xc
	.long	0x64
	.long	0x128
	.uleb128 0xd
	.long	0x2e
	.byte	0x4
	.uleb128 0x13
	.long	0x2e
	.byte	0
	.uleb128 0x7
	.long	.LASF20
	.byte	0xc
	.byte	0x6
	.long	0x113
	.uleb128 0x9
	.byte	0x3
	.quad	lval
	.uleb128 0xc
	.long	0x152
	.long	0x152
	.uleb128 0xd
	.long	0x2e
	.byte	0x4
	.uleb128 0x13
	.long	0x2e
	.byte	0
	.uleb128 0x3
	.byte	0x4
	.byte	0x4
	.long	.LASF21
	.uleb128 0x12
	.long	0x152
	.uleb128 0x7
	.long	.LASF22
	.byte	0xd
	.byte	0x7
	.long	0x13d
	.uleb128 0x9
	.byte	0x3
	.quad	fval
	.uleb128 0xc
	.long	0x188
	.long	0x188
	.uleb128 0xd
	.long	0x2e
	.byte	0x4
	.uleb128 0x13
	.long	0x2e
	.byte	0
	.uleb128 0x3
	.byte	0x8
	.byte	0x4
	.long	.LASF23
	.uleb128 0x12
	.long	0x188
	.uleb128 0x7
	.long	.LASF24
	.byte	0xe
	.byte	0x8
	.long	0x173
	.uleb128 0x9
	.byte	0x3
	.quad	dval
	.uleb128 0x7
	.long	.LASF25
	.byte	0x2f
	.byte	0x7
	.long	0xdd
	.uleb128 0x9
	.byte	0x3
	.quad	num_type
	.uleb128 0x7
	.long	.LASF26
	.byte	0x30
	.byte	0x7
	.long	0xdd
	.uleb128 0x9
	.byte	0x3
	.quad	den_type
	.uleb128 0x7
	.long	.LASF27
	.byte	0x31
	.byte	0x5
	.long	0x58
	.uleb128 0x9
	.byte	0x3
	.quad	use_cond
	.uleb128 0x1f
	.long	.LASF41
	.byte	0x4
	.value	0x192
	.byte	0x11
	.long	0x64
	.uleb128 0x16
	.long	.LASF28
	.byte	0x2
	.byte	0x5f
	.byte	0xc
	.long	0x58
	.long	0x211
	.uleb128 0xa
	.long	0x58
	.uleb128 0xa
	.long	0x211
	.uleb128 0x17
	.byte	0
	.uleb128 0x6
	.long	0x7c
	.uleb128 0x20
	.long	0x211
	.uleb128 0x16
	.long	.LASF29
	.byte	0x3
	.byte	0xa
	.byte	0x8
	.long	0x188
	.long	0x236
	.uleb128 0xa
	.long	0x8f
	.uleb128 0xa
	.long	0xab
	.byte	0
	.uleb128 0x21
	.long	.LASF30
	.byte	0x1
	.byte	0x90
	.byte	0x5
	.long	0x58
	.quad	.LFB31
	.quad	.LFE31-.LFB31
	.uleb128 0x1
	.byte	0x9c
	.long	0x312
	.uleb128 0x14
	.quad	.LVL97
	.long	0x948
	.uleb128 0x5
	.quad	.LVL98
	.long	0x312
	.long	0x291
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	itest
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	.LC10
	.byte	0
	.uleb128 0x5
	.quad	.LVL99
	.long	0x312
	.long	0x2bd
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	ltest
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	.LC11
	.byte	0
	.uleb128 0x5
	.quad	.LVL100
	.long	0x312
	.long	0x2e9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	ftest
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	.LC12
	.byte	0
	.uleb128 0x8
	.quad	.LVL101
	.long	0x312
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	dtest
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	.LC13
	.byte	0
	.byte	0
	.uleb128 0xe
	.long	.LASF31
	.byte	0x82
	.quad	.LFB30
	.quad	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0x5c6
	.uleb128 0x18
	.string	"tf"
	.byte	0x82
	.byte	0x1b
	.long	0x8f
	.long	.LLST35
	.long	.LVUS35
	.uleb128 0x9
	.long	.LASF32
	.byte	0x82
	.byte	0x25
	.long	0x70
	.long	.LLST36
	.long	.LVUS36
	.uleb128 0xf
	.long	0x9bc
	.quad	.LBI15
	.byte	.LVU213
	.quad	.LBB15
	.quad	.LBE15-.LBB15
	.byte	0x84
	.long	0x3aa
	.uleb128 0x10
	.long	0x9cd
	.long	.LLST37
	.long	.LVUS37
	.uleb128 0x8
	.quad	.LVL86
	.long	0x1f5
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
	.quad	.LC5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xf
	.long	0x9bc
	.quad	.LBI17
	.byte	.LVU218
	.quad	.LBB17
	.quad	.LBE17-.LBB17
	.byte	0x86
	.long	0x401
	.uleb128 0x10
	.long	0x9cd
	.long	.LLST38
	.long	.LVUS38
	.uleb128 0x8
	.quad	.LVL88
	.long	0x1f5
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
	.quad	.LC6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xf
	.long	0x9bc
	.quad	.LBI19
	.byte	.LVU223
	.quad	.LBB19
	.quad	.LBE19-.LBB19
	.byte	0x88
	.long	0x458
	.uleb128 0x10
	.long	0x9cd
	.long	.LLST39
	.long	.LVUS39
	.uleb128 0x8
	.quad	.LVL90
	.long	0x1f5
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
	.quad	.LC7
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xf
	.long	0x9bc
	.quad	.LBI21
	.byte	.LVU228
	.quad	.LBB21
	.quad	.LBE21-.LBB21
	.byte	0x8a
	.long	0x4af
	.uleb128 0x10
	.long	0x9cd
	.long	.LLST40
	.long	.LVUS40
	.uleb128 0x8
	.quad	.LVL92
	.long	0x1f5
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
	.quad	.LC8
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xf
	.long	0x9bc
	.quad	.LBI23
	.byte	.LVU233
	.quad	.LBB23
	.quad	.LBE23-.LBB23
	.byte	0x8c
	.long	0x506
	.uleb128 0x10
	.long	0x9cd
	.long	.LLST41
	.long	.LVUS41
	.uleb128 0x8
	.quad	.LVL94
	.long	0x1f5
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
	.quad	.LC9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x5
	.quad	.LVL85
	.long	0x5c6
	.long	0x52d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x30
	.byte	0
	.uleb128 0x5
	.quad	.LVL87
	.long	0x5c6
	.long	0x554
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x5
	.quad	.LVL89
	.long	0x5c6
	.long	0x57b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x5
	.quad	.LVL91
	.long	0x5c6
	.long	0x5a2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x32
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x8
	.quad	.LVL93
	.long	0x5c6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.byte	0
	.uleb128 0x22
	.string	"cpt"
	.byte	0x1
	.byte	0x7b
	.byte	0x8
	.long	0x188
	.quad	.LFB29
	.quad	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0x67f
	.uleb128 0x18
	.string	"tf"
	.byte	0x7b
	.byte	0x17
	.long	0x8f
	.long	.LLST30
	.long	.LVUS30
	.uleb128 0x9
	.long	.LASF25
	.byte	0x7b
	.byte	0x21
	.long	0xdd
	.long	.LLST31
	.long	.LVUS31
	.uleb128 0x9
	.long	.LASF26
	.byte	0x7b
	.byte	0x31
	.long	0xdd
	.long	.LLST32
	.long	.LVUS32
	.uleb128 0x9
	.long	.LASF27
	.byte	0x7b
	.byte	0x3f
	.long	0x58
	.long	.LLST33
	.long	.LVUS33
	.uleb128 0x11
	.long	.LASF34
	.byte	0x7d
	.byte	0x7
	.long	0x67f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.uleb128 0x2
	.string	"t"
	.byte	0x7e
	.byte	0xa
	.long	0x188
	.long	.LLST34
	.long	.LVUS34
	.uleb128 0x5
	.quad	.LVL80
	.long	0x21b
	.long	0x671
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.byte	0
	.uleb128 0x14
	.quad	.LVL82
	.long	0x9db
	.byte	0
	.uleb128 0xc
	.long	0x58
	.long	0x68f
	.uleb128 0xd
	.long	0x2e
	.byte	0x2
	.byte	0
	.uleb128 0xe
	.long	.LASF33
	.byte	0x69
	.quad	.LFB28
	.quad	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0x736
	.uleb128 0x19
	.long	.LASF37
	.byte	0x69
	.long	0xab
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x4
	.long	.LASF25
	.byte	0x6b
	.byte	0x9
	.long	0xdd
	.long	.LLST20
	.long	.LVUS20
	.uleb128 0x4
	.long	.LASF26
	.byte	0x6c
	.byte	0x9
	.long	0xdd
	.long	.LLST21
	.long	.LVUS21
	.uleb128 0x4
	.long	.LASF27
	.byte	0x6d
	.byte	0x7
	.long	0x58
	.long	.LLST22
	.long	.LVUS22
	.uleb128 0x2
	.string	"num"
	.byte	0x6e
	.byte	0xb
	.long	0x736
	.long	.LLST23
	.long	.LVUS23
	.uleb128 0x2
	.string	"den"
	.byte	0x6f
	.byte	0xb
	.long	0x736
	.long	.LLST24
	.long	.LVUS24
	.uleb128 0x11
	.long	.LASF35
	.byte	0x70
	.byte	0x13
	.long	0x18f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.uleb128 0x2
	.string	"i"
	.byte	0x71
	.byte	0x7
	.long	0x58
	.long	.LLST25
	.long	.LVUS25
	.byte	0
	.uleb128 0x6
	.long	0x188
	.uleb128 0xe
	.long	.LASF36
	.byte	0x57
	.quad	.LFB27
	.quad	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x7e2
	.uleb128 0x19
	.long	.LASF37
	.byte	0x57
	.long	0xab
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x4
	.long	.LASF25
	.byte	0x59
	.byte	0x9
	.long	0xdd
	.long	.LLST14
	.long	.LVUS14
	.uleb128 0x4
	.long	.LASF26
	.byte	0x5a
	.byte	0x9
	.long	0xdd
	.long	.LLST15
	.long	.LVUS15
	.uleb128 0x4
	.long	.LASF27
	.byte	0x5b
	.byte	0x7
	.long	0x58
	.long	.LLST16
	.long	.LVUS16
	.uleb128 0x2
	.string	"num"
	.byte	0x5c
	.byte	0xa
	.long	0x7e2
	.long	.LLST17
	.long	.LVUS17
	.uleb128 0x2
	.string	"den"
	.byte	0x5d
	.byte	0xa
	.long	0x7e2
	.long	.LLST18
	.long	.LVUS18
	.uleb128 0x11
	.long	.LASF35
	.byte	0x5e
	.byte	0x12
	.long	0x159
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x2
	.string	"i"
	.byte	0x5f
	.byte	0x7
	.long	0x58
	.long	.LLST19
	.long	.LVUS19
	.byte	0
	.uleb128 0x6
	.long	0x152
	.uleb128 0xe
	.long	.LASF38
	.byte	0x45
	.quad	.LFB26
	.quad	.LFE26-.LFB26
	.uleb128 0x1
	.byte	0x9c
	.long	0x895
	.uleb128 0x9
	.long	.LASF37
	.byte	0x45
	.byte	0x11
	.long	0xab
	.long	.LLST7
	.long	.LVUS7
	.uleb128 0x4
	.long	.LASF25
	.byte	0x47
	.byte	0x9
	.long	0xdd
	.long	.LLST8
	.long	.LVUS8
	.uleb128 0x4
	.long	.LASF26
	.byte	0x48
	.byte	0x9
	.long	0xdd
	.long	.LLST9
	.long	.LVUS9
	.uleb128 0x4
	.long	.LASF27
	.byte	0x49
	.byte	0x7
	.long	0x58
	.long	.LLST10
	.long	.LVUS10
	.uleb128 0x2
	.string	"num"
	.byte	0x4a
	.byte	0x9
	.long	0x895
	.long	.LLST11
	.long	.LVUS11
	.uleb128 0x2
	.string	"den"
	.byte	0x4b
	.byte	0x9
	.long	0x895
	.long	.LLST12
	.long	.LVUS12
	.uleb128 0x11
	.long	.LASF35
	.byte	0x4c
	.byte	0x11
	.long	0x6b
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.uleb128 0x2
	.string	"i"
	.byte	0x4d
	.byte	0x7
	.long	0x58
	.long	.LLST13
	.long	.LVUS13
	.byte	0
	.uleb128 0x6
	.long	0x64
	.uleb128 0xe
	.long	.LASF39
	.byte	0x33
	.quad	.LFB25
	.quad	.LFE25-.LFB25
	.uleb128 0x1
	.byte	0x9c
	.long	0x948
	.uleb128 0x9
	.long	.LASF37
	.byte	0x33
	.byte	0x11
	.long	0xab
	.long	.LLST0
	.long	.LVUS0
	.uleb128 0x4
	.long	.LASF25
	.byte	0x35
	.byte	0x9
	.long	0xdd
	.long	.LLST1
	.long	.LVUS1
	.uleb128 0x4
	.long	.LASF26
	.byte	0x36
	.byte	0x9
	.long	0xdd
	.long	.LLST2
	.long	.LVUS2
	.uleb128 0x4
	.long	.LASF27
	.byte	0x37
	.byte	0x7
	.long	0x58
	.long	.LLST3
	.long	.LVUS3
	.uleb128 0x2
	.string	"num"
	.byte	0x38
	.byte	0x8
	.long	0xab
	.long	.LLST4
	.long	.LVUS4
	.uleb128 0x2
	.string	"den"
	.byte	0x39
	.byte	0x8
	.long	0xab
	.long	.LLST5
	.long	.LVUS5
	.uleb128 0x11
	.long	.LASF35
	.byte	0x3a
	.byte	0x10
	.long	0x5f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x2
	.string	"i"
	.byte	0x3b
	.byte	0x7
	.long	0x58
	.long	.LLST6
	.long	.LVUS6
	.byte	0
	.uleb128 0x23
	.long	.LASF42
	.byte	0x1
	.byte	0x10
	.byte	0xd
	.quad	.LFB24
	.quad	.LFE24-.LFB24
	.uleb128 0x1
	.byte	0x9c
	.long	0x9bc
	.uleb128 0x2
	.string	"i"
	.byte	0x12
	.byte	0x7
	.long	0x58
	.long	.LLST26
	.long	.LVUS26
	.uleb128 0x2
	.string	"j"
	.byte	0x12
	.byte	0xa
	.long	0x58
	.long	.LLST27
	.long	.LVUS27
	.uleb128 0x24
	.long	.LLRL28
	.uleb128 0x2
	.string	"val"
	.byte	0x15
	.byte	0xb
	.long	0x58
	.long	.LLST29
	.long	.LVUS29
	.uleb128 0x14
	.quad	.LVL56
	.long	0x1e8
	.uleb128 0x14
	.quad	.LVL68
	.long	0x1e8
	.byte	0
	.byte	0
	.uleb128 0x25
	.long	.LASF43
	.byte	0x2
	.byte	0x6e
	.byte	0x1
	.long	0x58
	.byte	0x3
	.long	0x9db
	.uleb128 0x26
	.long	.LASF44
	.byte	0x2
	.byte	0x6e
	.byte	0x20
	.long	0x216
	.uleb128 0x17
	.byte	0
	.uleb128 0x27
	.long	.LASF45
	.long	.LASF45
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
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xe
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
	.uleb128 0x21
	.sleb128 3
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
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
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x21
	.sleb128 511
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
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
	.uleb128 0x16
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
	.uleb128 0x17
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x18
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
	.uleb128 0x19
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
	.uleb128 0x21
	.sleb128 17
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1a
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
	.uleb128 0x1b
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
	.uleb128 0x1c
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x2e
	.byte	0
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
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x21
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
	.uleb128 0x24
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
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
.LVUS35:
	.uleb128 0
	.uleb128 .LVU213
	.uleb128 .LVU213
	.uleb128 .LVU239
	.uleb128 .LVU239
	.uleb128 0
.LLST35:
	.byte	0x4
	.uleb128 .LVL83-.Ltext0
	.uleb128 .LVL85-1-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL85-1-.Ltext0
	.uleb128 .LVL96-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL96-.Ltext0
	.uleb128 .LFE30-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS36:
	.uleb128 0
	.uleb128 .LVU212
	.uleb128 .LVU212
	.uleb128 .LVU238
	.uleb128 .LVU238
	.uleb128 0
.LLST36:
	.byte	0x4
	.uleb128 .LVL83-.Ltext0
	.uleb128 .LVL84-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL84-.Ltext0
	.uleb128 .LVL95-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL95-.Ltext0
	.uleb128 .LFE30-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS37:
	.uleb128 .LVU213
	.uleb128 .LVU216
.LLST37:
	.byte	0x4
	.uleb128 .LVL85-.Ltext0
	.uleb128 .LVL86-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC5
	.byte	0x9f
	.byte	0
.LVUS38:
	.uleb128 .LVU218
	.uleb128 .LVU221
.LLST38:
	.byte	0x4
	.uleb128 .LVL87-.Ltext0
	.uleb128 .LVL88-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC6
	.byte	0x9f
	.byte	0
.LVUS39:
	.uleb128 .LVU223
	.uleb128 .LVU226
.LLST39:
	.byte	0x4
	.uleb128 .LVL89-.Ltext0
	.uleb128 .LVL90-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC7
	.byte	0x9f
	.byte	0
.LVUS40:
	.uleb128 .LVU228
	.uleb128 .LVU231
.LLST40:
	.byte	0x4
	.uleb128 .LVL91-.Ltext0
	.uleb128 .LVL92-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC8
	.byte	0x9f
	.byte	0
.LVUS41:
	.uleb128 .LVU233
	.uleb128 .LVU236
.LLST41:
	.byte	0x4
	.uleb128 .LVL93-.Ltext0
	.uleb128 .LVL94-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC9
	.byte	0x9f
	.byte	0
.LVUS30:
	.uleb128 0
	.uleb128 .LVU206
	.uleb128 .LVU206
	.uleb128 0
.LLST30:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS31:
	.uleb128 0
	.uleb128 .LVU205
	.uleb128 .LVU205
	.uleb128 .LVU206
	.uleb128 .LVU206
	.uleb128 0
.LLST31:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL79-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL79-.Ltext0
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS32:
	.uleb128 0
	.uleb128 .LVU206
	.uleb128 .LVU206
	.uleb128 0
.LLST32:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS33:
	.uleb128 0
	.uleb128 .LVU206
	.uleb128 .LVU206
	.uleb128 0
.LLST33:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS34:
	.uleb128 .LVU206
	.uleb128 .LVU208
.LLST34:
	.byte	0x4
	.uleb128 .LVL80-.Ltext0
	.uleb128 .LVL81-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS20:
	.uleb128 .LVU98
	.uleb128 0
.LLST20:
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
.LVUS21:
	.uleb128 .LVU99
	.uleb128 0
.LLST21:
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 4
	.byte	0
.LVUS22:
	.uleb128 .LVU100
	.uleb128 0
.LLST22:
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 8
	.byte	0
.LVUS23:
	.uleb128 .LVU102
	.uleb128 0
.LLST23:
	.byte	0x4
	.uleb128 .LVL43-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x1
	.byte	0x52
	.byte	0
.LVUS24:
	.uleb128 .LVU104
	.uleb128 0
.LLST24:
	.byte	0x4
	.uleb128 .LVL44-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS25:
	.uleb128 .LVU109
	.uleb128 .LVU111
	.uleb128 .LVU111
	.uleb128 .LVU112
	.uleb128 .LVU112
	.uleb128 .LVU113
	.uleb128 .LVU113
	.uleb128 .LVU117
	.uleb128 .LVU117
	.uleb128 .LVU118
	.uleb128 .LVU119
	.uleb128 .LVU123
	.uleb128 .LVU123
	.uleb128 .LVU124
	.uleb128 .LVU124
	.uleb128 0
.LLST25:
	.byte	0x4
	.uleb128 .LVL45-.Ltext0
	.uleb128 .LVL46-.Ltext0
	.uleb128 0x5
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL46-.Ltext0
	.uleb128 .LVL47-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LVL48-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -8
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL48-.Ltext0
	.uleb128 .LVL49-.Ltext0
	.uleb128 0x5
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -8
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LVL52-.Ltext0
	.uleb128 0x5
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL52-.Ltext0
	.uleb128 .LVL53-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL53-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -8
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS14:
	.uleb128 .LVU67
	.uleb128 0
.LLST14:
	.byte	0x4
	.uleb128 .LVL29-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
.LVUS15:
	.uleb128 .LVU68
	.uleb128 0
.LLST15:
	.byte	0x4
	.uleb128 .LVL29-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 4
	.byte	0
.LVUS16:
	.uleb128 .LVU69
	.uleb128 0
.LLST16:
	.byte	0x4
	.uleb128 .LVL29-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 8
	.byte	0
.LVUS17:
	.uleb128 .LVU71
	.uleb128 0
.LLST17:
	.byte	0x4
	.uleb128 .LVL30-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x1
	.byte	0x52
	.byte	0
.LVUS18:
	.uleb128 .LVU73
	.uleb128 0
.LLST18:
	.byte	0x4
	.uleb128 .LVL31-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS19:
	.uleb128 .LVU78
	.uleb128 .LVU80
	.uleb128 .LVU80
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 .LVU82
	.uleb128 .LVU82
	.uleb128 .LVU86
	.uleb128 .LVU86
	.uleb128 .LVU87
	.uleb128 .LVU88
	.uleb128 .LVU92
	.uleb128 .LVU92
	.uleb128 .LVU93
	.uleb128 .LVU93
	.uleb128 0
.LLST19:
	.byte	0x4
	.uleb128 .LVL32-.Ltext0
	.uleb128 .LVL33-.Ltext0
	.uleb128 0x5
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL33-.Ltext0
	.uleb128 .LVL34-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL34-.Ltext0
	.uleb128 .LVL35-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -4
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL35-.Ltext0
	.uleb128 .LVL36-.Ltext0
	.uleb128 0x5
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL37-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -4
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL38-.Ltext0
	.uleb128 .LVL39-.Ltext0
	.uleb128 0x5
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL39-.Ltext0
	.uleb128 .LVL40-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL40-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -4
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS7:
	.uleb128 0
	.uleb128 .LVU46
	.uleb128 .LVU46
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 0
.LLST7:
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL24-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS8:
	.uleb128 .LVU35
	.uleb128 .LVU46
	.uleb128 .LVU46
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 0
.LLST8:
	.byte	0x4
	.uleb128 .LVL15-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL24-.Ltext0
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
.LVUS9:
	.uleb128 .LVU36
	.uleb128 .LVU46
	.uleb128 .LVU46
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 0
.LLST9:
	.byte	0x4
	.uleb128 .LVL15-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 4
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL24-.Ltext0
	.uleb128 0x5
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x23
	.uleb128 0x4
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 4
	.byte	0
.LVUS10:
	.uleb128 .LVU37
	.uleb128 .LVU46
	.uleb128 .LVU46
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 0
.LLST10:
	.byte	0x4
	.uleb128 .LVL15-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 8
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL24-.Ltext0
	.uleb128 0x5
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x23
	.uleb128 0x8
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 8
	.byte	0
.LVUS11:
	.uleb128 .LVU39
	.uleb128 0
.LLST11:
	.byte	0x4
	.uleb128 .LVL16-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x1
	.byte	0x59
	.byte	0
.LVUS12:
	.uleb128 .LVU41
	.uleb128 0
.LLST12:
	.byte	0x4
	.uleb128 .LVL17-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS13:
	.uleb128 .LVU47
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU50
	.uleb128 .LVU50
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU55
	.uleb128 .LVU55
	.uleb128 .LVU56
	.uleb128 .LVU57
	.uleb128 .LVU61
	.uleb128 .LVU61
	.uleb128 .LVU62
	.uleb128 .LVU62
	.uleb128 0
.LLST13:
	.byte	0x4
	.uleb128 .LVL19-.Ltext0
	.uleb128 .LVL20-.Ltext0
	.uleb128 0x5
	.byte	0x72
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL20-.Ltext0
	.uleb128 .LVL21-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL21-.Ltext0
	.uleb128 .LVL22-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 -8
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.Ltext0
	.uleb128 .LVL23-.Ltext0
	.uleb128 0x5
	.byte	0x72
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL23-.Ltext0
	.uleb128 .LVL24-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 -8
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL25-.Ltext0
	.uleb128 .LVL26-.Ltext0
	.uleb128 0x5
	.byte	0x72
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.Ltext0
	.uleb128 .LVL27-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 0
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL27-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 -8
	.byte	0x33
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 0
.LLST0:
	.byte	0x4
	.uleb128 .LVL0-.Ltext0
	.uleb128 .LVL4-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL4-.Ltext0
	.uleb128 .LVL10-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS1:
	.uleb128 .LVU3
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 0
.LLST1:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL4-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL4-.Ltext0
	.uleb128 .LVL10-.Ltext0
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL10-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
.LVUS2:
	.uleb128 .LVU4
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 0
.LLST2:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL4-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 4
	.byte	0x4
	.uleb128 .LVL4-.Ltext0
	.uleb128 .LVL10-.Ltext0
	.uleb128 0x5
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x23
	.uleb128 0x4
	.byte	0x4
	.uleb128 .LVL10-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 4
	.byte	0
.LVUS3:
	.uleb128 .LVU5
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 0
.LLST3:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL4-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 8
	.byte	0x4
	.uleb128 .LVL4-.Ltext0
	.uleb128 .LVL10-.Ltext0
	.uleb128 0x5
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x23
	.uleb128 0x8
	.byte	0x4
	.uleb128 .LVL10-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x2
	.byte	0x75
	.sleb128 8
	.byte	0
.LVUS4:
	.uleb128 .LVU7
	.uleb128 0
.LLST4:
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x1
	.byte	0x59
	.byte	0
.LVUS5:
	.uleb128 .LVU9
	.uleb128 0
.LLST5:
	.byte	0x4
	.uleb128 .LVL3-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS6:
	.uleb128 .LVU15
	.uleb128 .LVU17
	.uleb128 .LVU17
	.uleb128 .LVU18
	.uleb128 .LVU18
	.uleb128 .LVU19
	.uleb128 .LVU19
	.uleb128 .LVU23
	.uleb128 .LVU23
	.uleb128 .LVU24
	.uleb128 .LVU25
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU30
	.uleb128 .LVU30
	.uleb128 0
.LLST6:
	.byte	0x4
	.uleb128 .LVL5-.Ltext0
	.uleb128 .LVL6-.Ltext0
	.uleb128 0x5
	.byte	0x72
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL6-.Ltext0
	.uleb128 .LVL7-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL7-.Ltext0
	.uleb128 .LVL8-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 -4
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.Ltext0
	.uleb128 .LVL9-.Ltext0
	.uleb128 0x5
	.byte	0x72
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL9-.Ltext0
	.uleb128 .LVL10-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 -4
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.Ltext0
	.uleb128 .LVL12-.Ltext0
	.uleb128 0x5
	.byte	0x72
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL12-.Ltext0
	.uleb128 .LVL13-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 0
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL13-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x7
	.byte	0x72
	.sleb128 -4
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS26:
	.uleb128 .LVU129
	.uleb128 .LVU131
	.uleb128 .LVU131
	.uleb128 .LVU150
	.uleb128 .LVU150
	.uleb128 .LVU151
	.uleb128 .LVU153
	.uleb128 .LVU156
	.uleb128 .LVU156
	.uleb128 .LVU157
	.uleb128 .LVU157
	.uleb128 .LVU197
.LLST26:
	.byte	0x4
	.uleb128 .LVL54-.Ltext0
	.uleb128 .LVL55-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL55-.Ltext0
	.uleb128 .LVL59-.Ltext0
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.byte	0x4
	.uleb128 .LVL59-.Ltext0
	.uleb128 .LVL60-.Ltext0
	.uleb128 0x8
	.byte	0x91
	.sleb128 -80
	.byte	0x94
	.byte	0x4
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL61-.Ltext0
	.uleb128 .LVL62-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL62-.Ltext0
	.uleb128 .LVL63-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL63-.Ltext0
	.uleb128 .LVL77-.Ltext0
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.byte	0
.LVUS27:
	.uleb128 .LVU131
	.uleb128 .LVU148
	.uleb128 .LVU148
	.uleb128 .LVU149
	.uleb128 .LVU153
	.uleb128 .LVU157
	.uleb128 .LVU157
	.uleb128 .LVU169
	.uleb128 .LVU169
	.uleb128 .LVU170
	.uleb128 .LVU172
	.uleb128 .LVU196
	.uleb128 .LVU196
	.uleb128 .LVU197
.LLST27:
	.byte	0x4
	.uleb128 .LVL55-.Ltext0
	.uleb128 .LVL59-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL59-.Ltext0
	.uleb128 .LVL59-.Ltext0
	.uleb128 0x2
	.byte	0x34
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL61-.Ltext0
	.uleb128 .LVL63-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL63-.Ltext0
	.uleb128 .LVL66-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL66-.Ltext0
	.uleb128 .LVL66-.Ltext0
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL67-.Ltext0
	.uleb128 .LVL76-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL76-.Ltext0
	.uleb128 .LVL77-.Ltext0
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS29:
	.uleb128 .LVU131
	.uleb128 .LVU135
	.uleb128 .LVU135
	.uleb128 .LVU137
	.uleb128 .LVU137
	.uleb128 .LVU138
	.uleb128 .LVU157
	.uleb128 .LVU159
	.uleb128 .LVU159
	.uleb128 .LVU161
	.uleb128 .LVU172
	.uleb128 .LVU176
	.uleb128 .LVU176
	.uleb128 .LVU178
	.uleb128 .LVU178
	.uleb128 .LVU179
	.uleb128 .LVU179
	.uleb128 .LVU185
	.uleb128 .LVU185
	.uleb128 .LVU187
	.uleb128 .LVU187
	.uleb128 .LVU189
	.uleb128 .LVU189
	.uleb128 .LVU190
.LLST29:
	.byte	0x4
	.uleb128 .LVL55-.Ltext0
	.uleb128 .LVL56-1-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL56-1-.Ltext0
	.uleb128 .LVL57-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL57-.Ltext0
	.uleb128 .LVL58-.Ltext0
	.uleb128 0x4
	.byte	0x70
	.sleb128 0
	.byte	0x1f
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL63-.Ltext0
	.uleb128 .LVL64-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL64-.Ltext0
	.uleb128 .LVL65-.Ltext0
	.uleb128 0x4
	.byte	0x70
	.sleb128 0
	.byte	0x1f
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL67-.Ltext0
	.uleb128 .LVL69-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL69-.Ltext0
	.uleb128 .LVL70-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL70-.Ltext0
	.uleb128 .LVL71-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL71-.Ltext0
	.uleb128 .LVL72-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL72-.Ltext0
	.uleb128 .LVL73-.Ltext0
	.uleb128 0x4
	.byte	0x71
	.sleb128 0
	.byte	0x1f
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL73-.Ltext0
	.uleb128 .LVL74-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL74-.Ltext0
	.uleb128 .LVL75-.Ltext0
	.uleb128 0x13
	.byte	0x71
	.sleb128 0
	.byte	0x1f
	.byte	0x71
	.sleb128 0
	.byte	0x71
	.sleb128 0
	.byte	0x1f
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x30
	.byte	0x2a
	.byte	0x28
	.value	0x1
	.byte	0x16
	.byte	0x13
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
.LLRL28:
	.byte	0x4
	.uleb128 .LBB12-.Ltext0
	.uleb128 .LBE12-.Ltext0
	.byte	0x4
	.uleb128 .LBB13-.Ltext0
	.uleb128 .LBE13-.Ltext0
	.byte	0x4
	.uleb128 .LBB14-.Ltext0
	.uleb128 .LBE14-.Ltext0
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF27:
	.string	"use_cond"
.LASF44:
	.string	"__fmt"
.LASF22:
	.string	"fval"
.LASF29:
	.string	"fcyc"
.LASF21:
	.string	"float"
.LASF25:
	.string	"num_type"
.LASF40:
	.string	"GNU C17 11.3.0 -msse4 -mfpmath=sse -m64 -mtune=generic -march=x86-64 -g -O1 -fno-inline -fno-optimize-sibling-calls -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection"
.LASF42:
	.string	"init"
.LASF12:
	.string	"NEG_VAL"
.LASF16:
	.string	"SINK_VAL"
.LASF41:
	.string	"random"
.LASF28:
	.string	"__printf_chk"
.LASF31:
	.string	"run_tests"
.LASF35:
	.string	"sink"
.LASF15:
	.string	"RMIX_VAL"
.LASF4:
	.string	"unsigned char"
.LASF20:
	.string	"lval"
.LASF2:
	.string	"long unsigned int"
.LASF5:
	.string	"short unsigned int"
.LASF36:
	.string	"ftest"
.LASF45:
	.string	"__stack_chk_fail"
.LASF34:
	.string	"params"
.LASF23:
	.string	"double"
.LASF38:
	.string	"ltest"
.LASF37:
	.string	"argspec"
.LASF14:
	.string	"AMIX_VAL"
.LASF17:
	.string	"test_funct"
.LASF33:
	.string	"dtest"
.LASF30:
	.string	"main"
.LASF3:
	.string	"unsigned int"
.LASF32:
	.string	"descr"
.LASF18:
	.string	"val_t"
.LASF11:
	.string	"long long unsigned int"
.LASF24:
	.string	"dval"
.LASF19:
	.string	"ival"
.LASF10:
	.string	"long long int"
.LASF39:
	.string	"itest"
.LASF9:
	.string	"char"
.LASF43:
	.string	"printf"
.LASF7:
	.string	"short int"
.LASF8:
	.string	"long int"
.LASF13:
	.string	"POS_VAL"
.LASF6:
	.string	"signed char"
.LASF26:
	.string	"den_type"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/inline/cex/code/code-all/opt"
.LASF0:
	.string	"div.c"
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
