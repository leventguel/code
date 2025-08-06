	.file	"copy.c"
	.text
.Ltext0:
	.file 0 "/home/inline/cex/code/code-all/opt" "copy.c"
	.globl	write_read
	.type	write_read, @function
write_read:
.LVL0:
.LFB25:
	.file 1 "copy.c"
	.loc 1 14 1 view -0
	.cfi_startproc
	.loc 1 14 1 is_stmt 0 view .LVU1
	endbr64
	.loc 1 15 5 is_stmt 1 view .LVU2
.LVL1:
	.loc 1 16 5 view .LVU3
	.loc 1 18 5 view .LVU4
	.loc 1 18 12 view .LVU5
	.loc 1 18 15 is_stmt 0 view .LVU6
	leal	-1(%rdx), %ecx
.LVL2:
	.loc 1 18 12 view .LVU7
	testl	%edx, %edx
	je	.L1
	.loc 1 16 9 view .LVU8
	movl	$0, %eax
.LVL3:
.L3:
	.loc 1 19 2 is_stmt 1 view .LVU9
	.loc 1 19 8 is_stmt 0 view .LVU10
	movl	%eax, (%rsi)
	.loc 1 20 2 is_stmt 1 view .LVU11
	.loc 1 20 6 is_stmt 0 view .LVU12
	movl	(%rdi), %eax
.LVL4:
	.loc 1 20 6 view .LVU13
	addl	$1, %eax
.LVL5:
	.loc 1 18 12 is_stmt 1 view .LVU14
	.loc 1 18 15 is_stmt 0 view .LVU15
	subl	$1, %ecx
.LVL6:
	.loc 1 18 12 view .LVU16
	cmpl	$-1, %ecx
	jne	.L3
.LVL7:
.L1:
	.loc 1 22 1 view .LVU17
	ret
	.cfi_endproc
.LFE25:
	.size	write_read, .-write_read
	.globl	array_copy
	.type	array_copy, @function
array_copy:
.LVL8:
.LFB29:
	.loc 1 61 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 61 1 is_stmt 0 view .LVU19
	endbr64
	.loc 1 62 5 is_stmt 1 view .LVU20
	.loc 1 63 5 view .LVU21
.LVL9:
	.loc 1 63 19 view .LVU22
	testl	%edx, %edx
	jle	.L5
	movl	%edx, %edx
	.loc 1 63 19 is_stmt 0 view .LVU23
	movl	$0, %eax
.LVL10:
.L7:
	.loc 1 64 2 is_stmt 1 discriminator 3 view .LVU24
	.loc 1 64 15 is_stmt 0 discriminator 3 view .LVU25
	movl	(%rdi,%rax,4), %ecx
	.loc 1 64 10 discriminator 3 view .LVU26
	movl	%ecx, (%rsi,%rax,4)
	.loc 1 63 25 is_stmt 1 discriminator 3 view .LVU27
.LVL11:
	.loc 1 63 19 discriminator 3 view .LVU28
	addq	$1, %rax
.LVL12:
	.loc 1 63 19 is_stmt 0 discriminator 3 view .LVU29
	cmpq	%rdx, %rax
	jne	.L7
.LVL13:
.L5:
	.loc 1 65 1 view .LVU30
	ret
	.cfi_endproc
.LFE29:
	.size	array_copy, .-array_copy
	.globl	array_clear
	.type	array_clear, @function
array_clear:
.LVL14:
.LFB30:
	.loc 1 69 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 69 1 is_stmt 0 view .LVU32
	endbr64
	.loc 1 70 5 is_stmt 1 view .LVU33
	.loc 1 72 5 view .LVU34
.LVL15:
	.loc 1 72 19 view .LVU35
	testl	%edx, %edx
	jle	.L9
	movq	%rsi, %rax
	leal	-1(%rdx), %edx
.LVL16:
	.loc 1 72 19 is_stmt 0 view .LVU36
	leaq	4(%rsi,%rdx,4), %rdx
.LVL17:
.L11:
	.loc 1 73 2 is_stmt 1 discriminator 3 view .LVU37
	.loc 1 73 10 is_stmt 0 discriminator 3 view .LVU38
	movl	$0, (%rax)
	.loc 1 72 25 is_stmt 1 discriminator 3 view .LVU39
.LVL18:
	.loc 1 72 19 discriminator 3 view .LVU40
	addq	$4, %rax
.LVL19:
	.loc 1 72 19 is_stmt 0 discriminator 3 view .LVU41
	cmpq	%rdx, %rax
	jne	.L11
.LVL20:
.L9:
	.loc 1 74 1 view .LVU42
	ret
	.cfi_endproc
.LFE30:
	.size	array_clear, .-array_clear
	.type	array_copy_2, @function
array_copy_2:
.LVL21:
.LFB32:
	.loc 1 83 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 83 1 is_stmt 0 view .LVU44
	endbr64
	movq	%rdi, %rcx
	.loc 1 84 5 is_stmt 1 view .LVU45
	.loc 1 85 5 view .LVU46
	.loc 1 85 9 is_stmt 0 view .LVU47
	leal	-1(%rdx), %r8d
.LVL22:
	.loc 1 86 5 is_stmt 1 view .LVU48
	.loc 1 86 19 view .LVU49
	testl	%r8d, %r8d
	jle	.L18
	movl	$0, %eax
.LVL23:
.L15:
	.loc 1 87 2 discriminator 3 view .LVU50
	.loc 1 87 15 is_stmt 0 discriminator 3 view .LVU51
	movl	(%rcx,%rax,4), %edi
	.loc 1 87 10 discriminator 3 view .LVU52
	movl	%edi, (%rsi,%rax,4)
	.loc 1 88 2 is_stmt 1 discriminator 3 view .LVU53
	.loc 1 88 17 is_stmt 0 discriminator 3 view .LVU54
	movl	4(%rcx,%rax,4), %edi
	.loc 1 88 12 discriminator 3 view .LVU55
	movl	%edi, 4(%rsi,%rax,4)
	.loc 1 86 27 is_stmt 1 discriminator 3 view .LVU56
.LVL24:
	.loc 1 86 19 discriminator 3 view .LVU57
	addq	$2, %rax
.LVL25:
	.loc 1 86 19 is_stmt 0 discriminator 3 view .LVU58
	cmpl	%eax, %r8d
	jg	.L15
	.loc 1 86 27 view .LVU59
	leal	-2(%rdx), %eax
	shrl	%eax
	leal	2(%rax,%rax), %eax
.L14:
.LVL26:
	.loc 1 90 14 is_stmt 1 view .LVU60
	cmpl	%eax, %edx
	jle	.L13
	cltq
.LVL27:
.L17:
	.loc 1 91 2 discriminator 2 view .LVU61
	.loc 1 91 15 is_stmt 0 discriminator 2 view .LVU62
	movl	(%rcx,%rax,4), %edi
	.loc 1 91 10 discriminator 2 view .LVU63
	movl	%edi, (%rsi,%rax,4)
	.loc 1 90 20 is_stmt 1 discriminator 2 view .LVU64
.LVL28:
	.loc 1 90 14 discriminator 2 view .LVU65
	addq	$1, %rax
.LVL29:
	.loc 1 90 14 is_stmt 0 discriminator 2 view .LVU66
	cmpl	%eax, %edx
	jg	.L17
.L13:
	.loc 1 92 1 view .LVU67
	ret
.LVL30:
.L18:
	.loc 1 86 12 view .LVU68
	movl	$0, %eax
	jmp	.L14
	.cfi_endproc
.LFE32:
	.size	array_copy_2, .-array_copy_2
	.type	array_clear_2, @function
array_clear_2:
.LVL31:
.LFB33:
	.loc 1 95 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 95 1 is_stmt 0 view .LVU70
	endbr64
	.loc 1 96 5 is_stmt 1 view .LVU71
	.loc 1 97 5 view .LVU72
.LVL32:
	.loc 1 98 5 view .LVU73
	.loc 1 98 19 view .LVU74
	cmpl	$1, %edx
	jle	.L25
	movq	%rsi, %rax
	leal	-2(%rdx), %edi
.LVL33:
	.loc 1 98 19 is_stmt 0 view .LVU75
	shrl	%edi
	movl	%edi, %ecx
	leaq	8(%rsi,%rcx,8), %rcx
.LVL34:
.L23:
	.loc 1 99 2 is_stmt 1 discriminator 3 view .LVU76
	.loc 1 99 10 is_stmt 0 discriminator 3 view .LVU77
	movl	$0, (%rax)
	.loc 1 100 2 is_stmt 1 discriminator 3 view .LVU78
	.loc 1 100 12 is_stmt 0 discriminator 3 view .LVU79
	movl	$0, 4(%rax)
	.loc 1 98 27 is_stmt 1 discriminator 3 view .LVU80
.LVL35:
	.loc 1 98 19 discriminator 3 view .LVU81
	addq	$8, %rax
.LVL36:
	.loc 1 98 19 is_stmt 0 discriminator 3 view .LVU82
	cmpq	%rcx, %rax
	jne	.L23
	.loc 1 98 27 view .LVU83
	leal	2(%rdi,%rdi), %eax
.LVL37:
.L22:
	.loc 1 102 14 is_stmt 1 view .LVU84
	cmpl	%eax, %edx
	jle	.L21
	.loc 1 103 2 view .LVU85
	.loc 1 103 6 is_stmt 0 view .LVU86
	movslq	%eax, %rcx
	.loc 1 103 10 view .LVU87
	movl	$0, (%rsi,%rcx,4)
	.loc 1 102 20 is_stmt 1 view .LVU88
	addl	$1, %eax
.LVL38:
	.loc 1 102 14 view .LVU89
	cmpl	%eax, %edx
	jle	.L21
	.loc 1 103 2 discriminator 2 view .LVU90
	.loc 1 103 6 is_stmt 0 discriminator 2 view .LVU91
	cltq
	.loc 1 103 10 discriminator 2 view .LVU92
	movl	$0, (%rsi,%rax,4)
	.loc 1 102 20 is_stmt 1 discriminator 2 view .LVU93
.LVL39:
	.loc 1 102 14 discriminator 2 view .LVU94
.L21:
	.loc 1 104 1 is_stmt 0 view .LVU95
	ret
.LVL40:
.L25:
	.loc 1 98 12 view .LVU96
	movl	$0, %eax
	jmp	.L22
	.cfi_endproc
.LFE33:
	.size	array_clear_2, .-array_clear_2
	.type	array_copy_4, @function
array_copy_4:
.LVL41:
.LFB34:
	.loc 1 107 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 107 1 is_stmt 0 view .LVU98
	endbr64
	movq	%rdi, %r8
	movq	%rsi, %r9
	movl	%edx, %edi
.LVL42:
	.loc 1 108 5 is_stmt 1 view .LVU99
	.loc 1 109 5 view .LVU100
	.loc 1 110 5 view .LVU101
	.loc 1 110 19 view .LVU102
	cmpl	$3, %edx
	jle	.L32
	movq	%r8, %rax
	movq	%rsi, %rdx
.LVL43:
	.loc 1 110 19 is_stmt 0 view .LVU103
	leal	-4(%rdi), %r10d
	shrl	$2, %r10d
	movl	%r10d, %ecx
	salq	$4, %rcx
	leaq	16(%r8,%rcx), %rsi
.LVL44:
.L29:
	.loc 1 111 2 is_stmt 1 discriminator 3 view .LVU104
	.loc 1 111 15 is_stmt 0 discriminator 3 view .LVU105
	movl	(%rax), %ecx
	.loc 1 111 10 discriminator 3 view .LVU106
	movl	%ecx, (%rdx)
	.loc 1 112 2 is_stmt 1 discriminator 3 view .LVU107
	.loc 1 112 17 is_stmt 0 discriminator 3 view .LVU108
	movl	4(%rax), %ecx
	.loc 1 112 12 discriminator 3 view .LVU109
	movl	%ecx, 4(%rdx)
	.loc 1 113 2 is_stmt 1 discriminator 3 view .LVU110
	.loc 1 113 17 is_stmt 0 discriminator 3 view .LVU111
	movl	8(%rax), %ecx
	.loc 1 113 12 discriminator 3 view .LVU112
	movl	%ecx, 8(%rdx)
	.loc 1 114 2 is_stmt 1 discriminator 3 view .LVU113
	.loc 1 114 17 is_stmt 0 discriminator 3 view .LVU114
	movl	12(%rax), %ecx
	.loc 1 114 12 discriminator 3 view .LVU115
	movl	%ecx, 12(%rdx)
	.loc 1 110 27 is_stmt 1 discriminator 3 view .LVU116
.LVL45:
	.loc 1 110 19 discriminator 3 view .LVU117
	addq	$16, %rax
.LVL46:
	.loc 1 110 19 is_stmt 0 discriminator 3 view .LVU118
	addq	$16, %rdx
	cmpq	%rsi, %rax
	jne	.L29
	.loc 1 110 27 view .LVU119
	leal	4(,%r10,4), %eax
.LVL47:
.L28:
	.loc 1 116 14 is_stmt 1 view .LVU120
	cmpl	%eax, %edi
	jle	.L27
	cltq
.LVL48:
.L31:
	.loc 1 117 2 discriminator 2 view .LVU121
	.loc 1 117 15 is_stmt 0 discriminator 2 view .LVU122
	movl	(%r8,%rax,4), %edx
	.loc 1 117 10 discriminator 2 view .LVU123
	movl	%edx, (%r9,%rax,4)
	.loc 1 116 20 is_stmt 1 discriminator 2 view .LVU124
.LVL49:
	.loc 1 116 14 discriminator 2 view .LVU125
	addq	$1, %rax
.LVL50:
	.loc 1 116 14 is_stmt 0 discriminator 2 view .LVU126
	cmpl	%eax, %edi
	jg	.L31
.L27:
	.loc 1 118 1 view .LVU127
	ret
.LVL51:
.L32:
	.loc 1 110 12 view .LVU128
	movl	$0, %eax
	jmp	.L28
	.cfi_endproc
.LFE34:
	.size	array_copy_4, .-array_copy_4
	.type	array_clear_3, @function
array_clear_3:
.LVL52:
.LFB35:
	.loc 1 121 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 121 1 is_stmt 0 view .LVU130
	endbr64
	.loc 1 122 5 is_stmt 1 view .LVU131
	.loc 1 123 5 view .LVU132
	.loc 1 123 9 is_stmt 0 view .LVU133
	leal	-2(%rdx), %edi
.LVL53:
	.loc 1 124 5 is_stmt 1 view .LVU134
	.loc 1 124 19 view .LVU135
	testl	%edi, %edi
	jle	.L40
	movq	%rsi, %rax
	.loc 1 124 12 is_stmt 0 view .LVU136
	movl	$0, %ecx
.LVL54:
.L37:
	.loc 1 125 2 is_stmt 1 discriminator 3 view .LVU137
	.loc 1 125 10 is_stmt 0 discriminator 3 view .LVU138
	movl	$0, (%rax)
	.loc 1 126 2 is_stmt 1 discriminator 3 view .LVU139
	.loc 1 126 12 is_stmt 0 discriminator 3 view .LVU140
	movl	$0, 4(%rax)
	.loc 1 127 2 is_stmt 1 discriminator 3 view .LVU141
	.loc 1 127 12 is_stmt 0 discriminator 3 view .LVU142
	movl	$0, 8(%rax)
	.loc 1 124 27 is_stmt 1 discriminator 3 view .LVU143
	addl	$3, %ecx
.LVL55:
	.loc 1 124 19 discriminator 3 view .LVU144
	addq	$12, %rax
	cmpl	%ecx, %edi
	jg	.L37
.LVL56:
.L36:
	.loc 1 129 14 view .LVU145
	cmpl	%ecx, %edx
	jle	.L35
	movslq	%ecx, %rcx
.LVL57:
.L39:
	.loc 1 130 2 discriminator 2 view .LVU146
	.loc 1 130 10 is_stmt 0 discriminator 2 view .LVU147
	movl	$0, (%rsi,%rcx,4)
	.loc 1 129 20 is_stmt 1 discriminator 2 view .LVU148
.LVL58:
	.loc 1 129 14 discriminator 2 view .LVU149
	addq	$1, %rcx
.LVL59:
	.loc 1 129 14 is_stmt 0 discriminator 2 view .LVU150
	cmpl	%ecx, %edx
	jg	.L39
.L35:
	.loc 1 131 1 view .LVU151
	ret
.LVL60:
.L40:
	.loc 1 124 12 view .LVU152
	movl	$0, %ecx
	jmp	.L36
	.cfi_endproc
.LFE35:
	.size	array_clear_3, .-array_clear_3
	.type	array_clear_4, @function
array_clear_4:
.LVL61:
.LFB36:
	.loc 1 134 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 134 1 is_stmt 0 view .LVU154
	endbr64
	.loc 1 135 5 is_stmt 1 view .LVU155
	.loc 1 136 5 view .LVU156
.LVL62:
	.loc 1 137 5 view .LVU157
	.loc 1 137 19 view .LVU158
	cmpl	$3, %edx
	jle	.L48
	movq	%rsi, %rax
	leal	-4(%rdx), %edi
.LVL63:
	.loc 1 137 19 is_stmt 0 view .LVU159
	shrl	$2, %edi
	movl	%edi, %ecx
	salq	$4, %rcx
	leaq	16(%rsi,%rcx), %rcx
.LVL64:
.L45:
	.loc 1 138 2 is_stmt 1 discriminator 3 view .LVU160
	.loc 1 138 10 is_stmt 0 discriminator 3 view .LVU161
	movl	$0, (%rax)
	.loc 1 139 2 is_stmt 1 discriminator 3 view .LVU162
	.loc 1 139 12 is_stmt 0 discriminator 3 view .LVU163
	movl	$0, 4(%rax)
	.loc 1 140 2 is_stmt 1 discriminator 3 view .LVU164
	.loc 1 140 12 is_stmt 0 discriminator 3 view .LVU165
	movl	$0, 8(%rax)
	.loc 1 141 2 is_stmt 1 discriminator 3 view .LVU166
	.loc 1 141 12 is_stmt 0 discriminator 3 view .LVU167
	movl	$0, 12(%rax)
	.loc 1 137 27 is_stmt 1 discriminator 3 view .LVU168
.LVL65:
	.loc 1 137 19 discriminator 3 view .LVU169
	addq	$16, %rax
.LVL66:
	.loc 1 137 19 is_stmt 0 discriminator 3 view .LVU170
	cmpq	%rcx, %rax
	jne	.L45
	.loc 1 137 27 view .LVU171
	leal	4(,%rdi,4), %eax
.LVL67:
.L44:
	.loc 1 143 14 is_stmt 1 view .LVU172
	cmpl	%eax, %edx
	jle	.L43
	cltq
.LVL68:
.L47:
	.loc 1 144 2 discriminator 2 view .LVU173
	.loc 1 144 10 is_stmt 0 discriminator 2 view .LVU174
	movl	$0, (%rsi,%rax,4)
	.loc 1 143 20 is_stmt 1 discriminator 2 view .LVU175
.LVL69:
	.loc 1 143 14 discriminator 2 view .LVU176
	addq	$1, %rax
.LVL70:
	.loc 1 143 14 is_stmt 0 discriminator 2 view .LVU177
	cmpl	%eax, %edx
	jg	.L47
.L43:
	.loc 1 145 1 view .LVU178
	ret
.LVL71:
.L48:
	.loc 1 137 12 view .LVU179
	movl	$0, %eax
	jmp	.L44
	.cfi_endproc
.LFE36:
	.size	array_clear_4, .-array_clear_4
	.type	test2a, @function
test2a:
.LVL72:
.LFB37:
	.loc 1 178 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 178 1 is_stmt 0 view .LVU181
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	%edi, %edx
	.loc 1 179 5 is_stmt 1 view .LVU182
	.loc 1 179 11 is_stmt 0 view .LVU183
	movslq	idx(%rip), %rcx
	.loc 1 179 5 view .LVU184
	leaq	data(%rip), %rdi
.LVL73:
	.loc 1 179 5 view .LVU185
	movq	%rdi, %rsi
	leaq	copier(%rip), %rax
	call	*(%rax,%rcx,8)
.LVL74:
	.loc 1 180 1 view .LVU186
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE37:
	.size	test2a, .-test2a
	.type	test2b, @function
test2b:
.LVL75:
.LFB38:
	.loc 1 183 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 183 1 is_stmt 0 view .LVU188
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	%edi, %edx
	.loc 1 184 5 is_stmt 1 view .LVU189
	.loc 1 184 11 is_stmt 0 view .LVU190
	movslq	idx(%rip), %rcx
	.loc 1 184 5 view .LVU191
	leaq	4+data(%rip), %rsi
	leaq	-4(%rsi), %rdi
.LVL76:
	.loc 1 184 5 view .LVU192
	leaq	copier(%rip), %rax
	call	*(%rax,%rcx,8)
.LVL77:
	.loc 1 185 1 view .LVU193
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE38:
	.size	test2b, .-test2b
	.type	test2c, @function
test2c:
.LVL78:
.LFB39:
	.loc 1 188 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 188 1 is_stmt 0 view .LVU195
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	%edi, %edx
	.loc 1 189 5 is_stmt 1 view .LVU196
	.loc 1 189 11 is_stmt 0 view .LVU197
	movslq	idx(%rip), %rcx
	.loc 1 189 5 view .LVU198
	leaq	data(%rip), %rsi
	leaq	4(%rsi), %rdi
.LVL79:
	.loc 1 189 5 view .LVU199
	leaq	copier(%rip), %rax
	call	*(%rax,%rcx,8)
.LVL80:
	.loc 1 190 1 view .LVU200
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE39:
	.size	test2c, .-test2c
	.type	test2d, @function
test2d:
.LVL81:
.LFB40:
	.loc 1 193 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 193 1 is_stmt 0 view .LVU202
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	%edi, %edx
	.loc 1 194 5 is_stmt 1 view .LVU203
	.loc 1 194 11 is_stmt 0 view .LVU204
	movslq	idx(%rip), %rcx
	.loc 1 194 5 view .LVU205
	leaq	data2(%rip), %rsi
	leaq	data(%rip), %rdi
.LVL82:
	.loc 1 194 5 view .LVU206
	leaq	copier(%rip), %rax
	call	*(%rax,%rcx,8)
.LVL83:
	.loc 1 195 1 view .LVU207
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE40:
	.size	test2d, .-test2d
	.type	mem_clear, @function
mem_clear:
.LVL84:
.LFB31:
	.loc 1 77 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 77 1 is_stmt 0 view .LVU209
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rsi, %rdi
.LVL85:
	.loc 1 78 5 is_stmt 1 view .LVU210
.LBB8:
.LBI8:
	.file 2 "/usr/include/x86_64-linux-gnu/bits/string_fortified.h"
	.loc 2 57 1 view .LVU211
.LBB9:
	.loc 2 59 3 view .LVU212
.LBE9:
.LBE8:
	.loc 1 78 5 is_stmt 0 view .LVU213
	movslq	%edx, %rdx
	.loc 1 78 5 view .LVU214
	salq	$2, %rdx
.LVL86:
.LBB11:
.LBB10:
	.loc 2 59 10 view .LVU215
	movl	$0, %esi
.LVL87:
	.loc 2 59 10 view .LVU216
	call	memset@PLT
.LVL88:
	.loc 2 59 10 view .LVU217
.LBE10:
.LBE11:
	.loc 1 79 1 view .LVU218
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE31:
	.size	mem_clear, .-mem_clear
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Description: %s, %s, "
.LC1:
	.string	"CPE = %.2f\n"
	.text
	.type	run_test, @function
run_test:
.LVL89:
.LFB41:
	.loc 1 219 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 219 1 is_stmt 0 view .LVU220
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, %ebp
	.loc 1 220 5 is_stmt 1 view .LVU221
	.loc 1 221 5 view .LVU222
.LVL90:
.LBB12:
.LBI12:
	.file 3 "/usr/include/x86_64-linux-gnu/bits/stdio2.h"
	.loc 3 110 1 view .LVU223
.LBB13:
	.loc 3 112 3 view .LVU224
.LBE13:
.LBE12:
	.loc 1 221 5 is_stmt 0 view .LVU225
	movslq	%esi, %rbx
.LBB16:
.LBB14:
	.loc 3 112 10 view .LVU226
	leaq	case_descr(%rip), %rax
	movq	(%rax,%rbx,8), %rcx
.LBE14:
.LBE16:
	.loc 1 221 5 view .LVU227
	movslq	%edi, %rdx
.LBB17:
.LBB15:
	.loc 3 112 10 view .LVU228
	leaq	test_descr(%rip), %rax
	movq	(%rax,%rdx,8), %rdx
	leaq	.LC0(%rip), %rsi
.LVL91:
	.loc 3 112 10 view .LVU229
	movl	$1, %edi
.LVL92:
	.loc 3 112 10 view .LVU230
	movl	$0, %eax
	call	__printf_chk@PLT
.LVL93:
	.loc 3 112 10 view .LVU231
.LBE15:
.LBE17:
	.loc 1 223 5 is_stmt 1 view .LVU232
	.loc 1 223 9 is_stmt 0 view .LVU233
	movl	%ebp, idx(%rip)
	.loc 1 224 5 is_stmt 1 view .LVU234
	.loc 1 224 11 is_stmt 0 view .LVU235
	leaq	case_fun(%rip), %rax
	movq	(%rax,%rbx,8), %rdi
	movl	$1024, %esi
	call	find_cpe@PLT
.LVL94:
	.loc 1 226 5 is_stmt 1 view .LVU236
.LBB18:
.LBI18:
	.loc 3 110 1 view .LVU237
.LBB19:
	.loc 3 112 3 view .LVU238
	.loc 3 112 10 is_stmt 0 view .LVU239
	leaq	.LC1(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL95:
	.loc 3 112 10 view .LVU240
.LBE19:
.LBE18:
	.loc 1 227 1 view .LVU241
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
.LVL96:
	.loc 1 227 1 view .LVU242
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL97:
	.loc 1 227 1 view .LVU243
	ret
	.cfi_endproc
.LFE41:
	.size	run_test, .-run_test
	.globl	copy_array
	.type	copy_array, @function
copy_array:
.LVL98:
.LFB26:
	.loc 1 28 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 28 1 is_stmt 0 view .LVU245
	endbr64
	.loc 1 29 5 is_stmt 1 view .LVU246
	.loc 1 30 5 view .LVU247
.LVL99:
	.loc 1 30 19 view .LVU248
	testl	%edx, %edx
	jle	.L63
	movl	%edx, %edx
	.loc 1 30 19 is_stmt 0 view .LVU249
	movl	$0, %eax
.LVL100:
.L65:
	.loc 1 31 2 is_stmt 1 discriminator 3 view .LVU250
	.loc 1 31 15 is_stmt 0 discriminator 3 view .LVU251
	movl	(%rdi,%rax,4), %ecx
	.loc 1 31 10 discriminator 3 view .LVU252
	movl	%ecx, (%rsi,%rax,4)
	.loc 1 30 25 is_stmt 1 discriminator 3 view .LVU253
.LVL101:
	.loc 1 30 19 discriminator 3 view .LVU254
	addq	$1, %rax
.LVL102:
	.loc 1 30 19 is_stmt 0 discriminator 3 view .LVU255
	cmpq	%rdx, %rax
	jne	.L65
.LVL103:
.L63:
	.loc 1 32 1 view .LVU256
	ret
	.cfi_endproc
.LFE26:
	.size	copy_array, .-copy_array
	.globl	clear_array
	.type	clear_array, @function
clear_array:
.LVL104:
.LFB27:
	.loc 1 37 36 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 37 36 is_stmt 0 view .LVU258
	endbr64
	.loc 1 38 5 is_stmt 1 view .LVU259
	.loc 1 39 5 view .LVU260
.LVL105:
	.loc 1 39 19 view .LVU261
	testl	%esi, %esi
	jle	.L67
	movq	%rdi, %rax
	leal	-1(%rsi), %edx
	leaq	4(%rdi,%rdx,4), %rdx
.LVL106:
.L69:
	.loc 1 40 2 discriminator 3 view .LVU262
	.loc 1 40 10 is_stmt 0 discriminator 3 view .LVU263
	movl	$0, (%rax)
	.loc 1 39 25 is_stmt 1 discriminator 3 view .LVU264
.LVL107:
	.loc 1 39 19 discriminator 3 view .LVU265
	addq	$4, %rax
.LVL108:
	.loc 1 39 19 is_stmt 0 discriminator 3 view .LVU266
	cmpq	%rdx, %rax
	jne	.L69
.LVL109:
.L67:
	.loc 1 41 1 view .LVU267
	ret
	.cfi_endproc
.LFE27:
	.size	clear_array, .-clear_array
	.globl	clear_array_4
	.type	clear_array_4, @function
clear_array_4:
.LVL110:
.LFB28:
	.loc 1 46 38 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 46 38 is_stmt 0 view .LVU269
	endbr64
	.loc 1 47 5 is_stmt 1 view .LVU270
	.loc 1 48 5 view .LVU271
.LVL111:
	.loc 1 49 5 view .LVU272
	.loc 1 49 19 view .LVU273
	cmpl	$3, %esi
	jle	.L71
	movq	%rdi, %rax
	subl	$4, %esi
.LVL112:
	.loc 1 49 19 is_stmt 0 view .LVU274
	shrl	$2, %esi
.LVL113:
	.loc 1 49 19 view .LVU275
	movl	%esi, %esi
	salq	$4, %rsi
	leaq	16(%rdi,%rsi), %rdx
.LVL114:
.L73:
	.loc 1 50 2 is_stmt 1 discriminator 3 view .LVU276
	.loc 1 50 10 is_stmt 0 discriminator 3 view .LVU277
	movl	$0, (%rax)
	.loc 1 51 2 is_stmt 1 discriminator 3 view .LVU278
	.loc 1 51 12 is_stmt 0 discriminator 3 view .LVU279
	movl	$0, 4(%rax)
	.loc 1 52 2 is_stmt 1 discriminator 3 view .LVU280
	.loc 1 52 12 is_stmt 0 discriminator 3 view .LVU281
	movl	$0, 8(%rax)
	.loc 1 53 2 is_stmt 1 discriminator 3 view .LVU282
	.loc 1 53 12 is_stmt 0 discriminator 3 view .LVU283
	movl	$0, 12(%rax)
	.loc 1 49 29 is_stmt 1 discriminator 3 view .LVU284
.LVL115:
	.loc 1 49 19 discriminator 3 view .LVU285
	addq	$16, %rax
.LVL116:
	.loc 1 49 19 is_stmt 0 discriminator 3 view .LVU286
	cmpq	%rax, %rdx
	jne	.L73
.LVL117:
.L71:
	.loc 1 57 1 view .LVU287
	ret
	.cfi_endproc
.LFE28:
	.size	clear_array_4, .-clear_array_4
	.globl	main
	.type	main, @function
main:
.LFB42:
	.loc 1 230 1 is_stmt 1 view -0
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	.loc 1 231 5 view .LVU289
	.loc 1 233 5 view .LVU290
.LVL118:
	.loc 1 233 19 view .LVU291
	.loc 1 233 12 is_stmt 0 view .LVU292
	movl	$0, %ebp
	jmp	.L76
.LVL119:
.L81:
	.loc 1 233 34 is_stmt 1 discriminator 2 view .LVU293
	addl	$1, %ebp
.LVL120:
	.loc 1 233 19 discriminator 2 view .LVU294
	cmpl	$9, %ebp
	je	.L78
.LVL121:
.L76:
	.loc 1 234 16 view .LVU295
	.loc 1 234 9 is_stmt 0 view .LVU296
	movl	$0, %ebx
.LVL122:
.L77:
	.loc 1 235 6 is_stmt 1 discriminator 3 view .LVU297
	movl	%ebx, %esi
	movl	%ebp, %edi
	call	run_test
.LVL123:
	.loc 1 234 31 discriminator 3 view .LVU298
	addl	$1, %ebx
.LVL124:
	.loc 1 234 16 discriminator 3 view .LVU299
	cmpl	$4, %ebx
	jne	.L77
	jmp	.L81
.L78:
	.loc 1 237 5 view .LVU300
	.loc 1 238 1 is_stmt 0 view .LVU301
	movl	$0, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
.LVL125:
	.loc 1 238 1 view .LVU302
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL126:
	.loc 1 238 1 view .LVU303
	ret
	.cfi_endproc
.LFE42:
	.size	main, .-main
	.section	.rodata.str1.1
.LC2:
	.string	"data --> data"
.LC3:
	.string	"data --> data+1"
.LC4:
	.string	"data+1 --> data"
.LC5:
	.string	"data1 --> data2"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	case_descr, @object
	.size	case_descr, 32
case_descr:
	.quad	.LC2
	.quad	.LC3
	.quad	.LC4
	.quad	.LC5
	.align 32
	.type	case_fun, @object
	.size	case_fun, 32
case_fun:
	.quad	test2a
	.quad	test2b
	.quad	test2c
	.quad	test2d
	.globl	idx
	.bss
	.align 4
	.type	idx, @object
	.size	idx, 4
idx:
	.zero	4
	.section	.rodata.str1.1
.LC6:
	.string	"Write-read"
.LC7:
	.string	"Array clear"
.LC8:
	.string	"Array clear  x2"
.LC9:
	.string	"Array clear  x3"
.LC10:
	.string	"Array clear  x4"
.LC11:
	.string	"Mem clear"
.LC12:
	.string	"Array copy"
.LC13:
	.string	"Array copy  x2"
.LC14:
	.string	"Array copy  x4"
	.section	.data.rel.ro.local
	.align 32
	.type	test_descr, @object
	.size	test_descr, 72
test_descr:
	.quad	.LC6
	.quad	.LC7
	.quad	.LC8
	.quad	.LC9
	.quad	.LC10
	.quad	.LC11
	.quad	.LC12
	.quad	.LC13
	.quad	.LC14
	.align 32
	.type	copier, @object
	.size	copier, 72
copier:
	.quad	write_read
	.quad	array_clear
	.quad	array_clear_2
	.quad	array_clear_3
	.quad	array_clear_4
	.quad	mem_clear
	.quad	array_copy
	.quad	array_copy_2
	.quad	array_copy_4
	.globl	data2
	.bss
	.align 32
	.type	data2, @object
	.size	data2, 4100
data2:
	.zero	4100
	.globl	data
	.align 32
	.type	data, @object
	.size	data, 4100
data:
	.zero	4100
	.text
.Letext0:
	.file 4 "/usr/lib/gcc/x86_64-linux-gnu/11/include/stddef.h"
	.file 5 "../include/cpe.h"
	.file 6 "<built-in>"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0xa5a
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x19
	.long	.LASF49
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0xe
	.long	.LASF10
	.byte	0x4
	.byte	0xd1
	.byte	0x17
	.long	0x3a
	.uleb128 0x7
	.byte	0x8
	.byte	0x7
	.long	.LASF2
	.uleb128 0x7
	.byte	0x4
	.byte	0x7
	.long	.LASF3
	.uleb128 0x1a
	.byte	0x8
	.uleb128 0x7
	.byte	0x1
	.byte	0x8
	.long	.LASF4
	.uleb128 0x7
	.byte	0x2
	.byte	0x7
	.long	.LASF5
	.uleb128 0x7
	.byte	0x1
	.byte	0x6
	.long	.LASF6
	.uleb128 0x7
	.byte	0x2
	.byte	0x5
	.long	.LASF7
	.uleb128 0x1b
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x7
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0xa
	.long	0x79
	.uleb128 0x7
	.byte	0x1
	.byte	0x6
	.long	.LASF9
	.uleb128 0x1c
	.long	0x79
	.uleb128 0xa
	.long	0x80
	.uleb128 0x1d
	.long	0x85
	.uleb128 0xe
	.long	.LASF11
	.byte	0x5
	.byte	0x4
	.byte	0x10
	.long	0x9b
	.uleb128 0xa
	.long	0xa0
	.uleb128 0x13
	.long	0xab
	.uleb128 0x8
	.long	0x66
	.byte	0
	.uleb128 0xb
	.long	0x66
	.long	0xbc
	.uleb128 0x1e
	.long	0x3a
	.value	0x400
	.byte	0
	.uleb128 0x14
	.long	.LASF12
	.byte	0x8
	.long	0xab
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.uleb128 0x14
	.long	.LASF13
	.byte	0x9
	.long	0xab
	.uleb128 0x9
	.byte	0x3
	.quad	data2
	.uleb128 0xe
	.long	.LASF14
	.byte	0x1
	.byte	0x93
	.byte	0x10
	.long	0xf0
	.uleb128 0xa
	.long	0xf5
	.uleb128 0x13
	.long	0x10a
	.uleb128 0x8
	.long	0x10a
	.uleb128 0x8
	.long	0x10a
	.uleb128 0x8
	.long	0x66
	.byte	0
	.uleb128 0xa
	.long	0x66
	.uleb128 0xb
	.long	0xe4
	.long	0x11f
	.uleb128 0xf
	.long	0x3a
	.byte	0x8
	.byte	0
	.uleb128 0x10
	.long	.LASF15
	.byte	0x98
	.byte	0x11
	.long	0x10f
	.uleb128 0x9
	.byte	0x3
	.quad	copier
	.uleb128 0xb
	.long	0x74
	.long	0x144
	.uleb128 0xf
	.long	0x3a
	.byte	0x8
	.byte	0
	.uleb128 0x10
	.long	.LASF16
	.byte	0xa0
	.byte	0xe
	.long	0x134
	.uleb128 0x9
	.byte	0x3
	.quad	test_descr
	.uleb128 0x1f
	.string	"idx"
	.byte	0x1
	.byte	0xad
	.byte	0x5
	.long	0x66
	.uleb128 0x9
	.byte	0x3
	.quad	idx
	.uleb128 0xe
	.long	.LASF17
	.byte	0x1
	.byte	0xc8
	.byte	0x10
	.long	0x9b
	.uleb128 0xb
	.long	0x16f
	.long	0x18b
	.uleb128 0xf
	.long	0x3a
	.byte	0x3
	.byte	0
	.uleb128 0x10
	.long	.LASF18
	.byte	0xca
	.byte	0x11
	.long	0x17b
	.uleb128 0x9
	.byte	0x3
	.quad	case_fun
	.uleb128 0xb
	.long	0x74
	.long	0x1b0
	.uleb128 0xf
	.long	0x3a
	.byte	0x3
	.byte	0
	.uleb128 0x10
	.long	.LASF19
	.byte	0xd1
	.byte	0xe
	.long	0x1a0
	.uleb128 0x9
	.byte	0x3
	.quad	case_descr
	.uleb128 0x15
	.long	.LASF20
	.byte	0x3
	.byte	0x5f
	.byte	0xc
	.long	0x66
	.long	0x1e1
	.uleb128 0x8
	.long	0x66
	.uleb128 0x8
	.long	0x85
	.uleb128 0x16
	.byte	0
	.uleb128 0x15
	.long	.LASF21
	.byte	0x5
	.byte	0x11
	.byte	0x8
	.long	0x1fc
	.long	0x1fc
	.uleb128 0x8
	.long	0x8f
	.uleb128 0x8
	.long	0x66
	.byte	0
	.uleb128 0x7
	.byte	0x8
	.byte	0x4
	.long	.LASF22
	.uleb128 0x20
	.long	.LASF35
	.byte	0x1
	.byte	0xe5
	.byte	0x5
	.long	0x66
	.quad	.LFB42
	.quad	.LFE42-.LFB42
	.uleb128 0x1
	.byte	0x9c
	.long	0x262
	.uleb128 0x2
	.string	"i"
	.byte	0xe7
	.byte	0x9
	.long	0x66
	.long	.LLST46
	.long	.LVUS46
	.uleb128 0x2
	.string	"c"
	.byte	0xe7
	.byte	0xc
	.long	0x66
	.long	.LLST47
	.long	.LVUS47
	.uleb128 0xc
	.quad	.LVL123
	.long	0x262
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
	.uleb128 0x4
	.long	.LASF23
	.byte	0xda
	.quad	.LFB41
	.quad	.LFE41-.LFB41
	.uleb128 0x1
	.byte	0x9c
	.long	0x3a2
	.uleb128 0x3
	.string	"i"
	.byte	0xda
	.byte	0x1a
	.long	0x66
	.long	.LLST34
	.long	.LVUS34
	.uleb128 0x3
	.string	"c"
	.byte	0xda
	.byte	0x21
	.long	0x66
	.long	.LLST35
	.long	.LVUS35
	.uleb128 0x2
	.string	"cpe"
	.byte	0xdc
	.byte	0xc
	.long	0x1fc
	.long	.LLST36
	.long	.LVUS36
	.uleb128 0x21
	.long	0xa35
	.quad	.LBI12
	.byte	.LVU223
	.long	.LLRL37
	.byte	0x1
	.byte	0xdd
	.byte	0x5
	.long	0x326
	.uleb128 0xd
	.long	0xa44
	.long	.LLST38
	.long	.LVUS38
	.uleb128 0xc
	.quad	.LVL93
	.long	0x1c5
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
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x15
	.byte	0x76
	.sleb128 0
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x33
	.byte	0x24
	.byte	0x3
	.quad	test_descr
	.byte	0x22
	.byte	0x6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0xf
	.byte	0x73
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x3
	.quad	case_descr
	.byte	0x22
	.byte	0x6
	.byte	0
	.byte	0
	.uleb128 0x22
	.long	0xa35
	.quad	.LBI18
	.byte	.LVU237
	.quad	.LBB18
	.quad	.LBE18-.LBB18
	.byte	0x1
	.byte	0xe2
	.byte	0x5
	.long	0x379
	.uleb128 0xd
	.long	0xa44
	.long	.LLST39
	.long	.LVUS39
	.uleb128 0xc
	.quad	.LVL95
	.long	0x1c5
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
	.uleb128 0xc
	.quad	.LVL94
	.long	0x1e1
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0xf
	.byte	0x73
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x3
	.quad	case_fun
	.byte	0x22
	.byte	0x6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.byte	0
	.uleb128 0x4
	.long	.LASF24
	.byte	0xc0
	.quad	.LFB40
	.quad	.LFE40-.LFB40
	.uleb128 0x1
	.byte	0x9c
	.long	0x3fb
	.uleb128 0x3
	.string	"n"
	.byte	0xc0
	.byte	0x18
	.long	0x66
	.long	.LLST26
	.long	.LVUS26
	.uleb128 0x11
	.quad	.LVL83
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	data2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0x4
	.long	.LASF25
	.byte	0xbb
	.quad	.LFB39
	.quad	.LFE39-.LFB39
	.uleb128 0x1
	.byte	0x9c
	.long	0x454
	.uleb128 0x3
	.string	"n"
	.byte	0xbb
	.byte	0x18
	.long	0x66
	.long	.LLST25
	.long	.LVUS25
	.uleb128 0x11
	.quad	.LVL80
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	data+4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0x4
	.long	.LASF26
	.byte	0xb6
	.quad	.LFB38
	.quad	.LFE38-.LFB38
	.uleb128 0x1
	.byte	0x9c
	.long	0x4ad
	.uleb128 0x3
	.string	"n"
	.byte	0xb6
	.byte	0x18
	.long	0x66
	.long	.LLST24
	.long	.LVUS24
	.uleb128 0x11
	.quad	.LVL77
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	data+4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0x4
	.long	.LASF27
	.byte	0xb1
	.quad	.LFB37
	.quad	.LFE37-.LFB37
	.uleb128 0x1
	.byte	0x9c
	.long	0x506
	.uleb128 0x3
	.string	"n"
	.byte	0xb1
	.byte	0x18
	.long	0x66
	.long	.LLST23
	.long	.LVUS23
	.uleb128 0x11
	.quad	.LVL74
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	data
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0
	.byte	0
	.uleb128 0x4
	.long	.LASF28
	.byte	0x85
	.quad	.LFB36
	.quad	.LFE36-.LFB36
	.uleb128 0x1
	.byte	0x9c
	.long	0x572
	.uleb128 0x3
	.string	"src"
	.byte	0x85
	.byte	0x20
	.long	0x10a
	.long	.LLST20
	.long	.LVUS20
	.uleb128 0x5
	.long	.LASF29
	.byte	0x85
	.byte	0x2a
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x6
	.string	"n"
	.byte	0x85
	.byte	0x34
	.long	0x66
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.string	"i"
	.byte	0x87
	.byte	0x9
	.long	0x66
	.long	.LLST21
	.long	.LVUS21
	.uleb128 0x2
	.string	"len"
	.byte	0x88
	.byte	0x9
	.long	0x66
	.long	.LLST22
	.long	.LVUS22
	.byte	0
	.uleb128 0x4
	.long	.LASF30
	.byte	0x78
	.quad	.LFB35
	.quad	.LFE35-.LFB35
	.uleb128 0x1
	.byte	0x9c
	.long	0x5de
	.uleb128 0x3
	.string	"src"
	.byte	0x78
	.byte	0x20
	.long	0x10a
	.long	.LLST17
	.long	.LVUS17
	.uleb128 0x5
	.long	.LASF29
	.byte	0x78
	.byte	0x2a
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x6
	.string	"n"
	.byte	0x78
	.byte	0x34
	.long	0x66
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.string	"i"
	.byte	0x7a
	.byte	0x9
	.long	0x66
	.long	.LLST18
	.long	.LVUS18
	.uleb128 0x2
	.string	"len"
	.byte	0x7b
	.byte	0x9
	.long	0x66
	.long	.LLST19
	.long	.LVUS19
	.byte	0
	.uleb128 0x4
	.long	.LASF31
	.byte	0x6a
	.quad	.LFB34
	.quad	.LFE34-.LFB34
	.uleb128 0x1
	.byte	0x9c
	.long	0x656
	.uleb128 0x3
	.string	"src"
	.byte	0x6a
	.byte	0x1f
	.long	0x10a
	.long	.LLST12
	.long	.LVUS12
	.uleb128 0x17
	.long	.LASF29
	.byte	0x6a
	.byte	0x29
	.long	0x10a
	.long	.LLST13
	.long	.LVUS13
	.uleb128 0x3
	.string	"n"
	.byte	0x6a
	.byte	0x33
	.long	0x66
	.long	.LLST14
	.long	.LVUS14
	.uleb128 0x2
	.string	"i"
	.byte	0x6c
	.byte	0x9
	.long	0x66
	.long	.LLST15
	.long	.LVUS15
	.uleb128 0x2
	.string	"len"
	.byte	0x6d
	.byte	0x9
	.long	0x66
	.long	.LLST16
	.long	.LVUS16
	.byte	0
	.uleb128 0x4
	.long	.LASF32
	.byte	0x5e
	.quad	.LFB33
	.quad	.LFE33-.LFB33
	.uleb128 0x1
	.byte	0x9c
	.long	0x6c2
	.uleb128 0x3
	.string	"src"
	.byte	0x5e
	.byte	0x20
	.long	0x10a
	.long	.LLST9
	.long	.LVUS9
	.uleb128 0x5
	.long	.LASF29
	.byte	0x5e
	.byte	0x2a
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x6
	.string	"n"
	.byte	0x5e
	.byte	0x34
	.long	0x66
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.string	"i"
	.byte	0x60
	.byte	0x9
	.long	0x66
	.long	.LLST10
	.long	.LVUS10
	.uleb128 0x2
	.string	"len"
	.byte	0x61
	.byte	0x9
	.long	0x66
	.long	.LLST11
	.long	.LVUS11
	.byte	0
	.uleb128 0x4
	.long	.LASF33
	.byte	0x52
	.quad	.LFB32
	.quad	.LFE32-.LFB32
	.uleb128 0x1
	.byte	0x9c
	.long	0x72e
	.uleb128 0x3
	.string	"src"
	.byte	0x52
	.byte	0x1f
	.long	0x10a
	.long	.LLST6
	.long	.LVUS6
	.uleb128 0x5
	.long	.LASF29
	.byte	0x52
	.byte	0x29
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x6
	.string	"n"
	.byte	0x52
	.byte	0x33
	.long	0x66
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.string	"i"
	.byte	0x54
	.byte	0x9
	.long	0x66
	.long	.LLST7
	.long	.LVUS7
	.uleb128 0x2
	.string	"len"
	.byte	0x55
	.byte	0x9
	.long	0x66
	.long	.LLST8
	.long	.LVUS8
	.byte	0
	.uleb128 0x4
	.long	.LASF34
	.byte	0x4c
	.quad	.LFB31
	.quad	.LFE31-.LFB31
	.uleb128 0x1
	.byte	0x9c
	.long	0x7e8
	.uleb128 0x3
	.string	"src"
	.byte	0x4c
	.byte	0x1c
	.long	0x10a
	.long	.LLST27
	.long	.LVUS27
	.uleb128 0x17
	.long	.LASF29
	.byte	0x4c
	.byte	0x26
	.long	0x10a
	.long	.LLST28
	.long	.LVUS28
	.uleb128 0x3
	.string	"n"
	.byte	0x4c
	.byte	0x30
	.long	0x66
	.long	.LLST29
	.long	.LVUS29
	.uleb128 0x23
	.long	0xa01
	.quad	.LBI8
	.byte	.LVU211
	.long	.LLRL30
	.byte	0x1
	.byte	0x4e
	.byte	0x5
	.uleb128 0xd
	.long	0xa28
	.long	.LLST31
	.long	.LVUS31
	.uleb128 0xd
	.long	0xa1c
	.long	.LLST32
	.long	.LVUS32
	.uleb128 0xd
	.long	0xa10
	.long	.LLST33
	.long	.LVUS33
	.uleb128 0xc
	.quad	.LVL88
	.long	0xa52
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0xb
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x32
	.byte	0x24
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x9
	.long	.LASF36
	.byte	0x44
	.quad	.LFB30
	.quad	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0x841
	.uleb128 0x6
	.string	"src"
	.byte	0x44
	.byte	0x17
	.long	0x10a
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x5
	.long	.LASF29
	.byte	0x44
	.byte	0x21
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.string	"n"
	.byte	0x44
	.byte	0x2b
	.long	0x66
	.long	.LLST4
	.long	.LVUS4
	.uleb128 0x2
	.string	"i"
	.byte	0x46
	.byte	0x9
	.long	0x66
	.long	.LLST5
	.long	.LVUS5
	.byte	0
	.uleb128 0x9
	.long	.LASF37
	.byte	0x3c
	.quad	.LFB29
	.quad	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0x89a
	.uleb128 0x6
	.string	"src"
	.byte	0x3c
	.byte	0x16
	.long	0x10a
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x5
	.long	.LASF29
	.byte	0x3c
	.byte	0x20
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.string	"n"
	.byte	0x3c
	.byte	0x2a
	.long	0x66
	.long	.LLST2
	.long	.LVUS2
	.uleb128 0x2
	.string	"i"
	.byte	0x3e
	.byte	0x9
	.long	0x66
	.long	.LLST3
	.long	.LVUS3
	.byte	0
	.uleb128 0x9
	.long	.LASF38
	.byte	0x2e
	.quad	.LFB28
	.quad	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0x8fa
	.uleb128 0x5
	.long	.LASF29
	.byte	0x2e
	.byte	0x19
	.long	0x10a
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.string	"n"
	.byte	0x2e
	.byte	0x23
	.long	0x66
	.long	.LLST43
	.long	.LVUS43
	.uleb128 0x2
	.string	"i"
	.byte	0x2f
	.byte	0x9
	.long	0x66
	.long	.LLST44
	.long	.LVUS44
	.uleb128 0x24
	.long	.LASF39
	.byte	0x1
	.byte	0x30
	.byte	0x9
	.long	0x66
	.long	.LLST45
	.long	.LVUS45
	.byte	0
	.uleb128 0x9
	.long	.LASF40
	.byte	0x25
	.quad	.LFB27
	.quad	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x940
	.uleb128 0x5
	.long	.LASF29
	.byte	0x25
	.byte	0x17
	.long	0x10a
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x6
	.string	"n"
	.byte	0x25
	.byte	0x21
	.long	0x66
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x2
	.string	"i"
	.byte	0x26
	.byte	0x9
	.long	0x66
	.long	.LLST42
	.long	.LVUS42
	.byte	0
	.uleb128 0x9
	.long	.LASF41
	.byte	0x1b
	.quad	.LFB26
	.quad	.LFE26-.LFB26
	.uleb128 0x1
	.byte	0x9c
	.long	0x999
	.uleb128 0x6
	.string	"src"
	.byte	0x1b
	.byte	0x16
	.long	0x10a
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x5
	.long	.LASF29
	.byte	0x1b
	.byte	0x20
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.string	"n"
	.byte	0x1b
	.byte	0x2a
	.long	0x66
	.long	.LLST40
	.long	.LVUS40
	.uleb128 0x2
	.string	"i"
	.byte	0x1d
	.byte	0x9
	.long	0x66
	.long	.LLST41
	.long	.LVUS41
	.byte	0
	.uleb128 0x9
	.long	.LASF42
	.byte	0xd
	.quad	.LFB25
	.quad	.LFE25-.LFB25
	.uleb128 0x1
	.byte	0x9c
	.long	0xa01
	.uleb128 0x6
	.string	"src"
	.byte	0xd
	.byte	0x16
	.long	0x10a
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x5
	.long	.LASF29
	.byte	0xd
	.byte	0x20
	.long	0x10a
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x6
	.string	"n"
	.byte	0xd
	.byte	0x2a
	.long	0x66
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.string	"cnt"
	.byte	0xf
	.byte	0x9
	.long	0x66
	.long	.LLST0
	.long	.LVUS0
	.uleb128 0x2
	.string	"val"
	.byte	0x10
	.byte	0x9
	.long	0x66
	.long	.LLST1
	.long	.LVUS1
	.byte	0
	.uleb128 0x18
	.long	.LASF46
	.byte	0x2
	.byte	0x39
	.long	0x48
	.long	0xa35
	.uleb128 0x12
	.long	.LASF43
	.byte	0x2
	.byte	0x39
	.byte	0x1
	.long	0x48
	.uleb128 0x12
	.long	.LASF44
	.byte	0x2
	.byte	0x39
	.byte	0x1
	.long	0x66
	.uleb128 0x12
	.long	.LASF45
	.byte	0x2
	.byte	0x39
	.byte	0x1
	.long	0x2e
	.byte	0
	.uleb128 0x18
	.long	.LASF47
	.byte	0x3
	.byte	0x6e
	.long	0x66
	.long	0xa52
	.uleb128 0x12
	.long	.LASF48
	.byte	0x3
	.byte	0x6e
	.byte	0x20
	.long	0x8a
	.uleb128 0x16
	.byte	0
	.uleb128 0x25
	.long	.LASF46
	.long	.LASF50
	.byte	0x6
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
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x4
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
	.uleb128 0x7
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
	.uleb128 0x8
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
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
	.uleb128 0xe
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
	.uleb128 0xf
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x10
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
	.uleb128 0x11
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.uleb128 0x13
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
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
	.sleb128 5
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x15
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
	.uleb128 0x16
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x17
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
	.uleb128 0x18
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
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 3
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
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
	.uleb128 0x1a
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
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
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x1f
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
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x22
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
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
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
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x24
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
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x25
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
.LVUS46:
	.uleb128 .LVU291
	.uleb128 .LVU293
	.uleb128 .LVU293
	.uleb128 .LVU303
.LLST46:
	.byte	0x4
	.uleb128 .LVL118-.Ltext0
	.uleb128 .LVL119-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL119-.Ltext0
	.uleb128 .LVL126-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS47:
	.uleb128 .LVU293
	.uleb128 .LVU295
	.uleb128 .LVU295
	.uleb128 .LVU297
	.uleb128 .LVU297
	.uleb128 .LVU302
.LLST47:
	.byte	0x4
	.uleb128 .LVL119-.Ltext0
	.uleb128 .LVL121-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL121-.Ltext0
	.uleb128 .LVL122-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL122-.Ltext0
	.uleb128 .LVL125-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS34:
	.uleb128 0
	.uleb128 .LVU230
	.uleb128 .LVU230
	.uleb128 .LVU243
	.uleb128 .LVU243
	.uleb128 0
.LLST34:
	.byte	0x4
	.uleb128 .LVL89-.Ltext0
	.uleb128 .LVL92-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL92-.Ltext0
	.uleb128 .LVL97-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL97-.Ltext0
	.uleb128 .LFE41-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS35:
	.uleb128 0
	.uleb128 .LVU229
	.uleb128 .LVU229
	.uleb128 .LVU242
	.uleb128 .LVU242
	.uleb128 0
.LLST35:
	.byte	0x4
	.uleb128 .LVL89-.Ltext0
	.uleb128 .LVL91-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL91-.Ltext0
	.uleb128 .LVL96-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL96-.Ltext0
	.uleb128 .LFE41-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS36:
	.uleb128 .LVU236
	.uleb128 .LVU240
.LLST36:
	.byte	0x4
	.uleb128 .LVL94-.Ltext0
	.uleb128 .LVL95-1-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS38:
	.uleb128 .LVU223
	.uleb128 .LVU231
.LLST38:
	.byte	0x4
	.uleb128 .LVL90-.Ltext0
	.uleb128 .LVL93-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC0
	.byte	0x9f
	.byte	0
.LVUS39:
	.uleb128 .LVU237
	.uleb128 .LVU240
.LLST39:
	.byte	0x4
	.uleb128 .LVL94-.Ltext0
	.uleb128 .LVL95-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC1
	.byte	0x9f
	.byte	0
.LVUS26:
	.uleb128 0
	.uleb128 .LVU206
	.uleb128 .LVU206
	.uleb128 .LVU207
	.uleb128 .LVU207
	.uleb128 0
.LLST26:
	.byte	0x4
	.uleb128 .LVL81-.Ltext0
	.uleb128 .LVL82-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL82-.Ltext0
	.uleb128 .LVL83-1-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL83-1-.Ltext0
	.uleb128 .LFE40-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS25:
	.uleb128 0
	.uleb128 .LVU199
	.uleb128 .LVU199
	.uleb128 .LVU200
	.uleb128 .LVU200
	.uleb128 0
.LLST25:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL79-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL79-.Ltext0
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL80-1-.Ltext0
	.uleb128 .LFE39-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS24:
	.uleb128 0
	.uleb128 .LVU192
	.uleb128 .LVU192
	.uleb128 .LVU193
	.uleb128 .LVU193
	.uleb128 0
.LLST24:
	.byte	0x4
	.uleb128 .LVL75-.Ltext0
	.uleb128 .LVL76-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL76-.Ltext0
	.uleb128 .LVL77-1-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL77-1-.Ltext0
	.uleb128 .LFE38-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS23:
	.uleb128 0
	.uleb128 .LVU185
	.uleb128 .LVU185
	.uleb128 .LVU186
	.uleb128 .LVU186
	.uleb128 0
.LLST23:
	.byte	0x4
	.uleb128 .LVL72-.Ltext0
	.uleb128 .LVL73-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL73-.Ltext0
	.uleb128 .LVL74-1-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL74-1-.Ltext0
	.uleb128 .LFE37-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS20:
	.uleb128 0
	.uleb128 .LVU159
	.uleb128 .LVU159
	.uleb128 .LVU179
	.uleb128 .LVU179
	.uleb128 0
.LLST20:
	.byte	0x4
	.uleb128 .LVL61-.Ltext0
	.uleb128 .LVL63-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL63-.Ltext0
	.uleb128 .LVL71-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL71-.Ltext0
	.uleb128 .LFE36-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS21:
	.uleb128 .LVU158
	.uleb128 .LVU160
	.uleb128 .LVU160
	.uleb128 .LVU169
	.uleb128 .LVU169
	.uleb128 .LVU170
	.uleb128 .LVU170
	.uleb128 .LVU172
	.uleb128 .LVU172
	.uleb128 .LVU176
	.uleb128 .LVU176
	.uleb128 .LVU177
	.uleb128 .LVU179
	.uleb128 0
.LLST21:
	.byte	0x4
	.uleb128 .LVL62-.Ltext0
	.uleb128 .LVL64-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL64-.Ltext0
	.uleb128 .LVL65-.Ltext0
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL65-.Ltext0
	.uleb128 .LVL66-.Ltext0
	.uleb128 0xa
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL66-.Ltext0
	.uleb128 .LVL67-.Ltext0
	.uleb128 0xc
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x40
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL67-.Ltext0
	.uleb128 .LVL69-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL69-.Ltext0
	.uleb128 .LVL70-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL71-.Ltext0
	.uleb128 .LFE36-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS22:
	.uleb128 .LVU157
	.uleb128 0
.LLST22:
	.byte	0x4
	.uleb128 .LVL62-.Ltext0
	.uleb128 .LFE36-.Ltext0
	.uleb128 0x3
	.byte	0x71
	.sleb128 -3
	.byte	0x9f
	.byte	0
.LVUS17:
	.uleb128 0
	.uleb128 .LVU134
	.uleb128 .LVU134
	.uleb128 0
.LLST17:
	.byte	0x4
	.uleb128 .LVL52-.Ltext0
	.uleb128 .LVL53-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL53-.Ltext0
	.uleb128 .LFE35-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS18:
	.uleb128 .LVU135
	.uleb128 .LVU137
	.uleb128 .LVU137
	.uleb128 .LVU149
	.uleb128 .LVU149
	.uleb128 .LVU150
	.uleb128 .LVU152
	.uleb128 0
.LLST18:
	.byte	0x4
	.uleb128 .LVL53-.Ltext0
	.uleb128 .LVL54-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL54-.Ltext0
	.uleb128 .LVL58-.Ltext0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL58-.Ltext0
	.uleb128 .LVL59-.Ltext0
	.uleb128 0x3
	.byte	0x72
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL60-.Ltext0
	.uleb128 .LFE35-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS19:
	.uleb128 .LVU134
	.uleb128 0
.LLST19:
	.byte	0x4
	.uleb128 .LVL53-.Ltext0
	.uleb128 .LFE35-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS12:
	.uleb128 0
	.uleb128 .LVU99
	.uleb128 .LVU99
	.uleb128 0
.LLST12:
	.byte	0x4
	.uleb128 .LVL41-.Ltext0
	.uleb128 .LVL42-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LFE34-.Ltext0
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS13:
	.uleb128 0
	.uleb128 .LVU104
	.uleb128 .LVU104
	.uleb128 .LVU128
	.uleb128 .LVU128
	.uleb128 0
.LLST13:
	.byte	0x4
	.uleb128 .LVL41-.Ltext0
	.uleb128 .LVL44-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL44-.Ltext0
	.uleb128 .LVL51-.Ltext0
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LFE34-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS14:
	.uleb128 0
	.uleb128 .LVU103
	.uleb128 .LVU103
	.uleb128 .LVU128
	.uleb128 .LVU128
	.uleb128 0
.LLST14:
	.byte	0x4
	.uleb128 .LVL41-.Ltext0
	.uleb128 .LVL43-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL43-.Ltext0
	.uleb128 .LVL51-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LFE34-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS15:
	.uleb128 .LVU102
	.uleb128 .LVU104
	.uleb128 .LVU104
	.uleb128 .LVU117
	.uleb128 .LVU117
	.uleb128 .LVU118
	.uleb128 .LVU118
	.uleb128 .LVU120
	.uleb128 .LVU120
	.uleb128 .LVU125
	.uleb128 .LVU125
	.uleb128 .LVU126
	.uleb128 .LVU128
	.uleb128 0
.LLST15:
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LVL44-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL44-.Ltext0
	.uleb128 .LVL45-.Ltext0
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x78
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL45-.Ltext0
	.uleb128 .LVL46-.Ltext0
	.uleb128 0xa
	.byte	0x70
	.sleb128 0
	.byte	0x78
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL46-.Ltext0
	.uleb128 .LVL47-.Ltext0
	.uleb128 0xc
	.byte	0x70
	.sleb128 0
	.byte	0x78
	.sleb128 0
	.byte	0x1c
	.byte	0x40
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LVL49-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LFE34-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS16:
	.uleb128 .LVU101
	.uleb128 .LVU103
	.uleb128 .LVU103
	.uleb128 .LVU128
	.uleb128 .LVU128
	.uleb128 0
.LLST16:
	.byte	0x4
	.uleb128 .LVL42-.Ltext0
	.uleb128 .LVL43-.Ltext0
	.uleb128 0x3
	.byte	0x71
	.sleb128 -3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL43-.Ltext0
	.uleb128 .LVL51-.Ltext0
	.uleb128 0x3
	.byte	0x75
	.sleb128 -3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LFE34-.Ltext0
	.uleb128 0x3
	.byte	0x71
	.sleb128 -3
	.byte	0x9f
	.byte	0
.LVUS9:
	.uleb128 0
	.uleb128 .LVU75
	.uleb128 .LVU75
	.uleb128 .LVU96
	.uleb128 .LVU96
	.uleb128 0
.LLST9:
	.byte	0x4
	.uleb128 .LVL31-.Ltext0
	.uleb128 .LVL33-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL33-.Ltext0
	.uleb128 .LVL40-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL40-.Ltext0
	.uleb128 .LFE33-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS10:
	.uleb128 .LVU74
	.uleb128 .LVU76
	.uleb128 .LVU76
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 .LVU82
	.uleb128 .LVU82
	.uleb128 .LVU84
	.uleb128 .LVU84
	.uleb128 .LVU94
	.uleb128 .LVU94
	.uleb128 .LVU95
	.uleb128 .LVU96
	.uleb128 0
.LLST10:
	.byte	0x4
	.uleb128 .LVL32-.Ltext0
	.uleb128 .LVL34-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL34-.Ltext0
	.uleb128 .LVL35-.Ltext0
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL35-.Ltext0
	.uleb128 .LVL36-.Ltext0
	.uleb128 0xa
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x2
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL37-.Ltext0
	.uleb128 0xc
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x38
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x2
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL37-.Ltext0
	.uleb128 .LVL39-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL39-.Ltext0
	.uleb128 .LVL39-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL40-.Ltext0
	.uleb128 .LFE33-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS11:
	.uleb128 .LVU73
	.uleb128 0
.LLST11:
	.byte	0x4
	.uleb128 .LVL32-.Ltext0
	.uleb128 .LFE33-.Ltext0
	.uleb128 0x3
	.byte	0x71
	.sleb128 -1
	.byte	0x9f
	.byte	0
.LVUS6:
	.uleb128 0
	.uleb128 .LVU50
	.uleb128 .LVU50
	.uleb128 0
.LLST6:
	.byte	0x4
	.uleb128 .LVL21-.Ltext0
	.uleb128 .LVL23-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL23-.Ltext0
	.uleb128 .LFE32-.Ltext0
	.uleb128 0x1
	.byte	0x52
	.byte	0
.LVUS7:
	.uleb128 .LVU49
	.uleb128 .LVU50
	.uleb128 .LVU50
	.uleb128 .LVU57
	.uleb128 .LVU57
	.uleb128 .LVU58
	.uleb128 .LVU60
	.uleb128 .LVU65
	.uleb128 .LVU65
	.uleb128 .LVU66
	.uleb128 .LVU68
	.uleb128 0
.LLST7:
	.byte	0x4
	.uleb128 .LVL22-.Ltext0
	.uleb128 .LVL23-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL23-.Ltext0
	.uleb128 .LVL24-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LVL25-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 2
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.Ltext0
	.uleb128 .LVL28-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL28-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.Ltext0
	.uleb128 .LFE32-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS8:
	.uleb128 .LVU48
	.uleb128 0
.LLST8:
	.byte	0x4
	.uleb128 .LVL22-.Ltext0
	.uleb128 .LFE32-.Ltext0
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS27:
	.uleb128 0
	.uleb128 .LVU210
	.uleb128 .LVU210
	.uleb128 0
.LLST27:
	.byte	0x4
	.uleb128 .LVL84-.Ltext0
	.uleb128 .LVL85-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL85-.Ltext0
	.uleb128 .LFE31-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS28:
	.uleb128 0
	.uleb128 .LVU216
	.uleb128 .LVU216
	.uleb128 .LVU217
	.uleb128 .LVU217
	.uleb128 0
.LLST28:
	.byte	0x4
	.uleb128 .LVL84-.Ltext0
	.uleb128 .LVL87-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL87-.Ltext0
	.uleb128 .LVL88-1-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL88-1-.Ltext0
	.uleb128 .LFE31-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS29:
	.uleb128 0
	.uleb128 .LVU215
	.uleb128 .LVU215
	.uleb128 0
.LLST29:
	.byte	0x4
	.uleb128 .LVL84-.Ltext0
	.uleb128 .LVL86-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL86-.Ltext0
	.uleb128 .LFE31-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS31:
	.uleb128 .LVU211
	.uleb128 .LVU215
	.uleb128 .LVU215
	.uleb128 .LVU217
	.uleb128 .LVU217
	.uleb128 .LVU217
.LLST31:
	.byte	0x4
	.uleb128 .LVL85-.Ltext0
	.uleb128 .LVL86-.Ltext0
	.uleb128 0xb
	.byte	0x71
	.sleb128 0
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x32
	.byte	0x24
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL86-.Ltext0
	.uleb128 .LVL88-1-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL88-1-.Ltext0
	.uleb128 .LVL88-.Ltext0
	.uleb128 0xc
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x32
	.byte	0x24
	.byte	0x9f
	.byte	0
.LVUS32:
	.uleb128 .LVU211
	.uleb128 .LVU217
.LLST32:
	.byte	0x4
	.uleb128 .LVL85-.Ltext0
	.uleb128 .LVL88-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS33:
	.uleb128 .LVU211
	.uleb128 .LVU216
	.uleb128 .LVU216
	.uleb128 .LVU217
	.uleb128 .LVU217
	.uleb128 .LVU217
.LLST33:
	.byte	0x4
	.uleb128 .LVL85-.Ltext0
	.uleb128 .LVL87-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL87-.Ltext0
	.uleb128 .LVL88-1-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL88-1-.Ltext0
	.uleb128 .LVL88-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS4:
	.uleb128 0
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 0
.LLST4:
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL16-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL16-.Ltext0
	.uleb128 .LFE30-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS5:
	.uleb128 .LVU35
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU40
	.uleb128 .LVU40
	.uleb128 .LVU41
	.uleb128 .LVU41
	.uleb128 .LVU42
.LLST5:
	.byte	0x4
	.uleb128 .LVL15-.Ltext0
	.uleb128 .LVL17-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL17-.Ltext0
	.uleb128 .LVL18-.Ltext0
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL19-.Ltext0
	.uleb128 0xa
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL19-.Ltext0
	.uleb128 .LVL20-.Ltext0
	.uleb128 0xc
	.byte	0x70
	.sleb128 0
	.byte	0x74
	.sleb128 0
	.byte	0x1c
	.byte	0x34
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU30
	.uleb128 .LVU30
	.uleb128 0
.LLST2:
	.byte	0x4
	.uleb128 .LVL8-.Ltext0
	.uleb128 .LVL13-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL13-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 .LVU22
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 .LVU29
.LLST3:
	.byte	0x4
	.uleb128 .LVL9-.Ltext0
	.uleb128 .LVL10-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.Ltext0
	.uleb128 .LVL11-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL11-.Ltext0
	.uleb128 .LVL12-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS43:
	.uleb128 0
	.uleb128 .LVU274
	.uleb128 .LVU274
	.uleb128 .LVU275
	.uleb128 .LVU275
	.uleb128 0
.LLST43:
	.byte	0x4
	.uleb128 .LVL110-.Ltext0
	.uleb128 .LVL112-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL112-.Ltext0
	.uleb128 .LVL113-.Ltext0
	.uleb128 0x3
	.byte	0x74
	.sleb128 4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL113-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS44:
	.uleb128 .LVU273
	.uleb128 .LVU276
	.uleb128 .LVU276
	.uleb128 .LVU285
	.uleb128 .LVU285
	.uleb128 .LVU286
	.uleb128 .LVU286
	.uleb128 .LVU287
.LLST44:
	.byte	0x4
	.uleb128 .LVL111-.Ltext0
	.uleb128 .LVL114-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL114-.Ltext0
	.uleb128 .LVL115-.Ltext0
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x75
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL115-.Ltext0
	.uleb128 .LVL116-.Ltext0
	.uleb128 0xa
	.byte	0x70
	.sleb128 0
	.byte	0x75
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x4
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL116-.Ltext0
	.uleb128 .LVL117-.Ltext0
	.uleb128 0xc
	.byte	0x70
	.sleb128 0
	.byte	0x75
	.sleb128 0
	.byte	0x1c
	.byte	0x40
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x4
	.byte	0x9f
	.byte	0
.LVUS45:
	.uleb128 .LVU272
	.uleb128 .LVU274
	.uleb128 .LVU274
	.uleb128 .LVU275
	.uleb128 .LVU275
	.uleb128 0
.LLST45:
	.byte	0x4
	.uleb128 .LVL111-.Ltext0
	.uleb128 .LVL112-.Ltext0
	.uleb128 0x3
	.byte	0x74
	.sleb128 -3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL112-.Ltext0
	.uleb128 .LVL113-.Ltext0
	.uleb128 0x3
	.byte	0x74
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL113-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x6
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x33
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS42:
	.uleb128 .LVU261
	.uleb128 .LVU262
	.uleb128 .LVU262
	.uleb128 .LVU265
	.uleb128 .LVU265
	.uleb128 .LVU266
	.uleb128 .LVU266
	.uleb128 .LVU267
.LLST42:
	.byte	0x4
	.uleb128 .LVL105-.Ltext0
	.uleb128 .LVL106-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL106-.Ltext0
	.uleb128 .LVL107-.Ltext0
	.uleb128 0x8
	.byte	0x70
	.sleb128 0
	.byte	0x75
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL107-.Ltext0
	.uleb128 .LVL108-.Ltext0
	.uleb128 0xa
	.byte	0x70
	.sleb128 0
	.byte	0x75
	.sleb128 0
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL108-.Ltext0
	.uleb128 .LVL109-.Ltext0
	.uleb128 0xc
	.byte	0x70
	.sleb128 0
	.byte	0x75
	.sleb128 0
	.byte	0x1c
	.byte	0x34
	.byte	0x1c
	.byte	0x32
	.byte	0x25
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS40:
	.uleb128 0
	.uleb128 .LVU256
	.uleb128 .LVU256
	.uleb128 0
.LLST40:
	.byte	0x4
	.uleb128 .LVL98-.Ltext0
	.uleb128 .LVL103-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL103-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS41:
	.uleb128 .LVU248
	.uleb128 .LVU250
	.uleb128 .LVU250
	.uleb128 .LVU254
	.uleb128 .LVU254
	.uleb128 .LVU255
.LLST41:
	.byte	0x4
	.uleb128 .LVL99-.Ltext0
	.uleb128 .LVL100-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL100-.Ltext0
	.uleb128 .LVL101-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL101-.Ltext0
	.uleb128 .LVL102-.Ltext0
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS0:
	.uleb128 .LVU3
	.uleb128 .LVU7
	.uleb128 .LVU7
	.uleb128 0
.LLST0:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL2-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x1
	.byte	0x52
	.byte	0
.LVUS1:
	.uleb128 .LVU4
	.uleb128 .LVU9
	.uleb128 .LVU9
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU17
.LLST1:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL3-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL3-.Ltext0
	.uleb128 .LVL4-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL4-.Ltext0
	.uleb128 .LVL5-.Ltext0
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL5-.Ltext0
	.uleb128 .LVL7-.Ltext0
	.uleb128 0x1
	.byte	0x50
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
.LLRL30:
	.byte	0x4
	.uleb128 .LBB8-.Ltext0
	.uleb128 .LBE8-.Ltext0
	.byte	0x4
	.uleb128 .LBB11-.Ltext0
	.uleb128 .LBE11-.Ltext0
	.byte	0
.LLRL37:
	.byte	0x4
	.uleb128 .LBB12-.Ltext0
	.uleb128 .LBE12-.Ltext0
	.byte	0x4
	.uleb128 .LBB16-.Ltext0
	.uleb128 .LBE16-.Ltext0
	.byte	0x4
	.uleb128 .LBB17-.Ltext0
	.uleb128 .LBE17-.Ltext0
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF48:
	.string	"__fmt"
.LASF33:
	.string	"array_copy_2"
.LASF31:
	.string	"array_copy_4"
.LASF30:
	.string	"array_clear_3"
.LASF40:
	.string	"clear_array"
.LASF37:
	.string	"array_copy"
.LASF49:
	.string	"GNU C17 11.3.0 -msse4 -mfpmath=sse -m64 -mtune=generic -march=x86-64 -g -O1 -fno-inline -fno-optimize-sibling-calls -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection"
.LASF32:
	.string	"array_clear_2"
.LASF20:
	.string	"__printf_chk"
.LASF28:
	.string	"array_clear_4"
.LASF27:
	.string	"test2a"
.LASF25:
	.string	"test2c"
.LASF26:
	.string	"test2b"
.LASF12:
	.string	"data"
.LASF29:
	.string	"dest"
.LASF24:
	.string	"test2d"
.LASF4:
	.string	"unsigned char"
.LASF43:
	.string	"__dest"
.LASF50:
	.string	"__builtin_memset"
.LASF38:
	.string	"clear_array_4"
.LASF5:
	.string	"short unsigned int"
.LASF10:
	.string	"size_t"
.LASF19:
	.string	"case_descr"
.LASF13:
	.string	"data2"
.LASF23:
	.string	"run_test"
.LASF46:
	.string	"memset"
.LASF22:
	.string	"double"
.LASF35:
	.string	"main"
.LASF18:
	.string	"case_fun"
.LASF2:
	.string	"long unsigned int"
.LASF3:
	.string	"unsigned int"
.LASF17:
	.string	"test_fun"
.LASF9:
	.string	"char"
.LASF44:
	.string	"__ch"
.LASF39:
	.string	"limit"
.LASF14:
	.string	"copy_fun"
.LASF34:
	.string	"mem_clear"
.LASF11:
	.string	"elem_fun_t"
.LASF47:
	.string	"printf"
.LASF42:
	.string	"write_read"
.LASF7:
	.string	"short int"
.LASF45:
	.string	"__len"
.LASF16:
	.string	"test_descr"
.LASF8:
	.string	"long int"
.LASF36:
	.string	"array_clear"
.LASF6:
	.string	"signed char"
.LASF41:
	.string	"copy_array"
.LASF15:
	.string	"copier"
.LASF21:
	.string	"find_cpe"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"copy.c"
.LASF1:
	.string	"/home/inline/cex/code/code-all/opt"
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
