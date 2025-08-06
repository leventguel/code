	.file	"list.c"
	.text
.Ltext0:
	.file 0 "/home/inline/cex/code/code-all/opt" "list.c"
	.globl	list_len
	.type	list_len, @function
list_len:
.LVL0:
.LFB14:
	.file 1 "list.c"
	.loc 1 30 27 view -0
	.cfi_startproc
	.loc 1 30 27 is_stmt 0 view .LVU1
	endbr64
	.loc 1 31 5 is_stmt 1 view .LVU2
.LVL1:
	.loc 1 32 5 view .LVU3
	.loc 1 32 12 view .LVU4
	testq	%rdi, %rdi
	je	.L4
	.loc 1 31 9 is_stmt 0 view .LVU5
	movl	$0, %eax
.LVL2:
.L3:
	.loc 1 33 7 is_stmt 1 view .LVU6
	.loc 1 33 10 is_stmt 0 view .LVU7
	addl	$1, %eax
.LVL3:
	.loc 1 34 7 is_stmt 1 view .LVU8
	.loc 1 34 10 is_stmt 0 view .LVU9
	movq	(%rdi), %rdi
.LVL4:
	.loc 1 32 12 is_stmt 1 view .LVU10
	testq	%rdi, %rdi
	jne	.L3
	ret
.LVL5:
.L4:
	.loc 1 31 9 is_stmt 0 view .LVU11
	movl	$0, %eax
	.loc 1 36 5 is_stmt 1 view .LVU12
	.loc 1 37 1 is_stmt 0 view .LVU13
	ret
	.cfi_endproc
.LFE14:
	.size	list_len, .-list_len
	.globl	list_len_clear
	.type	list_len_clear, @function
list_len_clear:
.LVL6:
.LFB15:
	.loc 1 41 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 41 1 is_stmt 0 view .LVU15
	endbr64
	.loc 1 42 5 is_stmt 1 view .LVU16
.LVL7:
	.loc 1 43 5 view .LVU17
	.loc 1 43 11 view .LVU18
	testq	%rdi, %rdi
	je	.L9
	.loc 1 42 9 is_stmt 0 view .LVU19
	movl	$0, %eax
.LVL8:
.L8:
	.loc 1 44 2 is_stmt 1 view .LVU20
	.loc 1 44 11 is_stmt 0 view .LVU21
	movl	$0, 8(%rdi)
	.loc 1 45 2 is_stmt 1 view .LVU22
	.loc 1 45 5 is_stmt 0 view .LVU23
	movq	(%rdi), %rdi
.LVL9:
	.loc 1 46 2 is_stmt 1 view .LVU24
	.loc 1 46 5 is_stmt 0 view .LVU25
	addl	$1, %eax
.LVL10:
	.loc 1 43 11 is_stmt 1 view .LVU26
	testq	%rdi, %rdi
	jne	.L8
	ret
.LVL11:
.L9:
	.loc 1 42 9 is_stmt 0 view .LVU27
	movl	$0, %eax
	.loc 1 48 5 is_stmt 1 view .LVU28
	.loc 1 49 1 is_stmt 0 view .LVU29
	ret
	.cfi_endproc
.LFE15:
	.size	list_len_clear, .-list_len_clear
	.globl	list_sum_clear
	.type	list_sum_clear, @function
list_sum_clear:
.LVL12:
.LFB16:
	.loc 1 52 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 52 1 is_stmt 0 view .LVU31
	endbr64
	.loc 1 53 5 is_stmt 1 view .LVU32
.LVL13:
	.loc 1 54 5 view .LVU33
	.loc 1 54 11 view .LVU34
	testq	%rdi, %rdi
	je	.L14
	.loc 1 53 9 is_stmt 0 view .LVU35
	movl	$0, %eax
.LVL14:
.L13:
	.loc 1 55 2 is_stmt 1 view .LVU36
	.loc 1 55 6 is_stmt 0 view .LVU37
	addl	8(%rdi), %eax
.LVL15:
	.loc 1 56 2 is_stmt 1 view .LVU38
	.loc 1 56 11 is_stmt 0 view .LVU39
	movl	$0, 8(%rdi)
	.loc 1 57 2 is_stmt 1 view .LVU40
	.loc 1 57 5 is_stmt 0 view .LVU41
	movq	(%rdi), %rdi
.LVL16:
	.loc 1 54 11 is_stmt 1 view .LVU42
	testq	%rdi, %rdi
	jne	.L13
	ret
.LVL17:
.L14:
	.loc 1 53 9 is_stmt 0 view .LVU43
	movl	$0, %eax
	.loc 1 59 5 is_stmt 1 view .LVU44
	.loc 1 60 1 is_stmt 0 view .LVU45
	ret
	.cfi_endproc
.LFE16:
	.size	list_sum_clear, .-list_sum_clear
	.globl	list_sum
	.type	list_sum, @function
list_sum:
.LVL18:
.LFB17:
	.loc 1 65 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 65 1 is_stmt 0 view .LVU47
	endbr64
	.loc 1 66 5 is_stmt 1 view .LVU48
.LVL19:
	.loc 1 68 5 view .LVU49
	.loc 1 68 12 view .LVU50
	testq	%rdi, %rdi
	je	.L19
	.loc 1 66 9 is_stmt 0 view .LVU51
	movl	$0, %eax
.LVL20:
.L18:
	.loc 1 69 2 is_stmt 1 discriminator 2 view .LVU52
	.loc 1 69 6 is_stmt 0 discriminator 2 view .LVU53
	addl	8(%rdi), %eax
.LVL21:
	.loc 1 68 19 is_stmt 1 discriminator 2 view .LVU54
	movq	(%rdi), %rdi
.LVL22:
	.loc 1 68 12 discriminator 2 view .LVU55
	testq	%rdi, %rdi
	jne	.L18
	ret
.LVL23:
.L19:
	.loc 1 66 9 is_stmt 0 view .LVU56
	movl	$0, %eax
	.loc 1 70 5 is_stmt 1 view .LVU57
	.loc 1 71 1 is_stmt 0 view .LVU58
	ret
	.cfi_endproc
.LFE17:
	.size	list_sum, .-list_sum
	.globl	list_sum2
	.type	list_sum2, @function
list_sum2:
.LVL24:
.LFB18:
	.loc 1 76 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 76 1 is_stmt 0 view .LVU60
	endbr64
	.loc 1 77 5 is_stmt 1 view .LVU61
.LVL25:
	.loc 1 78 5 view .LVU62
	.loc 1 80 5 view .LVU63
	.loc 1 80 12 view .LVU64
	testq	%rdi, %rdi
	je	.L24
	.loc 1 77 9 is_stmt 0 view .LVU65
	movl	$0, %eax
.LVL26:
.L23:
	.loc 1 81 2 is_stmt 1 view .LVU66
	.loc 1 82 2 view .LVU67
	movq	%rdi, %rdx
	.loc 1 82 5 is_stmt 0 view .LVU68
	movq	(%rdi), %rdi
.LVL27:
	.loc 1 83 2 is_stmt 1 view .LVU69
	.loc 1 83 6 is_stmt 0 view .LVU70
	addl	8(%rdx), %eax
.LVL28:
	.loc 1 80 12 is_stmt 1 view .LVU71
	testq	%rdi, %rdi
	jne	.L23
	ret
.LVL29:
.L24:
	.loc 1 77 9 is_stmt 0 view .LVU72
	movl	$0, %eax
	.loc 1 85 5 is_stmt 1 view .LVU73
	.loc 1 86 1 is_stmt 0 view .LVU74
	ret
	.cfi_endproc
.LFE18:
	.size	list_sum2, .-list_sum2
	.globl	pipe_sum2
	.type	pipe_sum2, @function
pipe_sum2:
.LVL30:
.LFB19:
	.loc 1 90 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 90 1 is_stmt 0 view .LVU76
	endbr64
	.loc 1 91 5 is_stmt 1 view .LVU77
.LVL31:
	.loc 1 92 5 view .LVU78
	.loc 1 93 5 view .LVU79
	.loc 1 93 12 view .LVU80
	testq	%rdi, %rdi
	je	.L29
	.loc 1 91 9 is_stmt 0 view .LVU81
	movl	$0, %eax
.LVL32:
.L28:
	.loc 1 94 2 is_stmt 1 view .LVU82
	movq	%rdi, %rdx
	.loc 1 94 7 is_stmt 0 view .LVU83
	movq	(%rdi), %rdi
.LVL33:
	.loc 1 95 2 is_stmt 1 view .LVU84
	.loc 1 95 6 is_stmt 0 view .LVU85
	addl	8(%rdx), %eax
.LVL34:
	.loc 1 96 2 is_stmt 1 view .LVU86
	.loc 1 93 12 view .LVU87
	testq	%rdi, %rdi
	jne	.L28
	ret
.LVL35:
.L29:
	.loc 1 91 9 is_stmt 0 view .LVU88
	movl	$0, %eax
	.loc 1 98 5 is_stmt 1 view .LVU89
	.loc 1 99 1 is_stmt 0 view .LVU90
	ret
	.cfi_endproc
.LFE19:
	.size	pipe_sum2, .-pipe_sum2
	.globl	rlist_len
	.type	rlist_len, @function
rlist_len:
.LVL36:
.LFB20:
	.loc 1 102 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 102 1 is_stmt 0 view .LVU92
	endbr64
	.loc 1 103 5 is_stmt 1 view .LVU93
	.loc 1 104 9 is_stmt 0 view .LVU94
	movl	$0, %eax
	.loc 1 103 8 view .LVU95
	testq	%rdi, %rdi
	je	.L35
	.loc 1 102 1 view .LVU96
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	.loc 1 105 5 is_stmt 1 view .LVU97
	.loc 1 105 14 is_stmt 0 view .LVU98
	movq	(%rdi), %rdi
.LVL37:
	.loc 1 105 14 view .LVU99
	call	rlist_len
.LVL38:
	.loc 1 105 13 view .LVU100
	addl	$1, %eax
	.loc 1 106 1 view .LVU101
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
.LVL39:
.L35:
	.loc 1 106 1 view .LVU102
	ret
	.cfi_endproc
.LFE20:
	.size	rlist_len, .-rlist_len
	.globl	rlist_sum
	.type	rlist_sum, @function
rlist_sum:
.LVL40:
.LFB21:
	.loc 1 109 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 109 1 is_stmt 0 view .LVU104
	endbr64
	.loc 1 110 5 is_stmt 1 view .LVU105
	.loc 1 111 9 is_stmt 0 view .LVU106
	movl	$0, %eax
	.loc 1 110 8 view .LVU107
	testq	%rdi, %rdi
	je	.L42
	.loc 1 109 1 view .LVU108
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	.loc 1 112 5 is_stmt 1 view .LVU109
	.loc 1 112 21 is_stmt 0 view .LVU110
	movq	(%rdi), %rdi
.LVL41:
	.loc 1 112 21 view .LVU111
	call	rlist_sum
.LVL42:
	.loc 1 112 20 view .LVU112
	addl	8(%rbx), %eax
	.loc 1 113 1 view .LVU113
	popq	%rbx
	.cfi_def_cfa_offset 8
.LVL43:
	.loc 1 113 1 view .LVU114
	ret
.LVL44:
.L42:
	.cfi_restore 3
	.loc 1 113 1 view .LVU115
	ret
	.cfi_endproc
.LFE21:
	.size	rlist_sum, .-rlist_sum
	.globl	list_copy
	.type	list_copy, @function
list_copy:
.LVL45:
.LFB22:
	.loc 1 117 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 117 1 is_stmt 0 view .LVU117
	endbr64
	.loc 1 118 5 is_stmt 1 view .LVU118
	.loc 1 118 16 view .LVU119
	testq	%rdi, %rdi
	je	.L45
	testq	%rsi, %rsi
	je	.L45
.L47:
	.loc 1 119 2 view .LVU120
	.loc 1 119 18 is_stmt 0 view .LVU121
	movl	8(%rdi), %eax
	.loc 1 119 13 view .LVU122
	movl	%eax, 8(%rsi)
	.loc 1 120 2 is_stmt 1 view .LVU123
	.loc 1 120 6 is_stmt 0 view .LVU124
	movq	(%rdi), %rdi
.LVL46:
	.loc 1 121 2 is_stmt 1 view .LVU125
	.loc 1 121 7 is_stmt 0 view .LVU126
	movq	(%rsi), %rsi
.LVL47:
	.loc 1 118 16 is_stmt 1 view .LVU127
	testq	%rdi, %rdi
	je	.L45
	testq	%rsi, %rsi
	jne	.L47
.L45:
	.loc 1 123 1 is_stmt 0 view .LVU128
	ret
	.cfi_endproc
.LFE22:
	.size	list_copy, .-list_copy
	.globl	plist_copy
	.type	plist_copy, @function
plist_copy:
.LVL48:
.LFB23:
	.loc 1 127 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 127 1 is_stmt 0 view .LVU130
	endbr64
	.loc 1 128 5 is_stmt 1 view .LVU131
.LVL49:
	.loc 1 129 5 view .LVU132
	.loc 1 130 5 view .LVU133
	.loc 1 130 8 is_stmt 0 view .LVU134
	testq	%rdi, %rdi
	je	.L50
	testq	%rsi, %rsi
	je	.L50
.LVL50:
.L52:
	.loc 1 132 5 is_stmt 1 discriminator 1 view .LVU135
	.loc 1 133 2 discriminator 1 view .LVU136
	.loc 1 134 2 discriminator 1 view .LVU137
	movq	%rsi, %rax
	.loc 1 134 7 is_stmt 0 discriminator 1 view .LVU138
	movq	(%rsi), %rsi
.LVL51:
	.loc 1 135 2 is_stmt 1 discriminator 1 view .LVU139
	.loc 1 136 2 discriminator 1 view .LVU140
	movq	%rdi, %rdx
	.loc 1 136 6 is_stmt 0 discriminator 1 view .LVU141
	movq	(%rdi), %rdi
.LVL52:
	.loc 1 137 2 is_stmt 1 discriminator 1 view .LVU142
	.loc 1 137 20 is_stmt 0 discriminator 1 view .LVU143
	movl	8(%rdx), %edx
.LVL53:
	.loc 1 137 14 discriminator 1 view .LVU144
	movl	%edx, 8(%rax)
	.loc 1 138 18 is_stmt 1 discriminator 1 view .LVU145
	testq	%rdi, %rdi
	je	.L50
	testq	%rsi, %rsi
	jne	.L52
.LVL54:
.L50:
	.loc 1 139 1 is_stmt 0 view .LVU146
	ret
	.cfi_endproc
.LFE23:
	.size	plist_copy, .-plist_copy
	.globl	plist_copy2
	.type	plist_copy2, @function
plist_copy2:
.LVL55:
.LFB24:
	.loc 1 143 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 143 1 is_stmt 0 view .LVU148
	endbr64
	.loc 1 144 5 is_stmt 1 view .LVU149
	.loc 1 145 5 view .LVU150
	.loc 1 145 16 view .LVU151
	testq	%rdi, %rdi
	je	.L55
	testq	%rsi, %rsi
	je	.L55
.L57:
	.loc 1 146 2 view .LVU152
	movq	%rdi, %rdx
	.loc 1 146 7 is_stmt 0 view .LVU153
	movq	(%rdi), %rdi
.LVL56:
	.loc 1 147 2 is_stmt 1 view .LVU154
	movq	%rsi, %rax
	.loc 1 147 8 is_stmt 0 view .LVU155
	movq	(%rsi), %rsi
.LVL57:
	.loc 1 148 2 is_stmt 1 view .LVU156
	.loc 1 148 18 is_stmt 0 view .LVU157
	movl	8(%rdx), %edx
.LVL58:
	.loc 1 148 13 view .LVU158
	movl	%edx, 8(%rax)
	.loc 1 149 2 is_stmt 1 view .LVU159
.LVL59:
	.loc 1 150 2 view .LVU160
	.loc 1 145 16 view .LVU161
	testq	%rdi, %rdi
	je	.L55
	testq	%rsi, %rsi
	jne	.L57
.LVL60:
.L55:
	.loc 1 152 1 is_stmt 0 view .LVU162
	ret
	.cfi_endproc
.LFE24:
	.size	plist_copy2, .-plist_copy2
	.globl	stationary_copy
	.type	stationary_copy, @function
stationary_copy:
.LVL61:
.LFB25:
	.loc 1 155 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 155 1 is_stmt 0 view .LVU164
	endbr64
	.loc 1 156 5 is_stmt 1 view .LVU165
	.loc 1 157 5 view .LVU166
.LVL62:
	.loc 1 157 19 view .LVU167
	.loc 1 155 1 is_stmt 0 view .LVU168
	movl	$1024, %eax
.LVL63:
.L61:
	.loc 1 158 2 is_stmt 1 discriminator 3 view .LVU169
	.loc 1 158 18 is_stmt 0 discriminator 3 view .LVU170
	movl	8(%rdi), %edx
	.loc 1 158 13 discriminator 3 view .LVU171
	movl	%edx, 8(%rsi)
	.loc 1 157 29 is_stmt 1 discriminator 3 view .LVU172
.LVL64:
	.loc 1 157 19 discriminator 3 view .LVU173
	subl	$1, %eax
.LVL65:
	.loc 1 157 19 is_stmt 0 discriminator 3 view .LVU174
	jne	.L61
	.loc 1 160 1 view .LVU175
	ret
	.cfi_endproc
.LFE25:
	.size	stationary_copy, .-stationary_copy
	.type	test, @function
test:
.LVL66:
.LFB26:
	.loc 1 183 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 183 1 is_stmt 0 view .LVU177
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	.loc 1 185 5 is_stmt 1 view .LVU178
	.loc 1 185 33 is_stmt 0 view .LVU179
	leal	-1(%rdi), %ebx
	.loc 1 185 14 view .LVU180
	leaq	main_list(%rip), %rdi
.LVL67:
	.loc 1 185 14 view .LVU181
	movslq	%ebx, %rbx
	.loc 1 185 14 view .LVU182
	salq	$4, %rbx
.LVL68:
	.loc 1 185 14 view .LVU183
	addq	%rdi, %rbx
	movq	(%rbx), %rbp
.LVL69:
	.loc 1 186 5 is_stmt 1 view .LVU184
	.loc 1 186 25 is_stmt 0 view .LVU185
	movq	$0, (%rbx)
	.loc 1 187 5 is_stmt 1 view .LVU186
	.loc 1 187 13 is_stmt 0 view .LVU187
	movslq	myindex(%rip), %rdx
	.loc 1 187 5 view .LVU188
	leaq	test_fun(%rip), %rax
	call	*(%rax,%rdx,8)
.LVL70:
	.loc 1 188 5 is_stmt 1 view .LVU189
	.loc 1 188 25 is_stmt 0 view .LVU190
	movq	%rbp, (%rbx)
	.loc 1 189 1 view .LVU191
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL71:
	.loc 1 189 1 view .LVU192
	ret
	.cfi_endproc
.LFE26:
	.size	test, .-test
	.type	test2a, @function
test2a:
.LVL72:
.LFB28:
	.loc 1 217 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 217 1 is_stmt 0 view .LVU194
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	.loc 1 218 5 is_stmt 1 view .LVU195
	.loc 1 218 33 is_stmt 0 view .LVU196
	leal	-1(%rdi), %ebx
	.loc 1 218 14 view .LVU197
	leaq	main_list(%rip), %rdi
.LVL73:
	.loc 1 218 14 view .LVU198
	movslq	%ebx, %rbx
	.loc 1 218 14 view .LVU199
	salq	$4, %rbx
.LVL74:
	.loc 1 218 14 view .LVU200
	addq	%rdi, %rbx
	movq	(%rbx), %rbp
.LVL75:
	.loc 1 219 5 is_stmt 1 view .LVU201
	.loc 1 219 25 is_stmt 0 view .LVU202
	movq	$0, (%rbx)
	.loc 1 220 5 is_stmt 1 view .LVU203
	.loc 1 220 14 is_stmt 0 view .LVU204
	movslq	myindex(%rip), %rdx
	.loc 1 220 5 view .LVU205
	movq	%rdi, %rsi
	leaq	test2_fun(%rip), %rax
	call	*(%rax,%rdx,8)
.LVL76:
	.loc 1 221 5 is_stmt 1 view .LVU206
	.loc 1 221 25 is_stmt 0 view .LVU207
	movq	%rbp, (%rbx)
	.loc 1 222 1 view .LVU208
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL77:
	.loc 1 222 1 view .LVU209
	ret
	.cfi_endproc
.LFE28:
	.size	test2a, .-test2a
	.type	test2b, @function
test2b:
.LVL78:
.LFB29:
	.loc 1 225 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 225 1 is_stmt 0 view .LVU211
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	.loc 1 226 5 is_stmt 1 view .LVU212
	.loc 1 226 33 is_stmt 0 view .LVU213
	leal	-1(%rdi), %ebx
	.loc 1 226 14 view .LVU214
	leaq	main_list(%rip), %rdi
.LVL79:
	.loc 1 226 14 view .LVU215
	movslq	%ebx, %rbx
	.loc 1 226 14 view .LVU216
	salq	$4, %rbx
.LVL80:
	.loc 1 226 14 view .LVU217
	addq	%rdi, %rbx
	movq	(%rbx), %rbp
.LVL81:
	.loc 1 227 5 is_stmt 1 view .LVU218
	.loc 1 227 25 is_stmt 0 view .LVU219
	movq	$0, (%rbx)
	.loc 1 228 5 is_stmt 1 view .LVU220
	.loc 1 228 14 is_stmt 0 view .LVU221
	movslq	myindex(%rip), %rdx
	.loc 1 228 5 view .LVU222
	movq	main_list(%rip), %rsi
	leaq	test2_fun(%rip), %rax
	call	*(%rax,%rdx,8)
.LVL82:
	.loc 1 229 5 is_stmt 1 view .LVU223
	.loc 1 229 25 is_stmt 0 view .LVU224
	movq	%rbp, (%rbx)
	.loc 1 230 1 view .LVU225
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL83:
	.loc 1 230 1 view .LVU226
	ret
	.cfi_endproc
.LFE29:
	.size	test2b, .-test2b
	.type	test2c, @function
test2c:
.LVL84:
.LFB30:
	.loc 1 233 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 233 1 is_stmt 0 view .LVU228
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	.loc 1 234 5 is_stmt 1 view .LVU229
	.loc 1 234 33 is_stmt 0 view .LVU230
	leal	-1(%rdi), %ebx
	.loc 1 234 14 view .LVU231
	leaq	main_list(%rip), %rsi
	movslq	%ebx, %rbx
	salq	$4, %rbx
	addq	%rsi, %rbx
	movq	(%rbx), %rbp
.LVL85:
	.loc 1 235 5 is_stmt 1 view .LVU232
	.loc 1 235 25 is_stmt 0 view .LVU233
	movq	$0, (%rbx)
	.loc 1 236 5 is_stmt 1 view .LVU234
	.loc 1 236 14 is_stmt 0 view .LVU235
	movslq	myindex(%rip), %rdx
	.loc 1 236 5 view .LVU236
	movq	main_list(%rip), %rdi
.LVL86:
	.loc 1 236 5 view .LVU237
	leaq	test2_fun(%rip), %rax
	call	*(%rax,%rdx,8)
.LVL87:
	.loc 1 237 5 is_stmt 1 view .LVU238
	.loc 1 237 25 is_stmt 0 view .LVU239
	movq	%rbp, (%rbx)
	.loc 1 238 1 view .LVU240
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL88:
	.loc 1 238 1 view .LVU241
	ret
	.cfi_endproc
.LFE30:
	.size	test2c, .-test2c
	.globl	mylink
	.type	mylink, @function
mylink:
.LVL89:
.LFB13:
	.loc 1 18 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 18 1 is_stmt 0 view .LVU243
	endbr64
	.loc 1 19 5 is_stmt 1 view .LVU244
	.loc 1 21 5 view .LVU245
.LVL90:
	.loc 1 21 19 view .LVU246
	.loc 1 21 24 is_stmt 0 view .LVU247
	leal	-1(%rdi), %ecx
	.loc 1 21 19 view .LVU248
	testl	%ecx, %ecx
	jle	.L72
	leaq	16+main_list(%rip), %rax
	movl	%ecx, %edi
.LVL91:
	.loc 1 21 12 view .LVU249
	movl	$0, %edx
.LVL92:
.L73:
	.loc 1 22 2 is_stmt 1 discriminator 3 view .LVU250
	.loc 1 22 20 is_stmt 0 discriminator 3 view .LVU251
	movl	%edx, -8(%rax)
	.loc 1 23 2 is_stmt 1 discriminator 3 view .LVU252
	.loc 1 23 34 is_stmt 0 discriminator 3 view .LVU253
	addl	$1, %edx
.LVL93:
	.loc 1 23 20 discriminator 3 view .LVU254
	movq	%rax, -16(%rax)
	.loc 1 21 29 is_stmt 1 discriminator 3 view .LVU255
.LVL94:
	.loc 1 21 19 discriminator 3 view .LVU256
	addq	$16, %rax
	cmpl	%edi, %edx
	jne	.L73
.LVL95:
.L72:
	.loc 1 25 5 view .LVU257
	.loc 1 25 27 is_stmt 0 view .LVU258
	movslq	%ecx, %rdx
	salq	$4, %rdx
	leaq	main_list(%rip), %rax
	addq	%rdx, %rax
	movl	%ecx, 8(%rax)
	.loc 1 26 5 is_stmt 1 view .LVU259
	.loc 1 26 27 is_stmt 0 view .LVU260
	movq	$0, (%rax)
	.loc 1 27 1 view .LVU261
	ret
	.cfi_endproc
.LFE13:
	.size	mylink, .-mylink
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Description: %s, f(%d) = %d, "
.LC1:
	.string	"CPE = %.2f\n"
	.text
	.type	run_test, @function
run_test:
.LVL96:
.LFB27:
	.loc 1 194 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 194 1 is_stmt 0 view .LVU263
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, %ebx
	.loc 1 195 5 is_stmt 1 view .LVU264
	.loc 1 196 5 view .LVU265
.LVL97:
	.loc 1 197 5 view .LVU266
	movl	$1024, %edi
.LVL98:
	.loc 1 197 5 is_stmt 0 view .LVU267
	call	mylink
.LVL99:
	.loc 1 198 5 is_stmt 1 view .LVU268
	.loc 1 199 33 is_stmt 0 view .LVU269
	movslq	%ebx, %rbp
	.loc 1 198 5 view .LVU270
	leaq	main_list(%rip), %rdi
	leaq	test_fun(%rip), %rax
	call	*(%rax,%rbp,8)
.LVL100:
	movl	%eax, %r8d
.LVL101:
.LBB10:
.LBI10:
	.file 2 "/usr/include/x86_64-linux-gnu/bits/stdio2.h"
	.loc 2 110 1 is_stmt 1 view .LVU271
.LBB11:
	.loc 2 112 3 view .LVU272
.LBE11:
.LBE10:
	.loc 1 198 5 is_stmt 0 view .LVU273
	leaq	test_descr(%rip), %rax
.LBB13:
.LBB12:
	.loc 2 112 10 view .LVU274
	movq	(%rax,%rbp,8), %rdx
	movl	$1024, %ecx
	leaq	.LC0(%rip), %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
.LVL102:
	.loc 2 112 10 view .LVU275
.LBE12:
.LBE13:
	.loc 1 200 5 is_stmt 1 view .LVU276
	.loc 1 200 13 is_stmt 0 view .LVU277
	movl	%ebx, myindex(%rip)
	.loc 1 201 5 is_stmt 1 view .LVU278
	.loc 1 201 11 is_stmt 0 view .LVU279
	movl	$1024, %esi
	leaq	test(%rip), %rdi
	call	find_cpe@PLT
.LVL103:
	.loc 1 203 5 is_stmt 1 view .LVU280
.LBB14:
.LBI14:
	.loc 2 110 1 view .LVU281
.LBB15:
	.loc 2 112 3 view .LVU282
	.loc 2 112 10 is_stmt 0 view .LVU283
	leaq	.LC1(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL104:
	.loc 2 112 10 view .LVU284
.LBE15:
.LBE14:
	.loc 1 204 1 view .LVU285
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
.LVL105:
	.loc 1 204 1 view .LVU286
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL106:
	.loc 1 204 1 view .LVU287
	ret
	.cfi_endproc
.LFE27:
	.size	run_test, .-run_test
	.section	.rodata.str1.1
.LC2:
	.string	"Description: %s, %s, "
	.text
	.type	run_test2, @function
run_test2:
.LVL107:
.LFB31:
	.loc 1 254 1 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 254 1 is_stmt 0 view .LVU289
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, %ebp
	movl	%esi, %ebx
	.loc 1 255 5 is_stmt 1 view .LVU290
	.loc 1 256 5 view .LVU291
.LVL108:
	.loc 1 257 5 view .LVU292
	movl	$1024, %edi
.LVL109:
	.loc 1 257 5 is_stmt 0 view .LVU293
	call	mylink
.LVL110:
	.loc 1 258 5 is_stmt 1 view .LVU294
.LBB16:
.LBI16:
	.loc 2 110 1 view .LVU295
.LBB17:
	.loc 2 112 3 view .LVU296
.LBE17:
.LBE16:
	.loc 1 258 5 is_stmt 0 view .LVU297
	movslq	%ebx, %rbx
.LBB20:
.LBB18:
	.loc 2 112 10 view .LVU298
	leaq	case2_descr(%rip), %rax
	movq	(%rax,%rbx,8), %rcx
.LBE18:
.LBE20:
	.loc 1 258 5 view .LVU299
	movslq	%ebp, %rdx
.LBB21:
.LBB19:
	.loc 2 112 10 view .LVU300
	leaq	test2_descr(%rip), %rax
	movq	(%rax,%rdx,8), %rdx
	leaq	.LC2(%rip), %rsi
	movl	$1, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
.LVL111:
	.loc 2 112 10 view .LVU301
.LBE19:
.LBE21:
	.loc 1 260 5 is_stmt 1 view .LVU302
	.loc 1 260 13 is_stmt 0 view .LVU303
	movl	%ebp, myindex(%rip)
	.loc 1 261 5 is_stmt 1 view .LVU304
	.loc 1 261 11 is_stmt 0 view .LVU305
	leaq	case_fun(%rip), %rax
	movq	(%rax,%rbx,8), %rdi
	movl	$1024, %esi
	call	find_cpe@PLT
.LVL112:
	.loc 1 263 5 is_stmt 1 view .LVU306
.LBB22:
.LBI22:
	.loc 2 110 1 view .LVU307
.LBB23:
	.loc 2 112 3 view .LVU308
	.loc 2 112 10 is_stmt 0 view .LVU309
	leaq	.LC1(%rip), %rsi
	movl	$1, %edi
	movl	$1, %eax
	call	__printf_chk@PLT
.LVL113:
	.loc 2 112 10 view .LVU310
.LBE23:
.LBE22:
	.loc 1 264 1 view .LVU311
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
.LVL114:
	.loc 1 264 1 view .LVU312
	popq	%rbp
	.cfi_def_cfa_offset 8
.LVL115:
	.loc 1 264 1 view .LVU313
	ret
	.cfi_endproc
.LFE31:
	.size	run_test2, .-run_test2
	.globl	main
	.type	main, @function
main:
.LFB32:
	.loc 1 267 1 is_stmt 1 view -0
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	.loc 1 268 5 view .LVU315
	.loc 1 269 5 view .LVU316
.LVL116:
	.loc 1 269 19 view .LVU317
	.loc 1 269 12 is_stmt 0 view .LVU318
	movl	$0, %ebx
.LVL117:
.L80:
	.loc 1 270 2 is_stmt 1 discriminator 3 view .LVU319
	movl	%ebx, %edi
	call	run_test
.LVL118:
	.loc 1 269 34 discriminator 3 view .LVU320
	addl	$1, %ebx
.LVL119:
	.loc 1 269 19 discriminator 3 view .LVU321
	cmpl	$8, %ebx
	jne	.L80
	.loc 1 272 12 is_stmt 0 view .LVU322
	movl	$0, %ebx
.LVL120:
.L81:
	.loc 1 273 16 is_stmt 1 view .LVU323
	.loc 1 274 6 view .LVU324
	movl	$0, %esi
	movl	%ebx, %edi
	call	run_test2
.LVL121:
	.loc 1 273 32 view .LVU325
	.loc 1 273 16 view .LVU326
	.loc 1 274 6 view .LVU327
	movl	$1, %esi
	movl	%ebx, %edi
	call	run_test2
.LVL122:
	.loc 1 273 32 view .LVU328
	.loc 1 273 16 view .LVU329
	.loc 1 274 6 view .LVU330
	movl	$2, %esi
	movl	%ebx, %edi
	call	run_test2
.LVL123:
	.loc 1 273 32 view .LVU331
	.loc 1 273 16 view .LVU332
	.loc 1 272 35 view .LVU333
	addl	$1, %ebx
.LVL124:
	.loc 1 272 19 view .LVU334
	cmpl	$4, %ebx
	jne	.L81
	.loc 1 276 5 view .LVU335
	.loc 1 277 1 is_stmt 0 view .LVU336
	movl	$0, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
.LVL125:
	.loc 1 277 1 view .LVU337
	ret
	.cfi_endproc
.LFE32:
	.size	main, .-main
	.section	.rodata.str1.1
.LC3:
	.string	"list --> list"
.LC4:
	.string	"list --> list->next"
.LC5:
	.string	"list->next --> list"
	.section	.data.rel.ro.local,"aw"
	.align 16
	.type	case2_descr, @object
	.size	case2_descr, 24
case2_descr:
	.quad	.LC3
	.quad	.LC4
	.quad	.LC5
	.align 16
	.type	case_fun, @object
	.size	case_fun, 24
case_fun:
	.quad	test2a
	.quad	test2b
	.quad	test2c
	.section	.rodata.str1.1
.LC6:
	.string	"List Copy"
.LC7:
	.string	"Pipelined List Copy Do-While"
.LC8:
	.string	"Pipelined List Copy While"
.LC9:
	.string	"Stationary Copy"
	.section	.data.rel.ro.local
	.align 32
	.type	test2_descr, @object
	.size	test2_descr, 32
test2_descr:
	.quad	.LC6
	.quad	.LC7
	.quad	.LC8
	.quad	.LC9
	.align 32
	.type	test2_fun, @object
	.size	test2_fun, 32
test2_fun:
	.quad	list_copy
	.quad	plist_copy
	.quad	plist_copy2
	.quad	stationary_copy
	.local	myindex
	.comm	myindex,4,4
	.section	.rodata.str1.1
.LC10:
	.string	"Iterative List Length"
.LC11:
	.string	"Iterative List Sum"
.LC12:
	.string	"Pipelined List Sum with old"
.LC13:
	.string	"Pipelined List Sum with new"
.LC14:
	.string	"Recursive List Length"
.LC15:
	.string	"Recursive List Sum"
.LC16:
	.string	"List Length with Clear"
.LC17:
	.string	"List Sum with Clear"
	.section	.data.rel.ro.local
	.align 32
	.type	test_descr, @object
	.size	test_descr, 64
test_descr:
	.quad	.LC10
	.quad	.LC11
	.quad	.LC12
	.quad	.LC13
	.quad	.LC14
	.quad	.LC15
	.quad	.LC16
	.quad	.LC17
	.align 32
	.type	test_fun, @object
	.size	test_fun, 64
test_fun:
	.quad	list_len
	.quad	list_sum
	.quad	list_sum2
	.quad	pipe_sum2
	.quad	rlist_len
	.quad	rlist_sum
	.quad	list_len_clear
	.quad	list_sum_clear
	.globl	main_list
	.bss
	.align 32
	.type	main_list, @object
	.size	main_list, 16384
main_list:
	.zero	16384
	.text
.Letext0:
	.file 3 "../include/cpe.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0xb66
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x1a
	.long	.LASF56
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
	.uleb128 0x1b
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x4
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0xb
	.long	0x6b
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.long	.LASF9
	.uleb128 0x1c
	.long	0x6b
	.uleb128 0xc
	.long	.LASF12
	.byte	0x3
	.byte	0x4
	.byte	0x10
	.long	0x83
	.uleb128 0xb
	.long	0x88
	.uleb128 0x14
	.long	0x93
	.uleb128 0x6
	.long	0x58
	.byte	0
	.uleb128 0x1d
	.string	"ELE"
	.byte	0x10
	.byte	0x1
	.byte	0x8
	.byte	0x10
	.long	0xb9
	.uleb128 0x15
	.long	.LASF10
	.byte	0x9
	.byte	0x11
	.long	0xb9
	.byte	0
	.uleb128 0x15
	.long	.LASF11
	.byte	0xa
	.byte	0x9
	.long	0x58
	.byte	0x8
	.byte	0
	.uleb128 0xb
	.long	0x93
	.uleb128 0xc
	.long	.LASF13
	.byte	0x1
	.byte	0xb
	.byte	0x3
	.long	0x93
	.uleb128 0xc
	.long	.LASF14
	.byte	0x1
	.byte	0xb
	.byte	0xe
	.long	0xb9
	.uleb128 0x8
	.long	0xbe
	.long	0xe7
	.uleb128 0x1e
	.long	0x2e
	.value	0x3ff
	.byte	0
	.uleb128 0x1f
	.long	.LASF28
	.byte	0x1
	.byte	0xf
	.byte	0xa
	.long	0xd6
	.uleb128 0x9
	.byte	0x3
	.quad	main_list
	.uleb128 0xc
	.long	.LASF15
	.byte	0x1
	.byte	0xa2
	.byte	0xf
	.long	0x109
	.uleb128 0xb
	.long	0x10e
	.uleb128 0x20
	.long	0x58
	.long	0x11d
	.uleb128 0x6
	.long	0xca
	.byte	0
	.uleb128 0x8
	.long	0xfd
	.long	0x12d
	.uleb128 0xd
	.long	0x2e
	.byte	0x7
	.byte	0
	.uleb128 0x9
	.long	.LASF16
	.byte	0xa7
	.byte	0x11
	.long	0x11d
	.uleb128 0x9
	.byte	0x3
	.quad	test_fun
	.uleb128 0x8
	.long	0x66
	.long	0x152
	.uleb128 0xd
	.long	0x2e
	.byte	0x7
	.byte	0
	.uleb128 0x9
	.long	.LASF17
	.byte	0xaa
	.byte	0xf
	.long	0x142
	.uleb128 0x9
	.byte	0x3
	.quad	test_descr
	.uleb128 0x9
	.long	.LASF18
	.byte	0xb4
	.byte	0xc
	.long	0x58
	.uleb128 0x9
	.byte	0x3
	.quad	myindex
	.uleb128 0xc
	.long	.LASF19
	.byte	0x1
	.byte	0xcf
	.byte	0x10
	.long	0x188
	.uleb128 0xb
	.long	0x18d
	.uleb128 0x14
	.long	0x19d
	.uleb128 0x6
	.long	0xca
	.uleb128 0x6
	.long	0xca
	.byte	0
	.uleb128 0x8
	.long	0x17c
	.long	0x1ad
	.uleb128 0xd
	.long	0x2e
	.byte	0x3
	.byte	0
	.uleb128 0x9
	.long	.LASF20
	.byte	0xd2
	.byte	0x12
	.long	0x19d
	.uleb128 0x9
	.byte	0x3
	.quad	test2_fun
	.uleb128 0x8
	.long	0x66
	.long	0x1d2
	.uleb128 0xd
	.long	0x2e
	.byte	0x3
	.byte	0
	.uleb128 0x9
	.long	.LASF21
	.byte	0xd4
	.byte	0xe
	.long	0x1c2
	.uleb128 0x9
	.byte	0x3
	.quad	test2_descr
	.uleb128 0xc
	.long	.LASF22
	.byte	0x1
	.byte	0xf2
	.byte	0x10
	.long	0x83
	.uleb128 0x8
	.long	0x1e7
	.long	0x203
	.uleb128 0xd
	.long	0x2e
	.byte	0x2
	.byte	0
	.uleb128 0x9
	.long	.LASF23
	.byte	0xf4
	.byte	0x12
	.long	0x1f3
	.uleb128 0x9
	.byte	0x3
	.quad	case_fun
	.uleb128 0x8
	.long	0x66
	.long	0x228
	.uleb128 0xd
	.long	0x2e
	.byte	0x2
	.byte	0
	.uleb128 0x9
	.long	.LASF24
	.byte	0xf7
	.byte	0xe
	.long	0x218
	.uleb128 0x9
	.byte	0x3
	.quad	case2_descr
	.uleb128 0x16
	.long	.LASF25
	.byte	0x2
	.byte	0x5f
	.byte	0xc
	.long	0x58
	.long	0x259
	.uleb128 0x6
	.long	0x58
	.uleb128 0x6
	.long	0x259
	.uleb128 0x17
	.byte	0
	.uleb128 0xb
	.long	0x72
	.uleb128 0x21
	.long	0x259
	.uleb128 0x16
	.long	.LASF26
	.byte	0x3
	.byte	0x11
	.byte	0x8
	.long	0x27e
	.long	0x27e
	.uleb128 0x6
	.long	0x77
	.uleb128 0x6
	.long	0x58
	.byte	0
	.uleb128 0x4
	.byte	0x8
	.byte	0x4
	.long	.LASF27
	.uleb128 0x22
	.long	.LASF36
	.byte	0x1
	.value	0x10a
	.byte	0x5
	.long	0x58
	.quad	.LFB32
	.quad	.LFE32-.LFB32
	.uleb128 0x1
	.byte	0x9c
	.long	0x334
	.uleb128 0x18
	.string	"i"
	.byte	0x9
	.long	0x58
	.long	.LLST48
	.long	.LVUS48
	.uleb128 0x18
	.string	"c"
	.byte	0xc
	.long	0x58
	.long	.LLST49
	.long	.LVUS49
	.uleb128 0xf
	.quad	.LVL118
	.long	0x5b3
	.long	0x2e0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0xf
	.quad	.LVL121
	.long	0x334
	.long	0x2fd
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x30
	.byte	0
	.uleb128 0xf
	.quad	.LVL122
	.long	0x334
	.long	0x31a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0xa
	.quad	.LVL123
	.long	0x334
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.byte	0
	.uleb128 0xe
	.long	.LASF29
	.byte	0xfd
	.quad	.LFB31
	.quad	.LFE31-.LFB31
	.uleb128 0x1
	.byte	0x9c
	.long	0x49e
	.uleb128 0x2
	.string	"i"
	.byte	0xfd
	.byte	0x1b
	.long	0x58
	.long	.LLST42
	.long	.LVUS42
	.uleb128 0x2
	.string	"c"
	.byte	0xfd
	.byte	0x22
	.long	0x58
	.long	.LLST43
	.long	.LVUS43
	.uleb128 0x3
	.string	"cpe"
	.byte	0xff
	.byte	0xc
	.long	0x27e
	.long	.LLST44
	.long	.LVUS44
	.uleb128 0x23
	.string	"len"
	.byte	0x1
	.value	0x100
	.byte	0x9
	.long	0x58
	.value	0x400
	.uleb128 0x24
	.long	0xb4e
	.quad	.LBI16
	.byte	.LVU295
	.long	.LLRL45
	.byte	0x1
	.value	0x102
	.byte	0x5
	.long	0x408
	.uleb128 0x11
	.long	0xb5b
	.long	.LLST46
	.long	.LVUS46
	.uleb128 0xa
	.quad	.LVL111
	.long	0x23d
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
	.quad	test2_descr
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
	.quad	case2_descr
	.byte	0x22
	.byte	0x6
	.byte	0
	.byte	0
	.uleb128 0x25
	.long	0xb4e
	.quad	.LBI22
	.byte	.LVU307
	.quad	.LBB22
	.quad	.LBE22-.LBB22
	.byte	0x1
	.value	0x107
	.byte	0x5
	.long	0x45c
	.uleb128 0x11
	.long	0xb5b
	.long	.LLST47
	.long	.LVUS47
	.uleb128 0xa
	.quad	.LVL113
	.long	0x23d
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
	.uleb128 0xf
	.quad	.LVL110
	.long	0xb0d
	.long	0x475
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.uleb128 0xa
	.quad	.LVL112
	.long	0x263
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
	.uleb128 0xe
	.long	.LASF30
	.byte	0xe8
	.quad	.LFB30
	.quad	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0x4f6
	.uleb128 0x2
	.string	"n"
	.byte	0xe8
	.byte	0x18
	.long	0x58
	.long	.LLST33
	.long	.LVUS33
	.uleb128 0x5
	.long	.LASF31
	.byte	0xea
	.byte	0xe
	.long	0xca
	.long	.LLST34
	.long	.LVUS34
	.uleb128 0x12
	.quad	.LVL87
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	main_list
	.byte	0
	.byte	0
	.uleb128 0xe
	.long	.LASF32
	.byte	0xe0
	.quad	.LFB29
	.quad	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0x54e
	.uleb128 0x2
	.string	"n"
	.byte	0xe0
	.byte	0x18
	.long	0x58
	.long	.LLST31
	.long	.LVUS31
	.uleb128 0x5
	.long	.LASF31
	.byte	0xe2
	.byte	0xe
	.long	0xca
	.long	.LLST32
	.long	.LVUS32
	.uleb128 0x12
	.quad	.LVL82
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	main_list
	.byte	0
	.byte	0
	.uleb128 0xe
	.long	.LASF33
	.byte	0xd8
	.quad	.LFB28
	.quad	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0x5b3
	.uleb128 0x2
	.string	"n"
	.byte	0xd8
	.byte	0x18
	.long	0x58
	.long	.LLST29
	.long	.LVUS29
	.uleb128 0x5
	.long	.LASF31
	.byte	0xda
	.byte	0xe
	.long	0xca
	.long	.LLST30
	.long	.LVUS30
	.uleb128 0x12
	.quad	.LVL76
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	main_list
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x9
	.byte	0x3
	.quad	main_list
	.byte	0
	.byte	0
	.uleb128 0xe
	.long	.LASF34
	.byte	0xc1
	.quad	.LFB27
	.quad	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x70c
	.uleb128 0x2
	.string	"i"
	.byte	0xc1
	.byte	0x1a
	.long	0x58
	.long	.LLST37
	.long	.LVUS37
	.uleb128 0x3
	.string	"cpe"
	.byte	0xc3
	.byte	0xc
	.long	0x27e
	.long	.LLST38
	.long	.LVUS38
	.uleb128 0x26
	.string	"len"
	.byte	0x1
	.byte	0xc4
	.byte	0x9
	.long	0x58
	.value	0x400
	.uleb128 0x27
	.long	0xb4e
	.quad	.LBI10
	.byte	.LVU271
	.long	.LLRL39
	.byte	0x1
	.byte	0xc6
	.byte	0x5
	.long	0x662
	.uleb128 0x11
	.long	0xb5b
	.long	.LLST40
	.long	.LVUS40
	.uleb128 0xa
	.quad	.LVL102
	.long	0x23d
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
	.uleb128 0xf
	.byte	0x76
	.sleb128 0
	.byte	0x33
	.byte	0x24
	.byte	0x3
	.quad	test_descr
	.byte	0x22
	.byte	0x6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.byte	0
	.uleb128 0x28
	.long	0xb4e
	.quad	.LBI14
	.byte	.LVU281
	.quad	.LBB14
	.quad	.LBE14-.LBB14
	.byte	0x1
	.byte	0xcb
	.byte	0x5
	.long	0x6b5
	.uleb128 0x11
	.long	0xb5b
	.long	.LLST41
	.long	.LVUS41
	.uleb128 0xa
	.quad	.LVL104
	.long	0x23d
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
	.uleb128 0xf
	.quad	.LVL99
	.long	0xb0d
	.long	0x6ce
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.uleb128 0x29
	.quad	.LVL100
	.long	0x6e9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	main_list
	.byte	0
	.uleb128 0xa
	.quad	.LVL103
	.long	0x263
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	test
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.byte	0xa
	.value	0x400
	.byte	0
	.byte	0
	.uleb128 0xe
	.long	.LASF35
	.byte	0xb6
	.quad	.LFB26
	.quad	.LFE26-.LFB26
	.uleb128 0x1
	.byte	0x9c
	.long	0x764
	.uleb128 0x2
	.string	"n"
	.byte	0xb6
	.byte	0x16
	.long	0x58
	.long	.LLST27
	.long	.LVUS27
	.uleb128 0x5
	.long	.LASF31
	.byte	0xb9
	.byte	0xe
	.long	0xca
	.long	.LLST28
	.long	.LVUS28
	.uleb128 0x12
	.quad	.LVL70
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	main_list
	.byte	0
	.byte	0
	.uleb128 0x10
	.long	.LASF37
	.byte	0x9a
	.quad	.LFB25
	.quad	.LFE25-.LFB25
	.uleb128 0x1
	.byte	0x9c
	.long	0x7ae
	.uleb128 0x2a
	.string	"src"
	.byte	0x1
	.byte	0x9a
	.byte	0x1f
	.long	0xca
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2b
	.long	.LASF38
	.byte	0x1
	.byte	0x9a
	.byte	0x2d
	.long	0xca
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x3
	.string	"i"
	.byte	0x9c
	.byte	0x9
	.long	0x58
	.long	.LLST26
	.long	.LVUS26
	.byte	0
	.uleb128 0x10
	.long	.LASF39
	.byte	0x8e
	.quad	.LFB24
	.quad	.LFE24-.LFB24
	.uleb128 0x1
	.byte	0x9c
	.long	0x817
	.uleb128 0x2
	.string	"src"
	.byte	0x8e
	.byte	0x1b
	.long	0xca
	.long	.LLST22
	.long	.LVUS22
	.uleb128 0x13
	.long	.LASF38
	.byte	0x8e
	.byte	0x29
	.long	0xca
	.long	.LLST23
	.long	.LVUS23
	.uleb128 0x5
	.long	.LASF40
	.byte	0x90
	.byte	0xe
	.long	0xca
	.long	.LLST24
	.long	.LVUS24
	.uleb128 0x5
	.long	.LASF41
	.byte	0x90
	.byte	0x14
	.long	0xca
	.long	.LLST25
	.long	.LVUS25
	.byte	0
	.uleb128 0x10
	.long	.LASF42
	.byte	0x7e
	.quad	.LFB23
	.quad	.LFE23-.LFB23
	.uleb128 0x1
	.byte	0x9c
	.long	0x880
	.uleb128 0x2
	.string	"src"
	.byte	0x7e
	.byte	0x1a
	.long	0xca
	.long	.LLST18
	.long	.LVUS18
	.uleb128 0x13
	.long	.LASF38
	.byte	0x7e
	.byte	0x28
	.long	0xca
	.long	.LLST19
	.long	.LVUS19
	.uleb128 0x5
	.long	.LASF43
	.byte	0x80
	.byte	0xe
	.long	0xca
	.long	.LLST20
	.long	.LVUS20
	.uleb128 0x5
	.long	.LASF44
	.byte	0x81
	.byte	0xe
	.long	0xca
	.long	.LLST21
	.long	.LVUS21
	.byte	0
	.uleb128 0x10
	.long	.LASF45
	.byte	0x74
	.quad	.LFB22
	.quad	.LFE22-.LFB22
	.uleb128 0x1
	.byte	0x9c
	.long	0x8c3
	.uleb128 0x2
	.string	"src"
	.byte	0x74
	.byte	0x19
	.long	0xca
	.long	.LLST16
	.long	.LVUS16
	.uleb128 0x13
	.long	.LASF38
	.byte	0x74
	.byte	0x27
	.long	0xca
	.long	.LLST17
	.long	.LVUS17
	.byte	0
	.uleb128 0x7
	.long	.LASF46
	.byte	0x6c
	.long	0x58
	.quad	.LFB21
	.quad	.LFE21-.LFB21
	.uleb128 0x1
	.byte	0x9c
	.long	0x903
	.uleb128 0x2
	.string	"ls"
	.byte	0x6c
	.byte	0x18
	.long	0xca
	.long	.LLST15
	.long	.LVUS15
	.uleb128 0x19
	.quad	.LVL42
	.long	0x8c3
	.byte	0
	.uleb128 0x7
	.long	.LASF47
	.byte	0x65
	.long	0x58
	.quad	.LFB20
	.quad	.LFE20-.LFB20
	.uleb128 0x1
	.byte	0x9c
	.long	0x943
	.uleb128 0x2
	.string	"ls"
	.byte	0x65
	.byte	0x18
	.long	0xca
	.long	.LLST14
	.long	.LVUS14
	.uleb128 0x19
	.quad	.LVL38
	.long	0x903
	.byte	0
	.uleb128 0x7
	.long	.LASF48
	.byte	0x59
	.long	0x58
	.quad	.LFB19
	.quad	.LFE19-.LFB19
	.uleb128 0x1
	.byte	0x9c
	.long	0x99c
	.uleb128 0x2
	.string	"ls"
	.byte	0x59
	.byte	0x18
	.long	0xca
	.long	.LLST11
	.long	.LVUS11
	.uleb128 0x3
	.string	"sum"
	.byte	0x5b
	.byte	0x9
	.long	0x58
	.long	.LLST12
	.long	.LVUS12
	.uleb128 0x5
	.long	.LASF10
	.byte	0x5c
	.byte	0xe
	.long	0xca
	.long	.LLST13
	.long	.LVUS13
	.byte	0
	.uleb128 0x7
	.long	.LASF49
	.byte	0x4b
	.long	0x58
	.quad	.LFB18
	.quad	.LFE18-.LFB18
	.uleb128 0x1
	.byte	0x9c
	.long	0x9f5
	.uleb128 0x2
	.string	"ls"
	.byte	0x4b
	.byte	0x18
	.long	0xca
	.long	.LLST8
	.long	.LVUS8
	.uleb128 0x3
	.string	"sum"
	.byte	0x4d
	.byte	0x9
	.long	0x58
	.long	.LLST9
	.long	.LVUS9
	.uleb128 0x3
	.string	"old"
	.byte	0x4e
	.byte	0xe
	.long	0xca
	.long	.LLST10
	.long	.LVUS10
	.byte	0
	.uleb128 0x7
	.long	.LASF50
	.byte	0x40
	.long	0x58
	.quad	.LFB17
	.quad	.LFE17-.LFB17
	.uleb128 0x1
	.byte	0x9c
	.long	0xa3b
	.uleb128 0x2
	.string	"ls"
	.byte	0x40
	.byte	0x17
	.long	0xca
	.long	.LLST6
	.long	.LVUS6
	.uleb128 0x3
	.string	"sum"
	.byte	0x42
	.byte	0x9
	.long	0x58
	.long	.LLST7
	.long	.LVUS7
	.byte	0
	.uleb128 0x7
	.long	.LASF51
	.byte	0x33
	.long	0x58
	.quad	.LFB16
	.quad	.LFE16-.LFB16
	.uleb128 0x1
	.byte	0x9c
	.long	0xa81
	.uleb128 0x2
	.string	"ls"
	.byte	0x33
	.byte	0x1d
	.long	0xca
	.long	.LLST4
	.long	.LVUS4
	.uleb128 0x3
	.string	"sum"
	.byte	0x35
	.byte	0x9
	.long	0x58
	.long	.LLST5
	.long	.LVUS5
	.byte	0
	.uleb128 0x7
	.long	.LASF52
	.byte	0x28
	.long	0x58
	.quad	.LFB15
	.quad	.LFE15-.LFB15
	.uleb128 0x1
	.byte	0x9c
	.long	0xac7
	.uleb128 0x2
	.string	"ls"
	.byte	0x28
	.byte	0x1d
	.long	0xca
	.long	.LLST2
	.long	.LVUS2
	.uleb128 0x3
	.string	"len"
	.byte	0x2a
	.byte	0x9
	.long	0x58
	.long	.LLST3
	.long	.LVUS3
	.byte	0
	.uleb128 0x7
	.long	.LASF53
	.byte	0x1e
	.long	0x58
	.quad	.LFB14
	.quad	.LFE14-.LFB14
	.uleb128 0x1
	.byte	0x9c
	.long	0xb0d
	.uleb128 0x2
	.string	"ls"
	.byte	0x1e
	.byte	0x17
	.long	0xca
	.long	.LLST0
	.long	.LVUS0
	.uleb128 0x3
	.string	"len"
	.byte	0x1f
	.byte	0x9
	.long	0x58
	.long	.LLST1
	.long	.LVUS1
	.byte	0
	.uleb128 0x10
	.long	.LASF54
	.byte	0x11
	.quad	.LFB13
	.quad	.LFE13-.LFB13
	.uleb128 0x1
	.byte	0x9c
	.long	0xb4e
	.uleb128 0x2
	.string	"len"
	.byte	0x11
	.byte	0x11
	.long	0x58
	.long	.LLST35
	.long	.LVUS35
	.uleb128 0x3
	.string	"i"
	.byte	0x13
	.byte	0x9
	.long	0x58
	.long	.LLST36
	.long	.LVUS36
	.byte	0
	.uleb128 0x2c
	.long	.LASF55
	.byte	0x2
	.byte	0x6e
	.byte	0x1
	.long	0x58
	.byte	0x3
	.uleb128 0x2d
	.long	.LASF57
	.byte	0x2
	.byte	0x6e
	.byte	0x20
	.long	0x25e
	.uleb128 0x17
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
	.uleb128 0x6
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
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
	.sleb128 5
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
	.uleb128 0x8
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0xf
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
	.uleb128 0x10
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
	.uleb128 0x11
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
	.uleb128 0x12
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.byte	0
	.byte	0
	.uleb128 0x13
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
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 268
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
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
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
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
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
	.uleb128 0x20
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1c
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x24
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
	.uleb128 0x5
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x25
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
	.uleb128 0x5
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x26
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
	.uleb128 0x1c
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x27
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
	.uleb128 0x28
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
	.uleb128 0x29
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2a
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
	.uleb128 0x2b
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
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2c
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
	.uleb128 0x2d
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
.LVUS48:
	.uleb128 .LVU317
	.uleb128 .LVU319
	.uleb128 .LVU319
	.uleb128 .LVU337
.LLST48:
	.byte	0x4
	.uleb128 .LVL116-.Ltext0
	.uleb128 .LVL117-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL117-.Ltext0
	.uleb128 .LVL125-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS49:
	.uleb128 .LVU323
	.uleb128 .LVU326
	.uleb128 .LVU326
	.uleb128 .LVU329
	.uleb128 .LVU329
	.uleb128 .LVU332
	.uleb128 .LVU332
	.uleb128 0
.LLST49:
	.byte	0x4
	.uleb128 .LVL120-.Ltext0
	.uleb128 .LVL121-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL121-.Ltext0
	.uleb128 .LVL122-.Ltext0
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL122-.Ltext0
	.uleb128 .LVL123-.Ltext0
	.uleb128 0x2
	.byte	0x32
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL123-.Ltext0
	.uleb128 .LFE32-.Ltext0
	.uleb128 0x2
	.byte	0x33
	.byte	0x9f
	.byte	0
.LVUS42:
	.uleb128 0
	.uleb128 .LVU293
	.uleb128 .LVU293
	.uleb128 .LVU313
	.uleb128 .LVU313
	.uleb128 0
.LLST42:
	.byte	0x4
	.uleb128 .LVL107-.Ltext0
	.uleb128 .LVL109-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL109-.Ltext0
	.uleb128 .LVL115-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL115-.Ltext0
	.uleb128 .LFE31-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS43:
	.uleb128 0
	.uleb128 .LVU294
	.uleb128 .LVU294
	.uleb128 .LVU312
	.uleb128 .LVU312
	.uleb128 0
.LLST43:
	.byte	0x4
	.uleb128 .LVL107-.Ltext0
	.uleb128 .LVL110-1-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL110-1-.Ltext0
	.uleb128 .LVL114-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL114-.Ltext0
	.uleb128 .LFE31-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x54
	.byte	0x9f
	.byte	0
.LVUS44:
	.uleb128 .LVU306
	.uleb128 .LVU310
.LLST44:
	.byte	0x4
	.uleb128 .LVL112-.Ltext0
	.uleb128 .LVL113-1-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS46:
	.uleb128 .LVU295
	.uleb128 .LVU301
.LLST46:
	.byte	0x4
	.uleb128 .LVL110-.Ltext0
	.uleb128 .LVL111-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC2
	.byte	0x9f
	.byte	0
.LVUS47:
	.uleb128 .LVU307
	.uleb128 .LVU310
.LLST47:
	.byte	0x4
	.uleb128 .LVL112-.Ltext0
	.uleb128 .LVL113-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC1
	.byte	0x9f
	.byte	0
.LVUS33:
	.uleb128 0
	.uleb128 .LVU237
	.uleb128 .LVU237
	.uleb128 0
.LLST33:
	.byte	0x4
	.uleb128 .LVL84-.Ltext0
	.uleb128 .LVL86-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL86-.Ltext0
	.uleb128 .LFE30-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS34:
	.uleb128 .LVU232
	.uleb128 .LVU241
	.uleb128 .LVU241
	.uleb128 0
.LLST34:
	.byte	0x4
	.uleb128 .LVL85-.Ltext0
	.uleb128 .LVL88-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL88-.Ltext0
	.uleb128 .LFE30-.Ltext0
	.uleb128 0x17
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x31
	.byte	0x1c
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x34
	.byte	0x24
	.byte	0x3
	.quad	main_list
	.byte	0x22
	.byte	0
.LVUS31:
	.uleb128 0
	.uleb128 .LVU215
	.uleb128 .LVU215
	.uleb128 .LVU217
	.uleb128 .LVU217
	.uleb128 0
.LLST31:
	.byte	0x4
	.uleb128 .LVL78-.Ltext0
	.uleb128 .LVL79-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL79-.Ltext0
	.uleb128 .LVL80-.Ltext0
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL80-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS32:
	.uleb128 .LVU218
	.uleb128 .LVU226
	.uleb128 .LVU226
	.uleb128 0
.LLST32:
	.byte	0x4
	.uleb128 .LVL81-.Ltext0
	.uleb128 .LVL83-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL83-.Ltext0
	.uleb128 .LFE29-.Ltext0
	.uleb128 0x17
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x31
	.byte	0x1c
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x34
	.byte	0x24
	.byte	0x3
	.quad	main_list
	.byte	0x22
	.byte	0
.LVUS29:
	.uleb128 0
	.uleb128 .LVU198
	.uleb128 .LVU198
	.uleb128 .LVU200
	.uleb128 .LVU200
	.uleb128 0
.LLST29:
	.byte	0x4
	.uleb128 .LVL72-.Ltext0
	.uleb128 .LVL73-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL73-.Ltext0
	.uleb128 .LVL74-.Ltext0
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL74-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS30:
	.uleb128 .LVU201
	.uleb128 .LVU209
	.uleb128 .LVU209
	.uleb128 0
.LLST30:
	.byte	0x4
	.uleb128 .LVL75-.Ltext0
	.uleb128 .LVL77-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL77-.Ltext0
	.uleb128 .LFE28-.Ltext0
	.uleb128 0x17
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x31
	.byte	0x1c
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x34
	.byte	0x24
	.byte	0x3
	.quad	main_list
	.byte	0x22
	.byte	0
.LVUS37:
	.uleb128 0
	.uleb128 .LVU267
	.uleb128 .LVU267
	.uleb128 .LVU286
	.uleb128 .LVU286
	.uleb128 .LVU287
	.uleb128 .LVU287
	.uleb128 0
.LLST37:
	.byte	0x4
	.uleb128 .LVL96-.Ltext0
	.uleb128 .LVL98-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL98-.Ltext0
	.uleb128 .LVL105-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL105-.Ltext0
	.uleb128 .LVL106-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL106-.Ltext0
	.uleb128 .LFE27-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS38:
	.uleb128 .LVU280
	.uleb128 .LVU284
.LLST38:
	.byte	0x4
	.uleb128 .LVL103-.Ltext0
	.uleb128 .LVL104-1-.Ltext0
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS40:
	.uleb128 .LVU271
	.uleb128 .LVU275
.LLST40:
	.byte	0x4
	.uleb128 .LVL101-.Ltext0
	.uleb128 .LVL102-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC0
	.byte	0x9f
	.byte	0
.LVUS41:
	.uleb128 .LVU281
	.uleb128 .LVU284
.LLST41:
	.byte	0x4
	.uleb128 .LVL103-.Ltext0
	.uleb128 .LVL104-.Ltext0
	.uleb128 0xa
	.byte	0x3
	.quad	.LC1
	.byte	0x9f
	.byte	0
.LVUS27:
	.uleb128 0
	.uleb128 .LVU181
	.uleb128 .LVU181
	.uleb128 .LVU183
	.uleb128 .LVU183
	.uleb128 0
.LLST27:
	.byte	0x4
	.uleb128 .LVL66-.Ltext0
	.uleb128 .LVL67-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL67-.Ltext0
	.uleb128 .LVL68-.Ltext0
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL68-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0
.LVUS28:
	.uleb128 .LVU184
	.uleb128 .LVU192
	.uleb128 .LVU192
	.uleb128 0
.LLST28:
	.byte	0x4
	.uleb128 .LVL69-.Ltext0
	.uleb128 .LVL71-.Ltext0
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL71-.Ltext0
	.uleb128 .LFE26-.Ltext0
	.uleb128 0x17
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x31
	.byte	0x1c
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x34
	.byte	0x24
	.byte	0x3
	.quad	main_list
	.byte	0x22
	.byte	0
.LVUS26:
	.uleb128 .LVU167
	.uleb128 .LVU169
	.uleb128 .LVU169
	.uleb128 .LVU173
	.uleb128 .LVU173
	.uleb128 .LVU174
	.uleb128 .LVU174
	.uleb128 0
.LLST26:
	.byte	0x4
	.uleb128 .LVL62-.Ltext0
	.uleb128 .LVL63-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL63-.Ltext0
	.uleb128 .LVL64-.Ltext0
	.uleb128 0x7
	.byte	0xa
	.value	0x400
	.byte	0x70
	.sleb128 0
	.byte	0x1c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL64-.Ltext0
	.uleb128 .LVL65-.Ltext0
	.uleb128 0x7
	.byte	0xa
	.value	0x401
	.byte	0x70
	.sleb128 0
	.byte	0x1c
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL65-.Ltext0
	.uleb128 .LFE25-.Ltext0
	.uleb128 0x7
	.byte	0xa
	.value	0x400
	.byte	0x70
	.sleb128 0
	.byte	0x1c
	.byte	0x9f
	.byte	0
.LVUS22:
	.uleb128 0
	.uleb128 .LVU154
	.uleb128 .LVU154
	.uleb128 .LVU158
	.uleb128 .LVU160
	.uleb128 0
.LLST22:
	.byte	0x4
	.uleb128 .LVL55-.Ltext0
	.uleb128 .LVL56-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL56-.Ltext0
	.uleb128 .LVL58-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL59-.Ltext0
	.uleb128 .LFE24-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS23:
	.uleb128 0
	.uleb128 .LVU156
	.uleb128 .LVU156
	.uleb128 .LVU161
	.uleb128 .LVU161
	.uleb128 0
.LLST23:
	.byte	0x4
	.uleb128 .LVL55-.Ltext0
	.uleb128 .LVL57-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL57-.Ltext0
	.uleb128 .LVL59-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL59-.Ltext0
	.uleb128 .LFE24-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS24:
	.uleb128 .LVU154
	.uleb128 .LVU162
.LLST24:
	.byte	0x4
	.uleb128 .LVL56-.Ltext0
	.uleb128 .LVL60-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS25:
	.uleb128 .LVU156
	.uleb128 .LVU162
.LLST25:
	.byte	0x4
	.uleb128 .LVL57-.Ltext0
	.uleb128 .LVL60-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS18:
	.uleb128 0
	.uleb128 .LVU142
	.uleb128 .LVU142
	.uleb128 0
.LLST18:
	.byte	0x4
	.uleb128 .LVL48-.Ltext0
	.uleb128 .LVL52-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL52-.Ltext0
	.uleb128 .LFE23-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS19:
	.uleb128 0
	.uleb128 .LVU139
	.uleb128 .LVU139
	.uleb128 0
.LLST19:
	.byte	0x4
	.uleb128 .LVL48-.Ltext0
	.uleb128 .LVL51-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LFE23-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS20:
	.uleb128 .LVU132
	.uleb128 .LVU135
	.uleb128 .LVU140
	.uleb128 .LVU142
	.uleb128 .LVU142
	.uleb128 .LVU144
.LLST20:
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LVL52-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL52-.Ltext0
	.uleb128 .LVL53-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS21:
	.uleb128 .LVU133
	.uleb128 .LVU135
	.uleb128 .LVU137
	.uleb128 .LVU139
	.uleb128 .LVU139
	.uleb128 .LVU146
.LLST21:
	.byte	0x4
	.uleb128 .LVL49-.Ltext0
	.uleb128 .LVL50-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL50-.Ltext0
	.uleb128 .LVL51-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL51-.Ltext0
	.uleb128 .LVL54-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS16:
	.uleb128 0
	.uleb128 .LVU125
	.uleb128 .LVU125
	.uleb128 0
.LLST16:
	.byte	0x4
	.uleb128 .LVL45-.Ltext0
	.uleb128 .LVL46-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL46-.Ltext0
	.uleb128 .LFE22-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS17:
	.uleb128 0
	.uleb128 .LVU127
	.uleb128 .LVU127
	.uleb128 0
.LLST17:
	.byte	0x4
	.uleb128 .LVL45-.Ltext0
	.uleb128 .LVL47-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL47-.Ltext0
	.uleb128 .LFE22-.Ltext0
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS15:
	.uleb128 0
	.uleb128 .LVU111
	.uleb128 .LVU111
	.uleb128 .LVU114
	.uleb128 .LVU114
	.uleb128 .LVU115
	.uleb128 .LVU115
	.uleb128 0
.LLST15:
	.byte	0x4
	.uleb128 .LVL40-.Ltext0
	.uleb128 .LVL41-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL41-.Ltext0
	.uleb128 .LVL43-.Ltext0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL43-.Ltext0
	.uleb128 .LVL44-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL44-.Ltext0
	.uleb128 .LFE21-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS14:
	.uleb128 0
	.uleb128 .LVU99
	.uleb128 .LVU99
	.uleb128 .LVU102
	.uleb128 .LVU102
	.uleb128 0
.LLST14:
	.byte	0x4
	.uleb128 .LVL36-.Ltext0
	.uleb128 .LVL37-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL37-.Ltext0
	.uleb128 .LVL39-.Ltext0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL39-.Ltext0
	.uleb128 .LFE20-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS11:
	.uleb128 0
	.uleb128 .LVU84
	.uleb128 .LVU84
	.uleb128 .LVU87
	.uleb128 .LVU87
	.uleb128 0
.LLST11:
	.byte	0x4
	.uleb128 .LVL30-.Ltext0
	.uleb128 .LVL33-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL33-.Ltext0
	.uleb128 .LVL34-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL34-.Ltext0
	.uleb128 .LFE19-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS12:
	.uleb128 .LVU78
	.uleb128 .LVU82
	.uleb128 .LVU82
	.uleb128 .LVU88
	.uleb128 .LVU88
	.uleb128 0
.LLST12:
	.byte	0x4
	.uleb128 .LVL31-.Ltext0
	.uleb128 .LVL32-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL32-.Ltext0
	.uleb128 .LVL35-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL35-.Ltext0
	.uleb128 .LFE19-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS13:
	.uleb128 .LVU84
	.uleb128 .LVU88
.LLST13:
	.byte	0x4
	.uleb128 .LVL33-.Ltext0
	.uleb128 .LVL35-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS8:
	.uleb128 0
	.uleb128 .LVU69
	.uleb128 .LVU69
	.uleb128 0
.LLST8:
	.byte	0x4
	.uleb128 .LVL24-.Ltext0
	.uleb128 .LVL27-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL27-.Ltext0
	.uleb128 .LFE18-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS9:
	.uleb128 .LVU62
	.uleb128 .LVU66
	.uleb128 .LVU66
	.uleb128 .LVU72
	.uleb128 .LVU72
	.uleb128 0
.LLST9:
	.byte	0x4
	.uleb128 .LVL25-.Ltext0
	.uleb128 .LVL26-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL29-.Ltext0
	.uleb128 .LFE18-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS10:
	.uleb128 .LVU67
	.uleb128 .LVU69
	.uleb128 .LVU69
	.uleb128 .LVU72
.LLST10:
	.byte	0x4
	.uleb128 .LVL26-.Ltext0
	.uleb128 .LVL27-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL27-.Ltext0
	.uleb128 .LVL29-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS6:
	.uleb128 0
	.uleb128 .LVU55
	.uleb128 .LVU55
	.uleb128 0
.LLST6:
	.byte	0x4
	.uleb128 .LVL18-.Ltext0
	.uleb128 .LVL22-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL22-.Ltext0
	.uleb128 .LFE17-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS7:
	.uleb128 .LVU49
	.uleb128 .LVU52
	.uleb128 .LVU52
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 0
.LLST7:
	.byte	0x4
	.uleb128 .LVL19-.Ltext0
	.uleb128 .LVL20-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL20-.Ltext0
	.uleb128 .LVL23-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL23-.Ltext0
	.uleb128 .LFE17-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS4:
	.uleb128 0
	.uleb128 .LVU42
	.uleb128 .LVU42
	.uleb128 0
.LLST4:
	.byte	0x4
	.uleb128 .LVL12-.Ltext0
	.uleb128 .LVL16-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL16-.Ltext0
	.uleb128 .LFE16-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS5:
	.uleb128 .LVU33
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU43
	.uleb128 .LVU43
	.uleb128 0
.LLST5:
	.byte	0x4
	.uleb128 .LVL13-.Ltext0
	.uleb128 .LVL14-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL14-.Ltext0
	.uleb128 .LVL17-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL17-.Ltext0
	.uleb128 .LFE16-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 0
.LLST2:
	.byte	0x4
	.uleb128 .LVL6-.Ltext0
	.uleb128 .LVL9-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL9-.Ltext0
	.uleb128 .LFE15-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS3:
	.uleb128 .LVU17
	.uleb128 .LVU20
	.uleb128 .LVU20
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 0
.LLST3:
	.byte	0x4
	.uleb128 .LVL7-.Ltext0
	.uleb128 .LVL8-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.Ltext0
	.uleb128 .LVL11-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL11-.Ltext0
	.uleb128 .LFE15-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU10
	.uleb128 .LVU10
	.uleb128 0
.LLST0:
	.byte	0x4
	.uleb128 .LVL0-.Ltext0
	.uleb128 .LVL4-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL4-.Ltext0
	.uleb128 .LFE14-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS1:
	.uleb128 .LVU3
	.uleb128 .LVU6
	.uleb128 .LVU6
	.uleb128 .LVU11
	.uleb128 .LVU11
	.uleb128 0
.LLST1:
	.byte	0x4
	.uleb128 .LVL1-.Ltext0
	.uleb128 .LVL2-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL2-.Ltext0
	.uleb128 .LVL5-.Ltext0
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL5-.Ltext0
	.uleb128 .LFE14-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS35:
	.uleb128 0
	.uleb128 .LVU249
	.uleb128 .LVU249
	.uleb128 0
.LLST35:
	.byte	0x4
	.uleb128 .LVL89-.Ltext0
	.uleb128 .LVL91-.Ltext0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL91-.Ltext0
	.uleb128 .LFE13-.Ltext0
	.uleb128 0x3
	.byte	0x72
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS36:
	.uleb128 .LVU246
	.uleb128 .LVU250
	.uleb128 .LVU250
	.uleb128 .LVU254
	.uleb128 .LVU254
	.uleb128 .LVU256
	.uleb128 .LVU256
	.uleb128 .LVU257
.LLST36:
	.byte	0x4
	.uleb128 .LVL90-.Ltext0
	.uleb128 .LVL92-.Ltext0
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL92-.Ltext0
	.uleb128 .LVL93-.Ltext0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL93-.Ltext0
	.uleb128 .LVL94-.Ltext0
	.uleb128 0x2
	.byte	0x70
	.sleb128 -8
	.byte	0x4
	.uleb128 .LVL94-.Ltext0
	.uleb128 .LVL95-.Ltext0
	.uleb128 0x1
	.byte	0x51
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
.LLRL39:
	.byte	0x4
	.uleb128 .LBB10-.Ltext0
	.uleb128 .LBE10-.Ltext0
	.byte	0x4
	.uleb128 .LBB13-.Ltext0
	.uleb128 .LBE13-.Ltext0
	.byte	0
.LLRL45:
	.byte	0x4
	.uleb128 .LBB16-.Ltext0
	.uleb128 .LBE16-.Ltext0
	.byte	0x4
	.uleb128 .LBB20-.Ltext0
	.uleb128 .LBE20-.Ltext0
	.byte	0x4
	.uleb128 .LBB21-.Ltext0
	.uleb128 .LBE21-.Ltext0
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF55:
	.string	"printf"
.LASF37:
	.string	"stationary_copy"
.LASF56:
	.string	"GNU C17 11.3.0 -msse4 -mfpmath=sse -m64 -mtune=generic -march=x86-64 -g -O1 -fno-inline -fno-optimize-sibling-calls -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection"
.LASF20:
	.string	"test2_fun"
.LASF17:
	.string	"test_descr"
.LASF35:
	.string	"test"
.LASF26:
	.string	"find_cpe"
.LASF10:
	.string	"next"
.LASF6:
	.string	"signed char"
.LASF49:
	.string	"list_sum2"
.LASF8:
	.string	"long int"
.LASF47:
	.string	"rlist_len"
.LASF27:
	.string	"double"
.LASF25:
	.string	"__printf_chk"
.LASF23:
	.string	"case_fun"
.LASF12:
	.string	"elem_fun_t"
.LASF44:
	.string	"odest"
.LASF3:
	.string	"unsigned int"
.LASF52:
	.string	"list_len_clear"
.LASF2:
	.string	"long unsigned int"
.LASF50:
	.string	"list_sum"
.LASF24:
	.string	"case2_descr"
.LASF11:
	.string	"data"
.LASF5:
	.string	"short unsigned int"
.LASF28:
	.string	"main_list"
.LASF29:
	.string	"run_test2"
.LASF46:
	.string	"rlist_sum"
.LASF53:
	.string	"list_len"
.LASF54:
	.string	"mylink"
.LASF16:
	.string	"test_fun"
.LASF45:
	.string	"list_copy"
.LASF38:
	.string	"dest"
.LASF21:
	.string	"test2_descr"
.LASF18:
	.string	"myindex"
.LASF51:
	.string	"list_sum_clear"
.LASF4:
	.string	"unsigned char"
.LASF19:
	.string	"list2_fun"
.LASF43:
	.string	"osrc"
.LASF7:
	.string	"short int"
.LASF41:
	.string	"ndest"
.LASF13:
	.string	"list_ele"
.LASF15:
	.string	"list_fun"
.LASF33:
	.string	"test2a"
.LASF32:
	.string	"test2b"
.LASF30:
	.string	"test2c"
.LASF9:
	.string	"char"
.LASF40:
	.string	"nsrc"
.LASF14:
	.string	"list_ptr"
.LASF39:
	.string	"plist_copy2"
.LASF42:
	.string	"plist_copy"
.LASF22:
	.string	"test_fun2"
.LASF57:
	.string	"__fmt"
.LASF31:
	.string	"onext"
.LASF48:
	.string	"pipe_sum2"
.LASF34:
	.string	"run_test"
.LASF36:
	.string	"main"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"list.c"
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
