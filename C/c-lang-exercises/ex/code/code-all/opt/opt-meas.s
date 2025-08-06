	.file	"opt-meas.c"
	.text
.Ltext0:
	.file 0 "/home/inline/cex/code/code-all/opt" "opt-meas.c"
	.globl	aprod
	.type	aprod, @function
aprod:
.LVL0:
.LFB24:
	.file 1 "opt-meas.c"
	.loc 1 12 1 view -0
	.cfi_startproc
	.loc 1 12 1 is_stmt 0 view .LVU1
	endbr64
	.loc 1 13 5 is_stmt 1 view .LVU2
	.loc 1 14 5 view .LVU3
	.loc 1 15 5 view .LVU4
.LVL1:
	.loc 1 16 5 view .LVU5
	.loc 1 16 19 view .LVU6
	.loc 1 16 22 is_stmt 0 view .LVU7
	leal	-2(%rsi), %ecx
	.loc 1 16 19 view .LVU8
	testl	%ecx, %ecx
	jle	.L6
	movq	%rdi, %rax
	.loc 1 15 12 view .LVU9
	movsd	.LC0(%rip), %xmm0
	.loc 1 16 12 view .LVU10
	movl	$0, %edx
.LVL2:
.L3:
	.loc 1 17 2 is_stmt 1 discriminator 3 view .LVU11
	.loc 1 17 12 discriminator 3 view .LVU12
	.loc 1 17 24 discriminator 3 view .LVU13
	.loc 1 18 2 discriminator 3 view .LVU14
	.loc 1 18 8 is_stmt 0 discriminator 3 view .LVU15
	mulsd	(%rax), %xmm0
.LVL3:
	.loc 1 18 12 discriminator 3 view .LVU16
	mulsd	8(%rax), %xmm0
	.loc 1 18 4 discriminator 3 view .LVU17
	mulsd	16(%rax), %xmm0
.LVL4:
	.loc 1 16 27 is_stmt 1 discriminator 3 view .LVU18
	addl	$3, %edx
.LVL5:
	.loc 1 16 19 discriminator 3 view .LVU19
	addq	$24, %rax
.LVL6:
	.loc 1 16 19 is_stmt 0 discriminator 3 view .LVU20
	cmpl	%ecx, %edx
	jl	.L3
.LVL7:
.L2:
	.loc 1 20 14 is_stmt 1 view .LVU21
	cmpl	%edx, %esi
	jle	.L1
	movslq	%edx, %rdx
.LVL8:
.L5:
	.loc 1 21 2 discriminator 2 view .LVU22
	.loc 1 21 4 is_stmt 0 discriminator 2 view .LVU23
	mulsd	(%rdi,%rdx,8), %xmm0
.LVL9:
	.loc 1 20 20 is_stmt 1 discriminator 2 view .LVU24
	.loc 1 20 14 discriminator 2 view .LVU25
	addq	$1, %rdx
.LVL10:
	.loc 1 20 14 is_stmt 0 discriminator 2 view .LVU26
	cmpl	%edx, %esi
	jg	.L5
.L1:
	.loc 1 23 1 view .LVU27
	ret
.LVL11:
.L6:
	.loc 1 15 12 view .LVU28
	movsd	.LC0(%rip), %xmm0
	.loc 1 16 12 view .LVU29
	movl	$0, %edx
	jmp	.L2
	.cfi_endproc
.LFE24:
	.size	aprod, .-aprod
	.globl	aprod1
	.type	aprod1, @function
aprod1:
.LVL12:
.LFB25:
	.loc 1 27 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 27 1 is_stmt 0 view .LVU31
	endbr64
	.loc 1 28 5 is_stmt 1 view .LVU32
	.loc 1 29 5 view .LVU33
	.loc 1 30 5 view .LVU34
.LVL13:
	.loc 1 31 5 view .LVU35
	.loc 1 31 19 view .LVU36
	testl	%esi, %esi
	jle	.L12
	movl	$0, %eax
	.loc 1 30 12 is_stmt 0 view .LVU37
	movsd	.LC0(%rip), %xmm0
.LVL14:
.L11:
	.loc 1 32 2 is_stmt 1 discriminator 3 view .LVU38
	.loc 1 32 12 discriminator 3 view .LVU39
	.loc 1 32 24 discriminator 3 view .LVU40
	.loc 1 34 2 discriminator 3 view .LVU41
	.loc 1 34 10 is_stmt 0 discriminator 3 view .LVU42
	mulsd	(%rdi,%rax,8), %xmm0
.LVL15:
	.loc 1 34 15 discriminator 3 view .LVU43
	mulsd	8(%rdi,%rax,8), %xmm0
	.loc 1 34 4 discriminator 3 view .LVU44
	mulsd	16(%rdi,%rax,8), %xmm0
.LVL16:
	.loc 1 31 25 is_stmt 1 discriminator 3 view .LVU45
	.loc 1 31 19 discriminator 3 view .LVU46
	addq	$3, %rax
.LVL17:
	.loc 1 31 19 is_stmt 0 discriminator 3 view .LVU47
	cmpl	%eax, %esi
	jg	.L11
	ret
.LVL18:
.L12:
	.loc 1 30 12 view .LVU48
	movsd	.LC0(%rip), %xmm0
.LVL19:
	.loc 1 37 14 is_stmt 1 view .LVU49
	.loc 1 39 5 view .LVU50
	.loc 1 40 1 is_stmt 0 view .LVU51
	ret
	.cfi_endproc
.LFE25:
	.size	aprod1, .-aprod1
	.globl	t1
	.type	t1, @function
t1:
.LVL20:
.LFB30:
	.loc 1 112 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 112 1 is_stmt 0 view .LVU53
	endbr64
	movl	%edi, %esi
	.loc 1 113 5 is_stmt 1 view .LVU54
	.loc 1 113 12 is_stmt 0 view .LVU55
	leaq	a(%rip), %rdi
.LVL21:
	.loc 1 113 12 view .LVU56
	call	aprod1
.LVL22:
	.loc 1 113 10 view .LVU57
	movsd	%xmm0, sink(%rip)
	.loc 1 114 1 view .LVU58
	ret
	.cfi_endproc
.LFE30:
	.size	t1, .-t1
	.globl	aprod2
	.type	aprod2, @function
aprod2:
.LVL23:
.LFB26:
	.loc 1 43 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 43 1 is_stmt 0 view .LVU60
	endbr64
	.loc 1 44 5 is_stmt 1 view .LVU61
	.loc 1 45 5 view .LVU62
	.loc 1 46 5 view .LVU63
.LVL24:
	.loc 1 47 5 view .LVU64
	.loc 1 47 19 view .LVU65
	testl	%esi, %esi
	jle	.L18
	movl	$0, %eax
	.loc 1 46 12 is_stmt 0 view .LVU66
	movsd	.LC0(%rip), %xmm0
.LVL25:
.L17:
	.loc 1 48 2 is_stmt 1 discriminator 3 view .LVU67
	.loc 1 48 12 discriminator 3 view .LVU68
	.loc 1 48 24 discriminator 3 view .LVU69
	.loc 1 50 2 discriminator 3 view .LVU70
	.loc 1 50 14 is_stmt 0 discriminator 3 view .LVU71
	movsd	(%rdi,%rax,8), %xmm1
	mulsd	8(%rdi,%rax,8), %xmm1
	.loc 1 50 9 discriminator 3 view .LVU72
	mulsd	%xmm1, %xmm0
.LVL26:
	.loc 1 50 4 discriminator 3 view .LVU73
	mulsd	16(%rdi,%rax,8), %xmm0
.LVL27:
	.loc 1 47 25 is_stmt 1 discriminator 3 view .LVU74
	.loc 1 47 19 discriminator 3 view .LVU75
	addq	$3, %rax
.LVL28:
	.loc 1 47 19 is_stmt 0 discriminator 3 view .LVU76
	cmpl	%eax, %esi
	jg	.L17
	ret
.LVL29:
.L18:
	.loc 1 46 12 view .LVU77
	movsd	.LC0(%rip), %xmm0
.LVL30:
	.loc 1 53 14 is_stmt 1 view .LVU78
	.loc 1 55 5 view .LVU79
	.loc 1 56 1 is_stmt 0 view .LVU80
	ret
	.cfi_endproc
.LFE26:
	.size	aprod2, .-aprod2
	.globl	t2
	.type	t2, @function
t2:
.LVL31:
.LFB31:
	.loc 1 117 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 117 1 is_stmt 0 view .LVU82
	endbr64
	movl	%edi, %esi
	.loc 1 118 5 is_stmt 1 view .LVU83
	.loc 1 118 12 is_stmt 0 view .LVU84
	leaq	a(%rip), %rdi
.LVL32:
	.loc 1 118 12 view .LVU85
	call	aprod2
.LVL33:
	.loc 1 118 10 view .LVU86
	movsd	%xmm0, sink(%rip)
	.loc 1 119 1 view .LVU87
	ret
	.cfi_endproc
.LFE31:
	.size	t2, .-t2
	.globl	aprod3
	.type	aprod3, @function
aprod3:
.LVL34:
.LFB27:
	.loc 1 59 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 59 1 is_stmt 0 view .LVU89
	endbr64
	.loc 1 60 5 is_stmt 1 view .LVU90
	.loc 1 61 5 view .LVU91
	.loc 1 62 5 view .LVU92
.LVL35:
	.loc 1 63 5 view .LVU93
	.loc 1 63 19 view .LVU94
	testl	%esi, %esi
	jle	.L24
	movl	$0, %eax
	.loc 1 62 12 is_stmt 0 view .LVU95
	movsd	.LC0(%rip), %xmm1
.LVL36:
.L23:
	.loc 1 64 2 is_stmt 1 discriminator 3 view .LVU96
	.loc 1 64 12 discriminator 3 view .LVU97
	.loc 1 64 24 discriminator 3 view .LVU98
	.loc 1 66 2 discriminator 3 view .LVU99
	.loc 1 66 14 is_stmt 0 discriminator 3 view .LVU100
	movsd	(%rdi,%rax,8), %xmm0
	mulsd	8(%rdi,%rax,8), %xmm0
	.loc 1 66 19 discriminator 3 view .LVU101
	mulsd	16(%rdi,%rax,8), %xmm0
	.loc 1 66 4 discriminator 3 view .LVU102
	mulsd	%xmm0, %xmm1
.LVL37:
	.loc 1 63 25 is_stmt 1 discriminator 3 view .LVU103
	.loc 1 63 19 discriminator 3 view .LVU104
	addq	$3, %rax
.LVL38:
	.loc 1 63 19 is_stmt 0 discriminator 3 view .LVU105
	cmpl	%eax, %esi
	jg	.L23
.LVL39:
.L21:
	.loc 1 72 1 view .LVU106
	movapd	%xmm1, %xmm0
	ret
.LVL40:
.L24:
	.loc 1 62 12 view .LVU107
	movsd	.LC0(%rip), %xmm1
.LVL41:
	.loc 1 69 14 is_stmt 1 view .LVU108
	.loc 1 71 5 view .LVU109
	.loc 1 71 12 is_stmt 0 view .LVU110
	jmp	.L21
	.cfi_endproc
.LFE27:
	.size	aprod3, .-aprod3
	.globl	t3
	.type	t3, @function
t3:
.LVL42:
.LFB32:
	.loc 1 122 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 122 1 is_stmt 0 view .LVU112
	endbr64
	movl	%edi, %esi
	.loc 1 123 5 is_stmt 1 view .LVU113
	.loc 1 123 12 is_stmt 0 view .LVU114
	leaq	a(%rip), %rdi
.LVL43:
	.loc 1 123 12 view .LVU115
	call	aprod3
.LVL44:
	.loc 1 123 10 view .LVU116
	movsd	%xmm0, sink(%rip)
	.loc 1 124 1 view .LVU117
	ret
	.cfi_endproc
.LFE32:
	.size	t3, .-t3
	.globl	aprod4
	.type	aprod4, @function
aprod4:
.LVL45:
.LFB28:
	.loc 1 75 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 75 1 is_stmt 0 view .LVU119
	endbr64
	.loc 1 76 5 is_stmt 1 view .LVU120
	.loc 1 77 5 view .LVU121
	.loc 1 78 5 view .LVU122
.LVL46:
	.loc 1 79 5 view .LVU123
	.loc 1 79 19 view .LVU124
	testl	%esi, %esi
	jle	.L30
	movl	$0, %eax
	.loc 1 78 12 is_stmt 0 view .LVU125
	movsd	.LC0(%rip), %xmm1
.LVL47:
.L29:
	.loc 1 80 2 is_stmt 1 discriminator 3 view .LVU126
	.loc 1 80 12 discriminator 3 view .LVU127
	.loc 1 80 24 discriminator 3 view .LVU128
	.loc 1 82 2 discriminator 3 view .LVU129
	.loc 1 82 18 is_stmt 0 discriminator 3 view .LVU130
	movsd	8(%rdi,%rax,8), %xmm0
	mulsd	16(%rdi,%rax,8), %xmm0
	.loc 1 82 13 discriminator 3 view .LVU131
	mulsd	(%rdi,%rax,8), %xmm0
	.loc 1 82 4 discriminator 3 view .LVU132
	mulsd	%xmm0, %xmm1
.LVL48:
	.loc 1 79 25 is_stmt 1 discriminator 3 view .LVU133
	.loc 1 79 19 discriminator 3 view .LVU134
	addq	$3, %rax
.LVL49:
	.loc 1 79 19 is_stmt 0 discriminator 3 view .LVU135
	cmpl	%eax, %esi
	jg	.L29
.LVL50:
.L27:
	.loc 1 88 1 view .LVU136
	movapd	%xmm1, %xmm0
	ret
.LVL51:
.L30:
	.loc 1 78 12 view .LVU137
	movsd	.LC0(%rip), %xmm1
.LVL52:
	.loc 1 85 14 is_stmt 1 view .LVU138
	.loc 1 87 5 view .LVU139
	.loc 1 87 12 is_stmt 0 view .LVU140
	jmp	.L27
	.cfi_endproc
.LFE28:
	.size	aprod4, .-aprod4
	.globl	t4
	.type	t4, @function
t4:
.LVL53:
.LFB33:
	.loc 1 127 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 127 1 is_stmt 0 view .LVU142
	endbr64
	movl	%edi, %esi
	.loc 1 128 5 is_stmt 1 view .LVU143
	.loc 1 128 12 is_stmt 0 view .LVU144
	leaq	a(%rip), %rdi
.LVL54:
	.loc 1 128 12 view .LVU145
	call	aprod4
.LVL55:
	.loc 1 128 10 view .LVU146
	movsd	%xmm0, sink(%rip)
	.loc 1 129 1 view .LVU147
	ret
	.cfi_endproc
.LFE33:
	.size	t4, .-t4
	.globl	aprod5
	.type	aprod5, @function
aprod5:
.LVL56:
.LFB29:
	.loc 1 91 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 91 1 is_stmt 0 view .LVU149
	endbr64
	.loc 1 92 5 is_stmt 1 view .LVU150
	.loc 1 93 5 view .LVU151
	.loc 1 94 5 view .LVU152
.LVL57:
	.loc 1 95 5 view .LVU153
	.loc 1 95 19 view .LVU154
	testl	%esi, %esi
	jle	.L36
	movl	$0, %eax
	.loc 1 94 12 is_stmt 0 view .LVU155
	movsd	.LC0(%rip), %xmm0
.LVL58:
.L35:
	.loc 1 96 2 is_stmt 1 discriminator 3 view .LVU156
	.loc 1 96 12 discriminator 3 view .LVU157
	.loc 1 96 24 discriminator 3 view .LVU158
	.loc 1 98 2 discriminator 3 view .LVU159
	.loc 1 98 9 is_stmt 0 discriminator 3 view .LVU160
	mulsd	(%rdi,%rax,8), %xmm0
.LVL59:
	.loc 1 98 19 discriminator 3 view .LVU161
	movsd	8(%rdi,%rax,8), %xmm1
	mulsd	16(%rdi,%rax,8), %xmm1
	.loc 1 98 4 discriminator 3 view .LVU162
	mulsd	%xmm1, %xmm0
.LVL60:
	.loc 1 95 25 is_stmt 1 discriminator 3 view .LVU163
	.loc 1 95 19 discriminator 3 view .LVU164
	addq	$3, %rax
.LVL61:
	.loc 1 95 19 is_stmt 0 discriminator 3 view .LVU165
	cmpl	%eax, %esi
	jg	.L35
	ret
.LVL62:
.L36:
	.loc 1 94 12 view .LVU166
	movsd	.LC0(%rip), %xmm0
.LVL63:
	.loc 1 101 14 is_stmt 1 view .LVU167
	.loc 1 103 5 view .LVU168
	.loc 1 104 1 is_stmt 0 view .LVU169
	ret
	.cfi_endproc
.LFE29:
	.size	aprod5, .-aprod5
	.globl	t5
	.type	t5, @function
t5:
.LVL64:
.LFB34:
	.loc 1 132 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 132 1 is_stmt 0 view .LVU171
	endbr64
	movl	%edi, %esi
	.loc 1 133 5 is_stmt 1 view .LVU172
	.loc 1 133 12 is_stmt 0 view .LVU173
	leaq	a(%rip), %rdi
.LVL65:
	.loc 1 133 12 view .LVU174
	call	aprod5
.LVL66:
	.loc 1 133 10 view .LVU175
	movsd	%xmm0, sink(%rip)
	.loc 1 134 1 view .LVU176
	ret
	.cfi_endproc
.LFE34:
	.size	t5, .-t5
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"A1 CPE = %.2f\n"
.LC2:
	.string	"A2 CPE = %.2f\n"
.LC3:
	.string	"A3 CPE = %.2f\n"
.LC4:
	.string	"A4 CPE = %.2f\n"
.LC5:
	.string	"A5 CPE = %.2f\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB35:
	.loc 1 136 12 is_stmt 1 view -0
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	.loc 1 137 5 view .LVU178
	movl	$1024, %esi
	leaq	t1(%rip), %rdi
	call	find_cpe@PLT
.LVL67:
.LBB12:
.LBI12:
	.file 2 "/usr/include/x86_64-linux-gnu/bits/stdio2.h"
	.loc 2 110 1 view .LVU179
.LBB13:
	.loc 2 112 3 view .LVU180
	.loc 2 112 10 is_stmt 0 view .LVU181
	leaq	.LC1(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL68:
	.loc 2 112 10 view .LVU182
.LBE13:
.LBE12:
	.loc 1 138 5 is_stmt 1 view .LVU183
	movl	$1024, %esi
	leaq	t2(%rip), %rdi
	call	find_cpe@PLT
.LVL69:
.LBB14:
.LBI14:
	.loc 2 110 1 view .LVU184
.LBB15:
	.loc 2 112 3 view .LVU185
	.loc 2 112 10 is_stmt 0 view .LVU186
	leaq	.LC2(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL70:
	.loc 2 112 10 view .LVU187
.LBE15:
.LBE14:
	.loc 1 139 5 is_stmt 1 view .LVU188
	movl	$1024, %esi
	leaq	t3(%rip), %rdi
	call	find_cpe@PLT
.LVL71:
.LBB16:
.LBI16:
	.loc 2 110 1 view .LVU189
.LBB17:
	.loc 2 112 3 view .LVU190
	.loc 2 112 10 is_stmt 0 view .LVU191
	leaq	.LC3(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL72:
	.loc 2 112 10 view .LVU192
.LBE17:
.LBE16:
	.loc 1 140 5 is_stmt 1 view .LVU193
	movl	$1024, %esi
	leaq	t4(%rip), %rdi
	call	find_cpe@PLT
.LVL73:
.LBB18:
.LBI18:
	.loc 2 110 1 view .LVU194
.LBB19:
	.loc 2 112 3 view .LVU195
	.loc 2 112 10 is_stmt 0 view .LVU196
	leaq	.LC4(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL74:
	.loc 2 112 10 view .LVU197
.LBE19:
.LBE18:
	.loc 1 141 5 is_stmt 1 view .LVU198
	movl	$1024, %esi
	leaq	t5(%rip), %rdi
	call	find_cpe@PLT
.LVL75:
.LBB20:
.LBI20:
	.loc 2 110 1 view .LVU199
.LBB21:
	.loc 2 112 3 view .LVU200
	.loc 2 112 10 is_stmt 0 view .LVU201
	leaq	.LC5(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL76:
	.loc 2 112 10 view .LVU202
.LBE21:
.LBE20:
	.loc 1 142 5 is_stmt 1 view .LVU203
	.loc 1 143 1 is_stmt 0 view .LVU204
	movl	$0, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE35:
	.size	main, .-main
	.globl	a
	.bss
	.align 32
	.type	a, @object
	.size	a, 8192
a:
	.zero	8192
	.globl	sink
	.align 8
	.type	sink, @object
	.size	sink, 8
sink:
	.zero	8
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1072693248
	.text
.Letext0:
	.file 3 "../include/cpe.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x881
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x10
	.long	.LASF24
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.long	.LASF2
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.long	.LASF3
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.long	.LASF4
	.uleb128 0x4
	.byte	0x2
	.byte	0x7
	.long	.LASF5
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.long	.LASF6
	.uleb128 0x4
	.byte	0x2
	.byte	0x5
	.long	.LASF7
	.uleb128 0x11
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x4
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.long	.LASF9
	.uleb128 0x12
	.long	0x66
	.uleb128 0x4
	.byte	0x8
	.byte	0x5
	.long	.LASF10
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.long	.LASF11
	.uleb128 0x13
	.long	.LASF25
	.byte	0x3
	.byte	0x4
	.byte	0x10
	.long	0x8c
	.uleb128 0xd
	.long	0x91
	.uleb128 0x14
	.long	0x9c
	.uleb128 0x7
	.long	0x58
	.byte	0
	.uleb128 0x15
	.long	.LASF13
	.byte	0x1
	.byte	0x6a
	.byte	0x11
	.long	0xb9
	.uleb128 0x9
	.byte	0x3
	.quad	sink
	.uleb128 0x4
	.byte	0x8
	.byte	0x4
	.long	.LASF12
	.uleb128 0x16
	.long	0xb2
	.uleb128 0x17
	.long	0xb2
	.long	0xcf
	.uleb128 0x18
	.long	0x2e
	.value	0x3ff
	.byte	0
	.uleb128 0x19
	.string	"a"
	.byte	0x1
	.byte	0x6d
	.byte	0x8
	.long	0xbe
	.uleb128 0x9
	.byte	0x3
	.quad	a
	.uleb128 0xe
	.long	.LASF14
	.byte	0x2
	.byte	0x5f
	.byte	0xc
	.long	0x58
	.long	0xff
	.uleb128 0x7
	.long	0x58
	.uleb128 0x7
	.long	0xff
	.uleb128 0xf
	.byte	0
	.uleb128 0xd
	.long	0x6d
	.uleb128 0x1a
	.long	0xff
	.uleb128 0xe
	.long	.LASF15
	.byte	0x3
	.byte	0x11
	.byte	0x8
	.long	0xb2
	.long	0x124
	.uleb128 0x7
	.long	0x80
	.uleb128 0x7
	.long	0x58
	.byte	0
	.uleb128 0x1b
	.long	.LASF16
	.byte	0x1
	.byte	0x88
	.byte	0x5
	.long	0x58
	.quad	.LFB35
	.quad	.LFE35-.LFB35
	.uleb128 0x1
	.byte	0x9c
	.long	0x396
	.uleb128 0x8
	.long	0x869
	.quad	.LBI12
	.byte	.LVU179
	.quad	.LBB12
	.quad	.LBE12-.LBB12
	.byte	0x89
	.long	0x197
	.uleb128 0x9
	.long	0x876
	.long	.LLST35
	.long	.LVUS35
	.uleb128 0x5
	.quad	.LVL68
	.long	0xe3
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
	.quad	.LC1
	.byte	0
	.byte	0
	.uleb128 0x8
	.long	0x869
	.quad	.LBI14
	.byte	.LVU184
	.quad	.LBB14
	.quad	.LBE14-.LBB14
	.byte	0x8a
	.long	0x1e8
	.uleb128 0x9
	.long	0x876
	.long	.LLST36
	.long	.LVUS36
	.uleb128 0x5
	.quad	.LVL70
	.long	0xe3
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
	.quad	.LC2
	.byte	0
	.byte	0
	.uleb128 0x8
	.long	0x869
	.quad	.LBI16
	.byte	.LVU189
	.quad	.LBB16
	.quad	.LBE16-.LBB16
	.byte	0x8b
	.long	0x239
	.uleb128 0x9
	.long	0x876
	.long	.LLST37
	.long	.LVUS37
	.uleb128 0x5
	.quad	.LVL72
	.long	0xe3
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
	.quad	.LC3
	.byte	0
	.byte	0
	.uleb128 0x8
	.long	0x869
	.quad	.LBI18
	.byte	.LVU194
	.quad	.LBB18
	.quad	.LBE18-.LBB18
	.byte	0x8c
	.long	0x28a
	.uleb128 0x9
	.long	0x876
	.long	.LLST38
	.long	.LVUS38
	.uleb128 0x5
	.quad	.LVL74
	.long	0xe3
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
	.uleb128 0x8
	.long	0x869
	.quad	.LBI20
	.byte	.LVU199
	.quad	.LBB20
	.quad	.LBE20-.LBB20
	.byte	0x8d
	.long	0x2db
	.uleb128 0x9
	.long	0x876
	.long	.LLST39
	.long	.LVUS39
	.uleb128 0x5
	.quad	.LVL76
	.long	0xe3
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
	.byte	0
	.byte	0
	.uleb128 0xc
	.quad	.LVL67
	.long	0x109
	.long	0x301
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	t1
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.uleb128 0xc
	.quad	.LVL69
	.long	0x109
	.long	0x327
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	t2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.uleb128 0xc
	.quad	.LVL71
	.long	0x109
	.long	0x34d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	t3
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.uleb128 0xc
	.quad	.LVL73
	.long	0x109
	.long	0x373
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	t4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.uleb128 0x5
	.quad	.LVL75
	.long	0x109
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	t5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.byte	0
	.uleb128 0xa
	.string	"t5"
	.byte	0x83
	.quad	.LFB34
	.quad	.LFE34-.LFB34
	.uleb128 0x1
	.byte	0x9c
	.long	0x3e4
	.uleb128 0xb
	.string	"n"
	.byte	0x83
	.long	0x58
	.long	.LLST34
	.long	.LVUS34
	.uleb128 0x5
	.quad	.LVL66
	.long	0x51c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0xa
	.string	"t4"
	.byte	0x7e
	.quad	.LFB33
	.quad	.LFE33-.LFB33
	.uleb128 0x1
	.byte	0x9c
	.long	0x432
	.uleb128 0xb
	.string	"n"
	.byte	0x7e
	.long	0x58
	.long	.LLST28
	.long	.LVUS28
	.uleb128 0x5
	.quad	.LVL55
	.long	0x5ad
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0xa
	.string	"t3"
	.byte	0x79
	.quad	.LFB32
	.quad	.LFE32-.LFB32
	.uleb128 0x1
	.byte	0x9c
	.long	0x480
	.uleb128 0xb
	.string	"n"
	.byte	0x79
	.long	0x58
	.long	.LLST22
	.long	.LVUS22
	.uleb128 0x5
	.quad	.LVL44
	.long	0x639
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0xa
	.string	"t2"
	.byte	0x74
	.quad	.LFB31
	.quad	.LFE31-.LFB31
	.uleb128 0x1
	.byte	0x9c
	.long	0x4ce
	.uleb128 0xb
	.string	"n"
	.byte	0x74
	.long	0x58
	.long	.LLST16
	.long	.LVUS16
	.uleb128 0x5
	.quad	.LVL33
	.long	0x6c5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0xa
	.string	"t1"
	.byte	0x6f
	.quad	.LFB30
	.quad	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0x51c
	.uleb128 0xb
	.string	"n"
	.byte	0x6f
	.long	0x58
	.long	.LLST10
	.long	.LVUS10
	.uleb128 0x5
	.quad	.LVL22
	.long	0x751
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0x6
	.long	.LASF17
	.byte	0x5a
	.long	0xb2
	.quad	.LFB29
	.quad	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0x5a8
	.uleb128 0x3
	.string	"a"
	.byte	0x5a
	.byte	0x16
	.long	0x5a8
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.string	"n"
	.byte	0x5a
	.byte	0x1f
	.long	0x58
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.string	"i"
	.byte	0x5c
	.byte	0x9
	.long	0x58
	.long	.LLST29
	.long	.LVUS29
	.uleb128 0x2
	.string	"x"
	.byte	0x5d
	.byte	0xc
	.long	0xb2
	.long	.LLST30
	.long	.LVUS30
	.uleb128 0x2
	.string	"y"
	.byte	0x5d
	.byte	0xf
	.long	0xb2
	.long	.LLST31
	.long	.LVUS31
	.uleb128 0x2
	.string	"z"
	.byte	0x5d
	.byte	0x12
	.long	0xb2
	.long	.LLST32
	.long	.LVUS32
	.uleb128 0x2
	.string	"r"
	.byte	0x5e
	.byte	0xc
	.long	0xb2
	.long	.LLST33
	.long	.LVUS33
	.byte	0
	.uleb128 0xd
	.long	0xb2
	.uleb128 0x6
	.long	.LASF18
	.byte	0x4a
	.long	0xb2
	.quad	.LFB28
	.quad	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0x639
	.uleb128 0x3
	.string	"a"
	.byte	0x4a
	.byte	0x16
	.long	0x5a8
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.string	"n"
	.byte	0x4a
	.byte	0x1f
	.long	0x58
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.string	"i"
	.byte	0x4c
	.byte	0x9
	.long	0x58
	.long	.LLST23
	.long	.LVUS23
	.uleb128 0x2
	.string	"x"
	.byte	0x4d
	.byte	0xc
	.long	0xb2
	.long	.LLST24
	.long	.LVUS24
	.uleb128 0x2
	.string	"y"
	.byte	0x4d
	.byte	0xf
	.long	0xb2
	.long	.LLST25
	.long	.LVUS25
	.uleb128 0x2
	.string	"z"
	.byte	0x4d
	.byte	0x12
	.long	0xb2
	.long	.LLST26
	.long	.LVUS26
	.uleb128 0x2
	.string	"r"
	.byte	0x4e
	.byte	0xc
	.long	0xb2
	.long	.LLST27
	.long	.LVUS27
	.byte	0
	.uleb128 0x6
	.long	.LASF19
	.byte	0x3a
	.long	0xb2
	.quad	.LFB27
	.quad	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x6c5
	.uleb128 0x3
	.string	"a"
	.byte	0x3a
	.byte	0x16
	.long	0x5a8
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.string	"n"
	.byte	0x3a
	.byte	0x1f
	.long	0x58
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.string	"i"
	.byte	0x3c
	.byte	0x9
	.long	0x58
	.long	.LLST17
	.long	.LVUS17
	.uleb128 0x2
	.string	"x"
	.byte	0x3d
	.byte	0xc
	.long	0xb2
	.long	.LLST18
	.long	.LVUS18
	.uleb128 0x2
	.string	"y"
	.byte	0x3d
	.byte	0xf
	.long	0xb2
	.long	.LLST19
	.long	.LVUS19
	.uleb128 0x2
	.string	"z"
	.byte	0x3d
	.byte	0x12
	.long	0xb2
	.long	.LLST20
	.long	.LVUS20
	.uleb128 0x2
	.string	"r"
	.byte	0x3e
	.byte	0xc
	.long	0xb2
	.long	.LLST21
	.long	.LVUS21
	.byte	0
	.uleb128 0x6
	.long	.LASF20
	.byte	0x2a
	.long	0xb2
	.quad	.LFB26
	.quad	.LFE26-.LFB26
	.uleb128 0x1
	.byte	0x9c
	.long	0x751
	.uleb128 0x3
	.string	"a"
	.byte	0x2a
	.byte	0x16
	.long	0x5a8
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.string	"n"
	.byte	0x2a
	.byte	0x1f
	.long	0x58
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.string	"i"
	.byte	0x2c
	.byte	0x9
	.long	0x58
	.long	.LLST11
	.long	.LVUS11
	.uleb128 0x2
	.string	"x"
	.byte	0x2d
	.byte	0xc
	.long	0xb2
	.long	.LLST12
	.long	.LVUS12
	.uleb128 0x2
	.string	"y"
	.byte	0x2d
	.byte	0xf
	.long	0xb2
	.long	.LLST13
	.long	.LVUS13
	.uleb128 0x2
	.string	"z"
	.byte	0x2d
	.byte	0x12
	.long	0xb2
	.long	.LLST14
	.long	.LVUS14
	.uleb128 0x2
	.string	"r"
	.byte	0x2e
	.byte	0xc
	.long	0xb2
	.long	.LLST15
	.long	.LVUS15
	.byte	0
	.uleb128 0x6
	.long	.LASF21
	.byte	0x1a
	.long	0xb2
	.quad	.LFB25
	.quad	.LFE25-.LFB25
	.uleb128 0x1
	.byte	0x9c
	.long	0x7dd
	.uleb128 0x3
	.string	"a"
	.byte	0x1a
	.byte	0x16
	.long	0x5a8
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.string	"n"
	.byte	0x1a
	.byte	0x1f
	.long	0x58
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.string	"i"
	.byte	0x1c
	.byte	0x9
	.long	0x58
	.long	.LLST5
	.long	.LVUS5
	.uleb128 0x2
	.string	"x"
	.byte	0x1d
	.byte	0xc
	.long	0xb2
	.long	.LLST6
	.long	.LVUS6
	.uleb128 0x2
	.string	"y"
	.byte	0x1d
	.byte	0xf
	.long	0xb2
	.long	.LLST7
	.long	.LVUS7
	.uleb128 0x2
	.string	"z"
	.byte	0x1d
	.byte	0x12
	.long	0xb2
	.long	.LLST8
	.long	.LVUS8
	.uleb128 0x2
	.string	"r"
	.byte	0x1e
	.byte	0xc
	.long	0xb2
	.long	.LLST9
	.long	.LVUS9
	.byte	0
	.uleb128 0x6
	.long	.LASF22
	.byte	0xb
	.long	0xb2
	.quad	.LFB24
	.quad	.LFE24-.LFB24
	.uleb128 0x1
	.byte	0x9c
	.long	0x869
	.uleb128 0x3
	.string	"a"
	.byte	0xb
	.byte	0x15
	.long	0x5a8
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.string	"n"
	.byte	0xb
	.byte	0x1e
	.long	0x58
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.string	"i"
	.byte	0xd
	.byte	0x9
	.long	0x58
	.long	.LLST0
	.long	.LVUS0
	.uleb128 0x2
	.string	"x"
	.byte	0xe
	.byte	0xc
	.long	0xb2
	.long	.LLST1
	.long	.LVUS1
	.uleb128 0x2
	.string	"y"
	.byte	0xe
	.byte	0xf
	.long	0xb2
	.long	.LLST2
	.long	.LVUS2
	.uleb128 0x2
	.string	"z"
	.byte	0xe
	.byte	0x12
	.long	0xb2
	.long	.LLST3
	.long	.LVUS3
	.uleb128 0x2
	.string	"r"
	.byte	0xf
	.byte	0xc
	.long	0xb2
	.long	.LLST4
	.long	.LVUS4
	.byte	0
	.uleb128 0x1c
	.long	.LASF23
	.byte	0x2
	.byte	0x6e
	.byte	0x1
	.long	0x58
	.byte	0x3
	.uleb128 0x1d
	.long	.LASF26
	.byte	0x2
	.byte	0x6e
	.byte	0x20
	.long	0x104
	.uleb128 0xf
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
	.uleb128 0x4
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
	.uleb128 0x5
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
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
	.uleb128 0x21
	.sleb128 8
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
	.uleb128 0x7
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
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
	.sleb128 5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0xb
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
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0xd
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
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
	.uleb128 0xf
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x10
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
	.uleb128 0x11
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
	.uleb128 0x12
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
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
	.uleb128 0x14
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x34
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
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
	.uleb128 0x1c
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
	.byte	0
	.byte	0
	.uleb128 0x1d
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
	.uleb128 .LVU179
	.uleb128 .LVU182
.LLST35:
	.byte	0x4
	.uleb128 .LVL67-.Ltext0
	.uleb128 .LVL68-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC1
	.byte	0x9f
	.byte	0
.LVUS36:
	.uleb128 .LVU184
	.uleb128 .LVU187
.LLST36:
	.byte	0x4
	.uleb128 .LVL69-.Ltext0
	.uleb128 .LVL70-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC2
	.byte	0x9f
	.byte	0
.LVUS37:
	.uleb128 .LVU189
	.uleb128 .LVU192
.LLST37:
	.byte	0x4
	.uleb128 .LVL71-.Ltext0
	.uleb128 .LVL72-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC3
	.byte	0x9f
	.byte	0
.LVUS38:
	.uleb128 .LVU194
	.uleb128 .LVU197
.LLST38:
	.byte	0x4
	.uleb128 .LVL73-.Ltext0
	.uleb128 .LVL74-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC4
	.byte	0x9f
	.byte	0
.LVUS39:
	.uleb128 .LVU199
	.uleb128 .LVU202
.LLST39:
	.byte	0x4
	.uleb128 .LVL75-.Ltext0
	.uleb128 .LVL76-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC5
	.byte	0x9f
	.byte	0
.LVUS34:
	.uleb128 0
	.uleb128 .LVU174
	.uleb128 .LVU174
	.uleb128 .LVU175
	.uleb128 .LVU175
	.uleb128 0
.LLST34:
	.byte	0x4
	.uleb128 .LVL64-.Ltext0
	.uleb128 .LVL65-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL65-.Ltext0
	.uleb128 .LVL66-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL66-1-.Ltext0
	.uleb128 .LFE34-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS28:
	.uleb128 0
	.uleb128 .LVU145
	.uleb128 .LVU145
	.uleb128 .LVU146
	.uleb128 .LVU146
	.uleb128 0
.LLST28:
	.byte	0x4
	.uleb128 .LVL53-.Ltext0
	.uleb128 .LVL54-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL54-.Ltext0
	.uleb128 .LVL55-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL55-1-.Ltext0
	.uleb128 .LFE33-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS22:
	.uleb128 0
	.uleb128 .LVU115
	.uleb128 .LVU115
	.uleb128 .LVU116
	.uleb128 .LVU116
	.uleb128 0
.LLST22:
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LVL43-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL43-.Ltext0
	.uleb128 .LVL44-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL44-1-.Ltext0
	.uleb128 .LFE32-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS16:
	.uleb128 0
	.uleb128 .LVU85
	.uleb128 .LVU85
	.uleb128 .LVU86
	.uleb128 .LVU86
	.uleb128 0
.LLST16:
	.byte	0x4
	.uleb128 .LVL31-.Ltext0
	.uleb128 .LVL32-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL32-.Ltext0
	.uleb128 .LVL33-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL33-1-.Ltext0
	.uleb128 .LFE31-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS10:
	.uleb128 0
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 .LVU57
	.uleb128 .LVU57
	.uleb128 0
.LLST10:
	.byte	0x4
	.uleb128 .LVL20-.Ltext0
	.uleb128 .LVL21-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL21-.Ltext0
	.uleb128 .LVL22-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL22-1-.Ltext0
	.uleb128 .LFE30-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS29:
	.uleb128 .LVU154
	.uleb128 .LVU156
	.uleb128 .LVU156
	.uleb128 .LVU164
	.uleb128 .LVU164
	.uleb128 .LVU165
	.uleb128 .LVU166
	.uleb128 .LVU167
.LLST29:
	.byte	0x4
	.uleb128 .LVL57-.Ltext0
	.uleb128 .LVL58-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL58-.Ltext0
	.uleb128 .LVL60-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL60-.Ltext0
	.uleb128 .LVL61-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL62-.Ltext0
	.uleb128 .LVL63-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS30:
	.uleb128 .LVU157
	.uleb128 .LVU165
	.uleb128 .LVU165
	.uleb128 .LVU166
.LLST30:
	.byte	0x4
	.uleb128 .LVL58-.Ltext0
	.uleb128 .LVL61-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL61-.Ltext0
	.uleb128 .LVL62-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -3
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS31:
	.uleb128 .LVU158
	.uleb128 .LVU165
	.uleb128 .LVU165
	.uleb128 .LVU166
.LLST31:
	.byte	0x4
	.uleb128 .LVL58-.Ltext0
	.uleb128 .LVL61-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL61-.Ltext0
	.uleb128 .LVL62-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS32:
	.uleb128 .LVU159
	.uleb128 .LVU165
	.uleb128 .LVU165
	.uleb128 .LVU166
.LLST32:
	.byte	0x4
	.uleb128 .LVL58-.Ltext0
	.uleb128 .LVL61-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL61-.Ltext0
	.uleb128 .LVL62-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS33:
	.uleb128 .LVU153
	.uleb128 .LVU156
	.uleb128 .LVU156
	.uleb128 .LVU161
	.uleb128 .LVU163
	.uleb128 .LVU166
	.uleb128 .LVU166
	.uleb128 .LVU167
	.uleb128 .LVU167
	.uleb128 0
.LLST33:
	.byte	0x4
	.uleb128 .LVL57-.Ltext0
	.uleb128 .LVL58-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL58-.Ltext0
	.uleb128 .LVL59-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL60-.Ltext0
	.uleb128 .LVL62-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL62-.Ltext0
	.uleb128 .LVL63-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL63-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS23:
	.uleb128 .LVU124
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 .LVU134
	.uleb128 .LVU134
	.uleb128 .LVU135
	.uleb128 .LVU137
	.uleb128 .LVU138
.LLST23:
	.byte	0x4
	.uleb128 .LVL46-.Ltext0
	.uleb128 .LVL47-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LVL48-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL48-.Ltext0
	.uleb128 .LVL49-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LVL52-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS24:
	.uleb128 .LVU127
	.uleb128 .LVU135
	.uleb128 .LVU135
	.uleb128 .LVU136
.LLST24:
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LVL49-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -3
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS25:
	.uleb128 .LVU128
	.uleb128 .LVU135
	.uleb128 .LVU135
	.uleb128 .LVU136
.LLST25:
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LVL49-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS26:
	.uleb128 .LVU129
	.uleb128 .LVU135
	.uleb128 .LVU135
	.uleb128 .LVU136
.LLST26:
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LVL49-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS27:
	.uleb128 .LVU123
	.uleb128 .LVU126
	.uleb128 .LVU126
	.uleb128 .LVU137
	.uleb128 .LVU137
	.uleb128 .LVU138
	.uleb128 .LVU138
	.uleb128 0
.LLST27:
	.byte	0x4
	.uleb128 .LVL46-.Ltext0
	.uleb128 .LVL47-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LVL51-.Ltext0
	.uleb128 0x1
	.byte	0x62
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LVL52-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL52-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x1
	.byte	0x62
	.byte	0
.LVUS17:
	.uleb128 .LVU94
	.uleb128 .LVU96
	.uleb128 .LVU96
	.uleb128 .LVU104
	.uleb128 .LVU104
	.uleb128 .LVU105
	.uleb128 .LVU107
	.uleb128 .LVU108
.LLST17:
	.byte	0x4
	.uleb128 .LVL35-.Ltext0
	.uleb128 .LVL36-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL37-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL37-.Ltext0
	.uleb128 .LVL38-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL40-.Ltext0
	.uleb128 .LVL41-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS18:
	.uleb128 .LVU97
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU106
.LLST18:
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL38-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL38-.Ltext0
	.uleb128 .LVL39-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -3
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS19:
	.uleb128 .LVU98
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU106
.LLST19:
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL38-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL38-.Ltext0
	.uleb128 .LVL39-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS20:
	.uleb128 .LVU99
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU106
.LLST20:
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL38-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL38-.Ltext0
	.uleb128 .LVL39-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS21:
	.uleb128 .LVU93
	.uleb128 .LVU96
	.uleb128 .LVU96
	.uleb128 .LVU107
	.uleb128 .LVU107
	.uleb128 .LVU108
	.uleb128 .LVU108
	.uleb128 0
.LLST21:
	.byte	0x4
	.uleb128 .LVL35-.Ltext0
	.uleb128 .LVL36-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL40-.Ltext0
	.uleb128 0x1
	.byte	0x62
	.byte	0x4
	.uleb128 .LVL40-.Ltext0
	.uleb128 .LVL41-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL41-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x1
	.byte	0x62
	.byte	0
.LVUS11:
	.uleb128 .LVU65
	.uleb128 .LVU67
	.uleb128 .LVU67
	.uleb128 .LVU75
	.uleb128 .LVU75
	.uleb128 .LVU76
	.uleb128 .LVU77
	.uleb128 .LVU78
.LLST11:
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LVL25-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL25-.Ltext0
	.uleb128 .LVL27-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL27-.Ltext0
	.uleb128 .LVL28-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL29-.Ltext0
	.uleb128 .LVL30-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS12:
	.uleb128 .LVU68
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU77
.LLST12:
	.byte	0x4
	.uleb128 .LVL25-.Ltext0
	.uleb128 .LVL28-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL28-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -3
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS13:
	.uleb128 .LVU69
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU77
.LLST13:
	.byte	0x4
	.uleb128 .LVL25-.Ltext0
	.uleb128 .LVL28-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL28-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS14:
	.uleb128 .LVU70
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU77
.LLST14:
	.byte	0x4
	.uleb128 .LVL25-.Ltext0
	.uleb128 .LVL28-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL28-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS15:
	.uleb128 .LVU64
	.uleb128 .LVU67
	.uleb128 .LVU67
	.uleb128 .LVU73
	.uleb128 .LVU74
	.uleb128 .LVU77
	.uleb128 .LVU77
	.uleb128 .LVU78
	.uleb128 .LVU78
	.uleb128 0
.LLST15:
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LVL25-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL25-.Ltext0
	.uleb128 .LVL26-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL27-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL29-.Ltext0
	.uleb128 .LVL30-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL30-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS5:
	.uleb128 .LVU36
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU46
	.uleb128 .LVU46
	.uleb128 .LVU47
	.uleb128 .LVU48
	.uleb128 .LVU49
.LLST5:
	.byte	0x4
	.uleb128 .LVL13-.Ltext0
	.uleb128 .LVL14-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL16-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL16-.Ltext0
	.uleb128 .LVL17-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL19-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS6:
	.uleb128 .LVU39
	.uleb128 .LVU47
	.uleb128 .LVU47
	.uleb128 .LVU48
.LLST6:
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL17-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL17-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -3
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS7:
	.uleb128 .LVU40
	.uleb128 .LVU47
	.uleb128 .LVU47
	.uleb128 .LVU48
.LLST7:
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL17-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL17-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS8:
	.uleb128 .LVU41
	.uleb128 .LVU47
	.uleb128 .LVU47
	.uleb128 .LVU48
.LLST8:
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL17-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 2
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL17-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x33
	.byte	0x24
	.byte	0x75
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS9:
	.uleb128 .LVU35
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU43
	.uleb128 .LVU45
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 0
.LLST9:
	.byte	0x4
	.uleb128 .LVL13-.Ltext0
	.uleb128 .LVL14-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL15-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL16-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL19-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL19-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS0:
	.uleb128 .LVU6
	.uleb128 .LVU11
	.uleb128 .LVU11
	.uleb128 .LVU25
	.uleb128 .LVU25
	.uleb128 .LVU26
	.uleb128 .LVU28
	.uleb128 0
.LLST0:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL2-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LVL9-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL9-.Ltext0
	.uleb128 .LVL10-.Ltext0
	.uleb128 0x3
	.byte	0x71
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.Ltext0
	.uleb128 .LFE24-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS1:
	.uleb128 .LVU12
	.uleb128 .LVU20
	.uleb128 .LVU20
	.uleb128 .LVU21
.LLST1:
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LVL6-.Ltext0
	.uleb128 0x2
	.byte	0x70
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL6-.Ltext0
	.uleb128 .LVL7-.Ltext0
	.uleb128 0x2
	.byte	0x70
	.sleb128 -24
	.byte	0
.LVUS2:
	.uleb128 .LVU13
	.uleb128 .LVU20
	.uleb128 .LVU20
	.uleb128 .LVU21
.LLST2:
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LVL6-.Ltext0
	.uleb128 0x2
	.byte	0x70
	.sleb128 8
	.byte	0x4
	.uleb128 .LVL6-.Ltext0
	.uleb128 .LVL7-.Ltext0
	.uleb128 0x2
	.byte	0x70
	.sleb128 -16
	.byte	0
.LVUS3:
	.uleb128 .LVU14
	.uleb128 .LVU20
	.uleb128 .LVU20
	.uleb128 .LVU21
.LLST3:
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LVL6-.Ltext0
	.uleb128 0x2
	.byte	0x70
	.sleb128 16
	.byte	0x4
	.uleb128 .LVL6-.Ltext0
	.uleb128 .LVL7-.Ltext0
	.uleb128 0x2
	.byte	0x70
	.sleb128 -8
	.byte	0
.LVUS4:
	.uleb128 .LVU5
	.uleb128 .LVU11
	.uleb128 .LVU11
	.uleb128 .LVU16
	.uleb128 .LVU18
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 0
.LLST4:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL2-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LVL3-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL4-.Ltext0
	.uleb128 .LVL11-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL11-.Ltext0
	.uleb128 .LFE24-.Ltext0
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0x3ff00000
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
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF21:
	.string	"aprod1"
.LASF19:
	.string	"aprod3"
.LASF18:
	.string	"aprod4"
.LASF17:
	.string	"aprod5"
.LASF24:
	.string	"GNU C17 11.3.0 -msse4 -mfpmath=sse -m64 -mtune=generic -march=x86-64 -g -O1 -fno-inline -fno-optimize-sibling-calls -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection"
.LASF22:
	.string	"aprod"
.LASF14:
	.string	"__printf_chk"
.LASF13:
	.string	"sink"
.LASF4:
	.string	"unsigned char"
.LASF2:
	.string	"long unsigned int"
.LASF20:
	.string	"aprod2"
.LASF5:
	.string	"short unsigned int"
.LASF12:
	.string	"double"
.LASF16:
	.string	"main"
.LASF3:
	.string	"unsigned int"
.LASF11:
	.string	"long long unsigned int"
.LASF10:
	.string	"long long int"
.LASF25:
	.string	"elem_fun_t"
.LASF9:
	.string	"char"
.LASF23:
	.string	"printf"
.LASF7:
	.string	"short int"
.LASF8:
	.string	"long int"
.LASF6:
	.string	"signed char"
.LASF26:
	.string	"__fmt"
.LASF15:
	.string	"find_cpe"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/inline/cex/code/code-all/opt"
.LASF0:
	.string	"opt-meas.c"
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
