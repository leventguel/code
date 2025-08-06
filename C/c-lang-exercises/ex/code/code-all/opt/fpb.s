	.file	"combine.c"
	.text
	.p2align 4
	.globl	combine1
	.type	combine1, @function
combine1:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	xorl	%ebx, %ebx
	subq	$24, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	leaq	4(%rsp), %r13
	movl	$0x3f800000, (%rsi)
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rbx, %rsi
	movq	%r13, %rdx
	movq	%r12, %rdi
	addq	$1, %rbx
	call	get_vec_element@PLT
	movss	0(%rbp), %xmm0
	mulss	4(%rsp), %xmm0
	movss	%xmm0, 0(%rbp)
.L2:
	movq	%r12, %rdi
	call	vec_length@PLT
	cmpq	%rbx, %rax
	jg	.L3
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L7
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	combine1, .-combine1
	.p2align 4
	.globl	combine2
	.type	combine2, @function
combine2:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$16, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	call	vec_length@PLT
	movl	$0x3f800000, 0(%rbp)
	testq	%rax, %rax
	jle	.L8
	movq	%rax, %r12
	xorl	%ebx, %ebx
	leaq	4(%rsp), %r14
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rbx, %rsi
	movq	%r14, %rdx
	movq	%r13, %rdi
	addq	$1, %rbx
	call	get_vec_element@PLT
	movss	0(%rbp), %xmm0
	mulss	4(%rsp), %xmm0
	movss	%xmm0, 0(%rbp)
	cmpq	%rbx, %r12
	jne	.L10
.L8:
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L14
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
.L14:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	combine2, .-combine2
	.p2align 4
	.globl	combine4b
	.type	combine4b, @function
combine4b:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	vec_length@PLT
	testq	%rax, %rax
	jle	.L19
	movq	(%rbx), %rcx
	movss	.LC0(%rip), %xmm0
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L18:
	cmpq	%rdx, %rcx
	jle	.L17
	movq	8(%rbx), %rdi
	mulss	(%rdi,%rdx,4), %xmm0
.L17:
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	.L18
	movss	%xmm0, 0(%rbp)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L19:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	movss	%xmm0, 0(%rbp)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5:
	.size	combine4b, .-combine4b
	.p2align 4
	.globl	combine3
	.type	combine3, @function
combine3:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %r12
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm0
	movss	%xmm0, (%rbx)
	testq	%r12, %r12
	jle	.L22
	leaq	(%rax,%r12,4), %rdx
	.p2align 4,,10
	.p2align 3
.L24:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	movss	%xmm0, (%rbx)
	cmpq	%rdx, %rax
	jne	.L24
.L22:
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	combine3, .-combine3
	.p2align 4
	.globl	combine3w
	.type	combine3w, @function
combine3w:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %r12
	call	get_vec_start@PLT
	testq	%r12, %r12
	jle	.L28
	movss	.LC0(%rip), %xmm0
	leaq	(%rax,%r12,4), %rdx
	.p2align 4,,10
	.p2align 3
.L30:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	movss	%xmm0, (%rbx)
	cmpq	%rdx, %rax
	jne	.L30
.L28:
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE3:
	.size	combine3w, .-combine3w
	.p2align 4
	.globl	combine4
	.type	combine4, @function
combine4:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	testq	%rbx, %rbx
	jle	.L36
	movss	.LC0(%rip), %xmm0
	leaq	(%rax,%rbx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L35:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rdx, %rax
	jne	.L35
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L36:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	movss	%xmm0, (%r12)
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	combine4, .-combine4
	.p2align 4
	.globl	combine4p
	.type	combine4p, @function
combine4p:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %r12
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm0
	leaq	(%rax,%r12,4), %rdx
	cmpq	%rdx, %rax
	jnb	.L40
	.p2align 4,,10
	.p2align 3
.L41:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rax, %rdx
	ja	.L41
.L40:
	movss	%xmm0, (%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6:
	.size	combine4p, .-combine4p
	.p2align 4
	.globl	combine5
	.type	combine5, @function
combine5:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$1, %rbx
	jle	.L49
	leaq	-2(%rbx), %rdi
	movss	.LC0(%rip), %xmm0
	movq	%rax, %rdx
	shrq	%rdi
	leaq	8(%rax,%rdi,8), %rcx
	.p2align 4,,10
	.p2align 3
.L47:
	mulss	(%rdx), %xmm0
	addq	$8, %rdx
	mulss	-4(%rdx), %xmm0
	cmpq	%rcx, %rdx
	jne	.L47
	leaq	2(%rdi,%rdi), %rdx
.L46:
	cmpq	%rbx, %rdx
	jge	.L48
	mulss	(%rax,%rdx,4), %xmm0
.L48:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L49:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	xorl	%edx, %edx
	jmp	.L46
	.cfi_endproc
.LFE7:
	.size	combine5, .-combine5
	.p2align 4
	.globl	unroll3a_combine
	.type	unroll3a_combine, @function
unroll3a_combine:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-2(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm0
	xorl	%edx, %edx
	testq	%rbx, %rbx
	jle	.L53
	.p2align 4,,10
	.p2align 3
.L54:
	mulss	(%rax,%rdx,4), %xmm0
	mulss	4(%rax,%rdx,4), %xmm0
	mulss	8(%rax,%rdx,4), %xmm0
	addq	$3, %rdx
	cmpq	%rdx, %rbx
	jg	.L54
.L53:
	cmpq	%rdx, %rbp
	jle	.L55
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
.L56:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L56
.L55:
	movss	%xmm0, 0(%r13)
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE8:
	.size	unroll3a_combine, .-unroll3a_combine
	.p2align 4
	.globl	combine5p
	.type	combine5p, @function
combine5p:
.LFB9:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	leaq	(%rbx,%rax,4), %rcx
	leaq	-4(%rcx), %rdx
	cmpq	%rdx, %rbx
	jnb	.L65
	movss	.LC0(%rip), %xmm0
	movq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L63:
	mulss	(%rax), %xmm0
	addq	$8, %rax
	mulss	-4(%rax), %xmm0
	cmpq	%rax, %rdx
	ja	.L63
	movq	%rcx, %rax
	subq	%rbx, %rax
	subq	$5, %rax
	shrq	$3, %rax
	leaq	8(%rbx,%rax,8), %rbx
.L62:
	cmpq	%rbx, %rcx
	jbe	.L64
	mulss	(%rbx), %xmm0
.L64:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L65:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	jmp	.L62
	.cfi_endproc
.LFE9:
	.size	combine5p, .-combine5p
	.p2align 4
	.globl	unroll2aw_combine
	.type	unroll2aw_combine, @function
unroll2aw_combine:
.LFB10:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$1, %rbx
	jle	.L72
	leaq	-2(%rbx), %rdi
	movss	.LC0(%rip), %xmm0
	movq	%rax, %rdx
	shrq	%rdi
	leaq	8(%rax,%rdi,8), %rcx
	.p2align 4,,10
	.p2align 3
.L70:
	mulss	(%rdx), %xmm0
	addq	$8, %rdx
	mulss	-4(%rdx), %xmm0
	cmpq	%rcx, %rdx
	jne	.L70
	leaq	2(%rdi,%rdi), %rdx
.L69:
	cmpq	%rbx, %rdx
	jge	.L71
	mulss	(%rax,%rdx,4), %xmm0
.L71:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L72:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	xorl	%edx, %edx
	jmp	.L69
	.cfi_endproc
.LFE10:
	.size	unroll2aw_combine, .-unroll2aw_combine
	.p2align 4
	.globl	unroll4a_combine
	.type	unroll4a_combine, @function
unroll4a_combine:
.LFB11:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$3, %rbx
	jle	.L80
	leaq	-4(%rbx), %rsi
	movss	.LC0(%rip), %xmm0
	movq	%rax, %rdx
	shrq	$2, %rsi
	movq	%rsi, %rcx
	salq	$4, %rcx
	leaq	16(%rax,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L77:
	mulss	(%rdx), %xmm0
	addq	$16, %rdx
	mulss	-12(%rdx), %xmm0
	mulss	-8(%rdx), %xmm0
	mulss	-4(%rdx), %xmm0
	cmpq	%rdx, %rcx
	jne	.L77
	leaq	4(,%rsi,4), %rdx
.L76:
	cmpq	%rdx, %rbx
	jle	.L78
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
.L79:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L79
.L78:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L80:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	xorl	%edx, %edx
	jmp	.L76
	.cfi_endproc
.LFE11:
	.size	unroll4a_combine, .-unroll4a_combine
	.p2align 4
	.globl	unroll5a_combine
	.type	unroll5a_combine, @function
unroll5a_combine:
.LFB12:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-4(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm0
	xorl	%edx, %edx
	testq	%rbx, %rbx
	jle	.L85
	.p2align 4,,10
	.p2align 3
.L86:
	mulss	(%rax,%rdx,4), %xmm0
	mulss	4(%rax,%rdx,4), %xmm0
	mulss	8(%rax,%rdx,4), %xmm0
	mulss	12(%rax,%rdx,4), %xmm0
	mulss	16(%rax,%rdx,4), %xmm0
	addq	$5, %rdx
	cmpq	%rdx, %rbx
	jg	.L86
.L85:
	cmpq	%rdx, %rbp
	jle	.L87
.L88:
	mulss	(%rax,%rdx,4), %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rbp
	jne	.L88
.L87:
	movss	%xmm0, 0(%r13)
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE12:
	.size	unroll5a_combine, .-unroll5a_combine
	.p2align 4
	.globl	unroll6a_combine
	.type	unroll6a_combine, @function
unroll6a_combine:
.LFB13:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r13, %rdi
	leaq	-5(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	testq	%rbx, %rbx
	jle	.L98
	movss	.LC0(%rip), %xmm0
	movq	%rax, %rdx
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L95:
	mulss	(%rdx), %xmm0
	addq	$6, %rcx
	addq	$24, %rdx
	mulss	-20(%rdx), %xmm0
	mulss	-16(%rdx), %xmm0
	mulss	-12(%rdx), %xmm0
	mulss	-8(%rdx), %xmm0
	mulss	-4(%rdx), %xmm0
	cmpq	%rcx, %rbx
	jg	.L95
.L94:
	cmpq	%rcx, %rbp
	jle	.L96
	leaq	(%rax,%rcx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L97:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L97
.L96:
	movss	%xmm0, (%r12)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L98:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	xorl	%ecx, %ecx
	jmp	.L94
	.cfi_endproc
.LFE13:
	.size	unroll6a_combine, .-unroll6a_combine
	.p2align 4
	.globl	unroll8a_combine
	.type	unroll8a_combine, @function
unroll8a_combine:
.LFB14:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movq	%rax, %rcx
	cmpq	$7, %rbp
	jle	.L107
	leaq	-8(%rbp), %rsi
	movss	.LC0(%rip), %xmm0
	shrq	$3, %rsi
	movq	%rsi, %rdx
	salq	$5, %rdx
	leaq	32(%rax,%rdx), %rdx
	.p2align 4,,10
	.p2align 3
.L104:
	mulss	(%rax), %xmm0
	addq	$32, %rax
	mulss	-28(%rax), %xmm0
	mulss	-24(%rax), %xmm0
	mulss	-20(%rax), %xmm0
	mulss	-16(%rax), %xmm0
	mulss	-12(%rax), %xmm0
	mulss	-8(%rax), %xmm0
	mulss	-4(%rax), %xmm0
	cmpq	%rax, %rdx
	jne	.L104
	leaq	8(,%rsi,8), %rax
.L103:
	cmpq	%rax, %rbp
	jle	.L105
	leaq	(%rcx,%rax,4), %rax
	leaq	(%rcx,%rbp,4), %rdx
	.p2align 4,,10
	.p2align 3
.L106:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	.L106
.L105:
	movss	%xmm0, (%rbx)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L107:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	xorl	%eax, %eax
	jmp	.L103
	.cfi_endproc
.LFE14:
	.size	unroll8a_combine, .-unroll8a_combine
	.p2align 4
	.globl	unroll16a_combine
	.type	unroll16a_combine, @function
unroll16a_combine:
.LFB15:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	movq	%rax, %rsi
	cmpq	$15, %rbx
	jle	.L116
	leaq	-16(%rbx), %rdx
	movss	.LC0(%rip), %xmm0
	shrq	$4, %rdx
	movq	%rdx, %rcx
	salq	$6, %rcx
	leaq	64(%rax,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L113:
	mulss	(%rax), %xmm0
	addq	$64, %rax
	mulss	-60(%rax), %xmm0
	mulss	-56(%rax), %xmm0
	mulss	-52(%rax), %xmm0
	mulss	-48(%rax), %xmm0
	mulss	-44(%rax), %xmm0
	mulss	-40(%rax), %xmm0
	mulss	-36(%rax), %xmm0
	mulss	-32(%rax), %xmm0
	mulss	-28(%rax), %xmm0
	mulss	-24(%rax), %xmm0
	mulss	-20(%rax), %xmm0
	mulss	-16(%rax), %xmm0
	mulss	-12(%rax), %xmm0
	mulss	-8(%rax), %xmm0
	mulss	-4(%rax), %xmm0
	cmpq	%rax, %rcx
	jne	.L113
	addq	$1, %rdx
	salq	$4, %rdx
.L112:
	cmpq	%rdx, %rbx
	jle	.L114
	leaq	(%rsi,%rdx,4), %rax
	leaq	(%rsi,%rbx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L115:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	.L115
.L114:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, 0(%rbp)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L116:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	xorl	%edx, %edx
	jmp	.L112
	.cfi_endproc
.LFE15:
	.size	unroll16a_combine, .-unroll16a_combine
	.p2align 4
	.globl	unroll2_combine
	.type	unroll2_combine, @function
unroll2_combine:
.LFB16:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	movq	%rax, %rdx
	movq	%rbx, %rax
	shrq	$63, %rax
	leaq	(%rbx,%rax), %rsi
	andl	$1, %esi
	subq	%rax, %rsi
	subq	%rsi, %rbx
	salq	$2, %rbx
	leaq	(%rdx,%rbx), %rcx
	cmpq	%rcx, %rdx
	jnb	.L125
	movss	.LC0(%rip), %xmm0
	movq	%rdx, %rax
	.p2align 4,,10
	.p2align 3
.L122:
	mulss	(%rax), %xmm0
	addq	$8, %rax
	mulss	-4(%rax), %xmm0
	cmpq	%rax, %rcx
	ja	.L122
	subq	$1, %rbx
	shrq	$3, %rbx
	leaq	8(%rdx,%rbx,8), %rdx
.L121:
	leaq	(%rcx,%rsi,4), %rax
	cmpq	%rdx, %rax
	jbe	.L123
	.p2align 4,,10
	.p2align 3
.L124:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L124
.L123:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, 0(%rbp)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L125:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	jmp	.L121
	.cfi_endproc
.LFE16:
	.size	unroll2_combine, .-unroll2_combine
	.p2align 4
	.globl	unroll3_combine
	.type	unroll3_combine, @function
unroll3_combine:
.LFB17:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	leaq	0(,%rbx,4), %rdi
	movss	.LC0(%rip), %xmm0
	leaq	-8(%rax,%rdi), %rcx
	movq	%rax, %rdx
	cmpq	%rcx, %rax
	jnb	.L130
	.p2align 4,,10
	.p2align 3
.L131:
	mulss	(%rdx), %xmm0
	addq	$12, %rdx
	mulss	-8(%rdx), %xmm0
	mulss	-4(%rdx), %xmm0
	cmpq	%rdx, %rcx
	ja	.L131
.L130:
	addq	%rdi, %rax
	cmpq	%rdx, %rax
	jbe	.L132
	.p2align 4,,10
	.p2align 3
.L133:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L133
.L132:
	popq	%rbx
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE17:
	.size	unroll3_combine, .-unroll3_combine
	.p2align 4
	.globl	unroll4_combine
	.type	unroll4_combine, @function
unroll4_combine:
.LFB18:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	leaq	0(,%rbx,4), %rsi
	movss	.LC0(%rip), %xmm0
	leaq	-12(%rax,%rsi), %rcx
	movq	%rax, %rdx
	cmpq	%rcx, %rax
	jnb	.L139
	.p2align 4,,10
	.p2align 3
.L140:
	mulss	(%rdx), %xmm0
	addq	$16, %rdx
	mulss	-12(%rdx), %xmm0
	mulss	-8(%rdx), %xmm0
	mulss	-4(%rdx), %xmm0
	cmpq	%rdx, %rcx
	ja	.L140
	leaq	-13(%rsi), %rdx
	andq	$-16, %rdx
	leaq	16(%rax,%rdx), %rdx
.L139:
	addq	%rsi, %rax
	cmpq	%rdx, %rax
	jbe	.L141
	.p2align 4,,10
	.p2align 3
.L142:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L142
.L141:
	popq	%rbx
	.cfi_def_cfa_offset 24
	movss	%xmm0, 0(%rbp)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE18:
	.size	unroll4_combine, .-unroll4_combine
	.p2align 4
	.globl	unroll8_combine
	.type	unroll8_combine, @function
unroll8_combine:
.LFB19:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	movq	%rax, %rdx
	movq	%rbx, %rax
	sarq	$63, %rax
	shrq	$61, %rax
	leaq	(%rbx,%rax), %rcx
	andl	$7, %ecx
	subq	%rax, %rcx
	subq	%rcx, %rbx
	salq	$2, %rbx
	leaq	(%rdx,%rbx), %rsi
	cmpq	%rsi, %rdx
	jnb	.L152
	movss	.LC0(%rip), %xmm0
	movq	%rdx, %rax
	.p2align 4,,10
	.p2align 3
.L149:
	mulss	(%rax), %xmm0
	addq	$32, %rax
	mulss	-28(%rax), %xmm0
	mulss	-24(%rax), %xmm0
	mulss	-20(%rax), %xmm0
	mulss	-16(%rax), %xmm0
	mulss	-12(%rax), %xmm0
	mulss	-8(%rax), %xmm0
	mulss	-4(%rax), %xmm0
	cmpq	%rax, %rsi
	ja	.L149
	subq	$1, %rbx
	andq	$-32, %rbx
	leaq	32(%rdx,%rbx), %rdx
.L148:
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%rdx, %rax
	jbe	.L150
	.p2align 4,,10
	.p2align 3
.L151:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L151
.L150:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, 0(%rbp)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L152:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	jmp	.L148
	.cfi_endproc
.LFE19:
	.size	unroll8_combine, .-unroll8_combine
	.p2align 4
	.globl	unroll16_combine
	.type	unroll16_combine, @function
unroll16_combine:
.LFB20:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movq	%rax, %rdx
	movq	%rbp, %rax
	sarq	$63, %rax
	shrq	$60, %rax
	leaq	0(%rbp,%rax), %rdi
	andl	$15, %edi
	subq	%rax, %rdi
	subq	%rdi, %rbp
	leaq	0(,%rbp,4), %rcx
	leaq	(%rdx,%rcx), %rsi
	cmpq	%rsi, %rdx
	jnb	.L161
	movss	.LC0(%rip), %xmm0
	movq	%rdx, %rax
	.p2align 4,,10
	.p2align 3
.L158:
	mulss	(%rax), %xmm0
	addq	$64, %rax
	mulss	-60(%rax), %xmm0
	mulss	-56(%rax), %xmm0
	mulss	-52(%rax), %xmm0
	mulss	-48(%rax), %xmm0
	mulss	-44(%rax), %xmm0
	mulss	-40(%rax), %xmm0
	mulss	-36(%rax), %xmm0
	mulss	-32(%rax), %xmm0
	mulss	-28(%rax), %xmm0
	mulss	-24(%rax), %xmm0
	mulss	-20(%rax), %xmm0
	mulss	-16(%rax), %xmm0
	mulss	-12(%rax), %xmm0
	mulss	-8(%rax), %xmm0
	mulss	-4(%rax), %xmm0
	cmpq	%rax, %rsi
	ja	.L158
	subq	$1, %rcx
	andq	$-64, %rcx
	leaq	64(%rdx,%rcx), %rdx
.L157:
	leaq	(%rsi,%rdi,4), %rax
	cmpq	%rdx, %rax
	jbe	.L159
	.p2align 4,,10
	.p2align 3
.L160:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L160
.L159:
	movss	%xmm0, (%rbx)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L161:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	jmp	.L157
	.cfi_endproc
.LFE20:
	.size	unroll16_combine, .-unroll16_combine
	.p2align 4
	.globl	combine6
	.type	combine6, @function
combine6:
.LFB21:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$1, %rbx
	jle	.L170
	movss	.LC0(%rip), %xmm1
	leaq	-2(%rbx), %rsi
	movq	%rax, %rdx
	shrq	%rsi
	leaq	8(%rax,%rsi,8), %rcx
	movaps	%xmm1, %xmm0
	.p2align 4,,10
	.p2align 3
.L167:
	mulss	(%rdx), %xmm0
	addq	$8, %rdx
	mulss	-4(%rdx), %xmm1
	cmpq	%rcx, %rdx
	jne	.L167
	leaq	2(%rsi,%rsi), %rdx
.L166:
	cmpq	%rdx, %rbx
	jle	.L168
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
	.p2align 4,,10
	.p2align 3
.L169:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L169
.L168:
	mulss	%xmm1, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	movss	%xmm0, (%r12)
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L170:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	movaps	%xmm1, %xmm0
	jmp	.L166
	.cfi_endproc
.LFE21:
	.size	combine6, .-combine6
	.p2align 4
	.globl	unroll4x2a_combine
	.type	unroll4x2a_combine, @function
unroll4x2a_combine:
.LFB22:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$3, %rbx
	jle	.L179
	leaq	-4(%rbx), %rsi
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	shrq	$2, %rsi
	movq	%rsi, %rcx
	movaps	%xmm1, %xmm0
	salq	$4, %rcx
	leaq	16(%rax,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L176:
	mulss	(%rdx), %xmm0
	addq	$16, %rdx
	mulss	-12(%rdx), %xmm1
	mulss	-8(%rdx), %xmm0
	mulss	-4(%rdx), %xmm1
	cmpq	%rdx, %rcx
	jne	.L176
	leaq	4(,%rsi,4), %rdx
.L175:
	cmpq	%rdx, %rbx
	jle	.L177
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
	.p2align 4,,10
	.p2align 3
.L178:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L178
.L177:
	mulss	%xmm1, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	movss	%xmm0, (%r12)
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L179:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	movaps	%xmm1, %xmm0
	jmp	.L175
	.cfi_endproc
.LFE22:
	.size	unroll4x2a_combine, .-unroll4x2a_combine
	.p2align 4
	.globl	unroll8x2a_combine
	.type	unroll8x2a_combine, @function
unroll8x2a_combine:
.LFB23:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	movq	%rax, %rcx
	cmpq	$7, %rbx
	jle	.L188
	leaq	-8(%rbx), %rsi
	movss	.LC0(%rip), %xmm1
	shrq	$3, %rsi
	movq	%rsi, %rdx
	movaps	%xmm1, %xmm0
	salq	$5, %rdx
	leaq	32(%rax,%rdx), %rdx
	.p2align 4,,10
	.p2align 3
.L185:
	mulss	(%rax), %xmm0
	addq	$32, %rax
	mulss	-28(%rax), %xmm1
	mulss	-24(%rax), %xmm0
	mulss	-20(%rax), %xmm1
	mulss	-16(%rax), %xmm0
	mulss	-12(%rax), %xmm1
	mulss	-8(%rax), %xmm0
	mulss	-4(%rax), %xmm1
	cmpq	%rax, %rdx
	jne	.L185
	leaq	8(,%rsi,8), %rax
.L184:
	cmpq	%rax, %rbx
	jle	.L186
	leaq	(%rcx,%rax,4), %rax
	leaq	(%rcx,%rbx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L187:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	.L187
.L186:
	mulss	%xmm1, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, 0(%rbp)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L188:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%eax, %eax
	movaps	%xmm1, %xmm0
	jmp	.L184
	.cfi_endproc
.LFE23:
	.size	unroll8x2a_combine, .-unroll8x2a_combine
	.p2align 4
	.globl	unroll3x3a_combine
	.type	unroll3x3a_combine, @function
unroll3x3a_combine:
.LFB24:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbp
	leaq	-2(%rax), %rbx
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm0
	testq	%rbx, %rbx
	jle	.L193
	.p2align 4,,10
	.p2align 3
.L194:
	mulss	(%rax,%rdx,4), %xmm0
	mulss	4(%rax,%rdx,4), %xmm2
	mulss	8(%rax,%rdx,4), %xmm1
	addq	$3, %rdx
	cmpq	%rdx, %rbx
	jg	.L194
.L193:
	cmpq	%rdx, %rbp
	jle	.L195
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L196:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L196
.L195:
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, 0(%r13)
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE24:
	.size	unroll3x3a_combine, .-unroll3x3a_combine
	.p2align 4
	.globl	unroll4x4a_combine
	.type	unroll4x4a_combine, @function
unroll4x4a_combine:
.LFB25:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$3, %rbx
	jle	.L206
	leaq	-4(%rbx), %rsi
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	shrq	$2, %rsi
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm0
	movq	%rsi, %rcx
	salq	$4, %rcx
	leaq	16(%rax,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L203:
	mulss	(%rdx), %xmm0
	addq	$16, %rdx
	mulss	-12(%rdx), %xmm3
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rdx, %rcx
	jne	.L203
	leaq	4(,%rsi,4), %rdx
.L202:
	cmpq	%rdx, %rbx
	jle	.L204
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
	.p2align 4,,10
	.p2align 3
.L205:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L205
.L204:
	mulss	%xmm3, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, (%r12)
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L206:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm0
	jmp	.L202
	.cfi_endproc
.LFE25:
	.size	unroll4x4a_combine, .-unroll4x4a_combine
	.p2align 4
	.globl	unroll8x4a_combine
	.type	unroll8x4a_combine, @function
unroll8x4a_combine:
.LFB26:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$7, %rbx
	jle	.L215
	leaq	-8(%rbx), %rsi
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	shrq	$3, %rsi
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm0
	movq	%rsi, %rcx
	salq	$5, %rcx
	leaq	32(%rax,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L212:
	mulss	(%rdx), %xmm0
	addq	$32, %rdx
	mulss	-28(%rdx), %xmm3
	mulss	-24(%rdx), %xmm2
	mulss	-20(%rdx), %xmm1
	mulss	-16(%rdx), %xmm0
	mulss	-12(%rdx), %xmm3
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rdx, %rcx
	jne	.L212
	leaq	8(,%rsi,8), %rdx
.L211:
	cmpq	%rdx, %rbx
	jle	.L213
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
	.p2align 4,,10
	.p2align 3
.L214:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L214
.L213:
	mulss	%xmm3, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, 0(%rbp)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L215:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm0
	jmp	.L211
	.cfi_endproc
.LFE26:
	.size	unroll8x4a_combine, .-unroll8x4a_combine
	.p2align 4
	.globl	unroll12x6a_combine
	.type	unroll12x6a_combine, @function
unroll12x6a_combine:
.LFB27:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r13, %rdi
	leaq	-11(%rax), %rbx
	movq	%rax, %r12
	call	get_vec_start@PLT
	testq	%rbx, %rbx
	jle	.L224
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	xorl	%ecx, %ecx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm0
	.p2align 4,,10
	.p2align 3
.L221:
	mulss	(%rdx), %xmm0
	addq	$12, %rcx
	addq	$48, %rdx
	mulss	-44(%rdx), %xmm4
	mulss	-40(%rdx), %xmm3
	mulss	-36(%rdx), %xmm5
	mulss	-32(%rdx), %xmm2
	mulss	-28(%rdx), %xmm1
	mulss	-24(%rdx), %xmm0
	mulss	-20(%rdx), %xmm4
	mulss	-16(%rdx), %xmm3
	mulss	-12(%rdx), %xmm5
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rcx, %rbx
	jg	.L221
	mulss	%xmm5, %xmm3
	mulss	%xmm1, %xmm2
.L220:
	cmpq	%rcx, %r12
	jle	.L222
	leaq	(%rax,%rcx,4), %rdx
	leaq	(%rax,%r12,4), %rax
	.p2align 4,,10
	.p2align 3
.L223:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L223
.L222:
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	movss	%xmm0, 0(%rbp)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L224:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm2
	xorl	%ecx, %ecx
	movaps	%xmm2, %xmm3
	movaps	%xmm2, %xmm4
	movaps	%xmm2, %xmm0
	jmp	.L220
	.cfi_endproc
.LFE27:
	.size	unroll12x6a_combine, .-unroll12x6a_combine
	.p2align 4
	.globl	unroll12x12a_combine
	.type	unroll12x12a_combine, @function
unroll12x12a_combine:
.LFB28:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-11(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	testq	%rbx, %rbx
	jle	.L233
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	xorl	%ecx, %ecx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm8
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm9
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm10
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm11
	movaps	%xmm1, %xmm6
	movaps	%xmm1, %xmm7
	movaps	%xmm1, %xmm0
	.p2align 4,,10
	.p2align 3
.L230:
	mulss	(%rdx), %xmm0
	addq	$12, %rcx
	addq	$48, %rdx
	mulss	-24(%rdx), %xmm4
	mulss	-44(%rdx), %xmm7
	mulss	-20(%rdx), %xmm9
	mulss	-40(%rdx), %xmm6
	mulss	-16(%rdx), %xmm3
	mulss	-36(%rdx), %xmm11
	mulss	-12(%rdx), %xmm8
	mulss	-32(%rdx), %xmm5
	mulss	-8(%rdx), %xmm2
	mulss	-28(%rdx), %xmm10
	mulss	-4(%rdx), %xmm1
	cmpq	%rcx, %rbx
	jg	.L230
	mulss	%xmm11, %xmm6
	mulss	%xmm10, %xmm5
	mulss	%xmm9, %xmm4
	mulss	%xmm8, %xmm3
	mulss	%xmm1, %xmm2
.L229:
	cmpq	%rcx, %rbp
	jle	.L231
	leaq	(%rax,%rcx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L232:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L232
.L231:
	mulss	%xmm7, %xmm0
	mulss	%xmm6, %xmm0
	mulss	%xmm5, %xmm0
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	movss	%xmm0, 0(%r13)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L233:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm2
	xorl	%ecx, %ecx
	movaps	%xmm2, %xmm3
	movaps	%xmm2, %xmm4
	movaps	%xmm2, %xmm5
	movaps	%xmm2, %xmm6
	movaps	%xmm2, %xmm7
	movaps	%xmm2, %xmm0
	jmp	.L229
	.cfi_endproc
.LFE28:
	.size	unroll12x12a_combine, .-unroll12x12a_combine
	.p2align 4
	.globl	unroll5x5a_combine
	.type	unroll5x5a_combine, @function
unroll5x5a_combine:
.LFB29:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbp
	leaq	-4(%rax), %rbx
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm0
	testq	%rbx, %rbx
	jle	.L238
	.p2align 4,,10
	.p2align 3
.L239:
	mulss	(%rax,%rdx,4), %xmm0
	mulss	4(%rax,%rdx,4), %xmm4
	mulss	8(%rax,%rdx,4), %xmm3
	mulss	12(%rax,%rdx,4), %xmm2
	mulss	16(%rax,%rdx,4), %xmm1
	addq	$5, %rdx
	cmpq	%rdx, %rbx
	jg	.L239
.L238:
	cmpq	%rdx, %rbp
	jle	.L240
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L241:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L241
.L240:
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, 0(%r13)
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE29:
	.size	unroll5x5a_combine, .-unroll5x5a_combine
	.p2align 4
	.globl	unroll6x6a_combine
	.type	unroll6x6a_combine, @function
unroll6x6a_combine:
.LFB30:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-5(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	testq	%rbx, %rbx
	jle	.L251
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	xorl	%ecx, %ecx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm0
	.p2align 4,,10
	.p2align 3
.L248:
	mulss	(%rdx), %xmm0
	addq	$6, %rcx
	addq	$24, %rdx
	mulss	-20(%rdx), %xmm5
	mulss	-16(%rdx), %xmm4
	mulss	-12(%rdx), %xmm3
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rcx, %rbx
	jg	.L248
.L247:
	cmpq	%rcx, %rbp
	jle	.L249
	leaq	(%rax,%rcx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L250:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L250
.L249:
	mulss	%xmm5, %xmm0
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, 0(%r13)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L251:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%ecx, %ecx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm0
	jmp	.L247
	.cfi_endproc
.LFE30:
	.size	unroll6x6a_combine, .-unroll6x6a_combine
	.p2align 4
	.globl	unroll8x8a_combine
	.type	unroll8x8a_combine, @function
unroll8x8a_combine:
.LFB31:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$7, %rbx
	jle	.L260
	leaq	-8(%rbx), %rsi
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	shrq	$3, %rsi
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movq	%rsi, %rcx
	movaps	%xmm1, %xmm5
	salq	$5, %rcx
	movaps	%xmm1, %xmm6
	movaps	%xmm1, %xmm7
	leaq	32(%rax,%rcx), %rcx
	movaps	%xmm1, %xmm0
	.p2align 4,,10
	.p2align 3
.L257:
	mulss	(%rdx), %xmm0
	addq	$32, %rdx
	mulss	-28(%rdx), %xmm7
	mulss	-24(%rdx), %xmm6
	mulss	-20(%rdx), %xmm5
	mulss	-16(%rdx), %xmm4
	mulss	-12(%rdx), %xmm3
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rdx, %rcx
	jne	.L257
	leaq	8(,%rsi,8), %rdx
.L256:
	cmpq	%rdx, %rbx
	jle	.L258
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
	.p2align 4,,10
	.p2align 3
.L259:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L259
.L258:
	mulss	%xmm7, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	mulss	%xmm6, %xmm0
	mulss	%xmm5, %xmm0
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, (%r12)
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L260:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm6
	movaps	%xmm1, %xmm7
	movaps	%xmm1, %xmm0
	jmp	.L256
	.cfi_endproc
.LFE31:
	.size	unroll8x8a_combine, .-unroll8x8a_combine
	.p2align 4
	.globl	unroll10x10a_combine
	.type	unroll10x10a_combine, @function
unroll10x10a_combine:
.LFB32:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-9(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	testq	%rbx, %rbx
	jle	.L269
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	xorl	%ecx, %ecx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm6
	movaps	%xmm1, %xmm7
	movaps	%xmm1, %xmm8
	movaps	%xmm1, %xmm9
	movaps	%xmm1, %xmm0
	.p2align 4,,10
	.p2align 3
.L266:
	mulss	(%rdx), %xmm0
	addq	$10, %rcx
	addq	$40, %rdx
	mulss	-36(%rdx), %xmm9
	mulss	-32(%rdx), %xmm8
	mulss	-28(%rdx), %xmm7
	mulss	-24(%rdx), %xmm6
	mulss	-20(%rdx), %xmm5
	mulss	-16(%rdx), %xmm4
	mulss	-12(%rdx), %xmm3
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rcx, %rbx
	jg	.L266
.L265:
	cmpq	%rcx, %rbp
	jle	.L267
	leaq	(%rax,%rcx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L268:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L268
.L267:
	mulss	%xmm9, %xmm0
	mulss	%xmm8, %xmm0
	mulss	%xmm7, %xmm0
	mulss	%xmm6, %xmm0
	mulss	%xmm5, %xmm0
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, 0(%r13)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L269:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%ecx, %ecx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm6
	movaps	%xmm1, %xmm7
	movaps	%xmm1, %xmm8
	movaps	%xmm1, %xmm9
	movaps	%xmm1, %xmm0
	jmp	.L265
	.cfi_endproc
.LFE32:
	.size	unroll10x10a_combine, .-unroll10x10a_combine
	.p2align 4
	.globl	unrollx2as_combine
	.type	unrollx2as_combine, @function
unrollx2as_combine:
.LFB33:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r13, %rdi
	movq	%rax, %rbx
	movq	%rax, %rbp
	shrq	$63, %rbx
	addq	%rax, %rbx
	sarq	%rbx
	call	get_vec_start@PLT
	cmpq	$1, %rbp
	jle	.L278
	movss	.LC0(%rip), %xmm0
	leaq	(%rax,%rbx,4), %rcx
	xorl	%edx, %edx
	movaps	%xmm0, %xmm1
	.p2align 4,,10
	.p2align 3
.L275:
	mulss	(%rax,%rdx,4), %xmm1
	mulss	(%rcx,%rdx,4), %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rbx
	jg	.L275
.L274:
	leaq	(%rbx,%rbx), %rdx
	cmpq	%rdx, %rbp
	jle	.L276
	leaq	(%rax,%rbx,8), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L277:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L277
.L276:
	mulss	%xmm0, %xmm1
	movss	%xmm1, (%r12)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L278:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm0
	movaps	%xmm0, %xmm1
	jmp	.L274
	.cfi_endproc
.LFE33:
	.size	unrollx2as_combine, .-unrollx2as_combine
	.p2align 4
	.globl	unroll8x2_combine
	.type	unroll8x2_combine, @function
unroll8x2_combine:
.LFB35:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm1
	leaq	0(,%rbp,4), %rsi
	leaq	-28(%rax,%rsi), %rcx
	movq	%rax, %rdx
	movaps	%xmm1, %xmm0
	cmpq	%rcx, %rax
	jnb	.L283
	.p2align 4,,10
	.p2align 3
.L284:
	mulss	(%rdx), %xmm0
	addq	$32, %rdx
	mulss	-28(%rdx), %xmm1
	mulss	-24(%rdx), %xmm0
	mulss	-20(%rdx), %xmm1
	mulss	-16(%rdx), %xmm0
	mulss	-12(%rdx), %xmm1
	mulss	-8(%rdx), %xmm0
	mulss	-4(%rdx), %xmm1
	cmpq	%rdx, %rcx
	ja	.L284
	leaq	-29(%rsi), %rdx
	andq	$-32, %rdx
	leaq	32(%rax,%rdx), %rdx
.L283:
	addq	%rsi, %rax
	cmpq	%rdx, %rax
	jbe	.L285
	.p2align 4,,10
	.p2align 3
.L286:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L286
.L285:
	mulss	%xmm1, %xmm0
	movss	%xmm0, (%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE35:
	.size	unroll8x2_combine, .-unroll8x2_combine
	.p2align 4
	.globl	unroll9x3_combine
	.type	unroll9x3_combine, @function
unroll9x3_combine:
.LFB36:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm1
	leaq	0(,%rbp,4), %rsi
	leaq	-32(%rax,%rsi), %rcx
	movq	%rax, %rdx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm0
	cmpq	%rcx, %rax
	jnb	.L292
	.p2align 4,,10
	.p2align 3
.L293:
	mulss	(%rdx), %xmm0
	addq	$36, %rdx
	mulss	-32(%rdx), %xmm2
	mulss	-28(%rdx), %xmm1
	mulss	-24(%rdx), %xmm0
	mulss	-20(%rdx), %xmm2
	mulss	-16(%rdx), %xmm1
	mulss	-12(%rdx), %xmm0
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rdx, %rcx
	ja	.L293
.L292:
	addq	%rsi, %rax
	cmpq	%rdx, %rax
	jbe	.L294
	.p2align 4,,10
	.p2align 3
.L295:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L295
.L294:
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, (%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE36:
	.size	unroll9x3_combine, .-unroll9x3_combine
	.p2align 4
	.globl	unroll8x4_combine
	.type	unroll8x4_combine, @function
unroll8x4_combine:
.LFB37:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm1
	leaq	0(,%rbp,4), %rsi
	leaq	-28(%rax,%rsi), %rcx
	movq	%rax, %rdx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm0
	cmpq	%rcx, %rax
	jnb	.L301
	.p2align 4,,10
	.p2align 3
.L302:
	mulss	(%rdx), %xmm0
	addq	$32, %rdx
	mulss	-28(%rdx), %xmm3
	mulss	-24(%rdx), %xmm2
	mulss	-20(%rdx), %xmm1
	mulss	-16(%rdx), %xmm0
	mulss	-12(%rdx), %xmm3
	mulss	-8(%rdx), %xmm2
	mulss	-4(%rdx), %xmm1
	cmpq	%rdx, %rcx
	ja	.L302
	leaq	-29(%rsi), %rdx
	andq	$-32, %rdx
	leaq	32(%rax,%rdx), %rdx
.L301:
	addq	%rsi, %rax
	cmpq	%rdx, %rax
	jbe	.L303
	.p2align 4,,10
	.p2align 3
.L304:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L304
.L303:
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
	movss	%xmm0, (%rbx)
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE37:
	.size	unroll8x4_combine, .-unroll8x4_combine
	.p2align 4
	.globl	unroll8x8_combine
	.type	unroll8x8_combine, @function
unroll8x8_combine:
.LFB38:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm1
	leaq	0(,%rbx,4), %rsi
	leaq	-28(%rax,%rsi), %rcx
	movq	%rax, %rdx
	movaps	%xmm1, %xmm5
	movaps	%xmm1, %xmm0
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm2
	cmpq	%rcx, %rax
	jnb	.L314
	movaps	%xmm1, %xmm3
	.p2align 4,,10
	.p2align 3
.L311:
	mulss	(%rdx), %xmm0
	addq	$32, %rdx
	mulss	-28(%rdx), %xmm5
	mulss	-24(%rdx), %xmm1
	mulss	-20(%rdx), %xmm4
	mulss	-16(%rdx), %xmm3
	mulss	-4(%rdx), %xmm2
	cmpq	%rdx, %rcx
	ja	.L311
	leaq	-29(%rsi), %rcx
	shrq	$5, %rcx
	leaq	1(%rcx), %rdx
	salq	$5, %rcx
	movss	20(%rax,%rcx), %xmm6
	mulss	24(%rax,%rcx), %xmm6
	salq	$5, %rdx
	addq	%rax, %rdx
.L310:
	addq	%rsi, %rax
	cmpq	%rdx, %rax
	jbe	.L312
	.p2align 4,,10
	.p2align 3
.L313:
	mulss	(%rdx), %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rax
	ja	.L313
.L312:
	mulss	%xmm5, %xmm0
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	mulss	%xmm1, %xmm0
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm6, %xmm0
	mulss	%xmm2, %xmm0
	movss	%xmm0, 0(%rbp)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L314:
	.cfi_restore_state
	movaps	%xmm1, %xmm6
	movaps	%xmm1, %xmm3
	jmp	.L310
	.cfi_endproc
.LFE38:
	.size	unroll8x8_combine, .-unroll8x8_combine
	.p2align 4
	.globl	combine7
	.type	combine7, @function
combine7:
.LFB39:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$1, %rbx
	jle	.L322
	leaq	-2(%rbx), %rdi
	movss	.LC0(%rip), %xmm1
	movq	%rax, %rdx
	shrq	%rdi
	leaq	8(%rax,%rdi,8), %rcx
	.p2align 4,,10
	.p2align 3
.L320:
	movss	(%rdx), %xmm0
	mulss	4(%rdx), %xmm0
	addq	$8, %rdx
	mulss	%xmm0, %xmm1
	cmpq	%rcx, %rdx
	jne	.L320
	leaq	2(%rdi,%rdi), %rdx
.L319:
	cmpq	%rbx, %rdx
	jge	.L321
	mulss	(%rax,%rdx,4), %xmm1
.L321:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm1, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L322:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	jmp	.L319
	.cfi_endproc
.LFE39:
	.size	combine7, .-combine7
	.p2align 4
	.globl	unroll3aa_combine
	.type	unroll3aa_combine, @function
unroll3aa_combine:
.LFB40:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-2(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm1
	xorl	%edx, %edx
	testq	%rbx, %rbx
	jle	.L326
	.p2align 4,,10
	.p2align 3
.L327:
	movss	(%rax,%rdx,4), %xmm0
	mulss	4(%rax,%rdx,4), %xmm0
	mulss	8(%rax,%rdx,4), %xmm0
	addq	$3, %rdx
	mulss	%xmm0, %xmm1
	cmpq	%rdx, %rbx
	jg	.L327
.L326:
	cmpq	%rdx, %rbp
	jle	.L328
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
.L329:
	mulss	(%rdx), %xmm1
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L329
.L328:
	movss	%xmm1, 0(%r13)
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE40:
	.size	unroll3aa_combine, .-unroll3aa_combine
	.p2align 4
	.globl	unroll4aa_combine
	.type	unroll4aa_combine, @function
unroll4aa_combine:
.LFB41:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$3, %rbx
	jle	.L339
	leaq	-4(%rbx), %rsi
	movss	.LC0(%rip), %xmm2
	movq	%rax, %rdx
	shrq	$2, %rsi
	movq	%rsi, %rcx
	salq	$4, %rcx
	leaq	16(%rax,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L336:
	movss	(%rdx), %xmm0
	movss	8(%rdx), %xmm1
	addq	$16, %rdx
	mulss	-12(%rdx), %xmm0
	mulss	-4(%rdx), %xmm1
	mulss	%xmm1, %xmm0
	mulss	%xmm0, %xmm2
	cmpq	%rdx, %rcx
	jne	.L336
	leaq	4(,%rsi,4), %rdx
.L335:
	cmpq	%rdx, %rbx
	jle	.L337
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
.L338:
	mulss	(%rdx), %xmm2
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L338
.L337:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm2, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L339:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm2
	xorl	%edx, %edx
	jmp	.L335
	.cfi_endproc
.LFE41:
	.size	unroll4aa_combine, .-unroll4aa_combine
	.p2align 4
	.globl	unroll5aa_combine
	.type	unroll5aa_combine, @function
unroll5aa_combine:
.LFB42:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-4(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	movss	.LC0(%rip), %xmm2
	xorl	%edx, %edx
	testq	%rbx, %rbx
	jle	.L344
	.p2align 4,,10
	.p2align 3
.L345:
	movss	(%rax,%rdx,4), %xmm0
	movss	8(%rax,%rdx,4), %xmm1
	mulss	4(%rax,%rdx,4), %xmm0
	mulss	12(%rax,%rdx,4), %xmm1
	mulss	%xmm1, %xmm0
	mulss	16(%rax,%rdx,4), %xmm0
	addq	$5, %rdx
	mulss	%xmm0, %xmm2
	cmpq	%rdx, %rbx
	jg	.L345
.L344:
	cmpq	%rdx, %rbp
	jle	.L346
.L347:
	mulss	(%rax,%rdx,4), %xmm2
	addq	$1, %rdx
	cmpq	%rdx, %rbp
	jne	.L347
.L346:
	movss	%xmm2, 0(%r13)
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE42:
	.size	unroll5aa_combine, .-unroll5aa_combine
	.p2align 4
	.globl	unroll6aa_combine
	.type	unroll6aa_combine, @function
unroll6aa_combine:
.LFB43:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	vec_length@PLT
	movq	%r12, %rdi
	leaq	-5(%rax), %rbx
	movq	%rax, %rbp
	call	get_vec_start@PLT
	testq	%rbx, %rbx
	jle	.L357
	movss	.LC0(%rip), %xmm2
	movq	%rax, %rdx
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L354:
	movss	(%rdx), %xmm0
	movss	8(%rdx), %xmm1
	addq	$6, %rcx
	addq	$24, %rdx
	mulss	-12(%rdx), %xmm1
	mulss	-20(%rdx), %xmm0
	mulss	%xmm1, %xmm0
	movss	-8(%rdx), %xmm1
	mulss	-4(%rdx), %xmm1
	mulss	%xmm1, %xmm0
	mulss	%xmm0, %xmm2
	cmpq	%rcx, %rbx
	jg	.L354
.L353:
	cmpq	%rcx, %rbp
	jle	.L355
	leaq	(%rax,%rcx,4), %rdx
	leaq	(%rax,%rbp,4), %rax
	.p2align 4,,10
	.p2align 3
.L356:
	mulss	(%rdx), %xmm2
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L356
.L355:
	movss	%xmm2, 0(%r13)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L357:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm2
	xorl	%ecx, %ecx
	jmp	.L353
	.cfi_endproc
.LFE43:
	.size	unroll6aa_combine, .-unroll6aa_combine
	.p2align 4
	.globl	unroll8aa_combine
	.type	unroll8aa_combine, @function
unroll8aa_combine:
.LFB44:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	vec_length@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	get_vec_start@PLT
	cmpq	$7, %rbx
	jle	.L366
	leaq	-8(%rbx), %rsi
	movss	.LC0(%rip), %xmm3
	movq	%rax, %rdx
	shrq	$3, %rsi
	movq	%rsi, %rcx
	salq	$5, %rcx
	leaq	32(%rax,%rcx), %rcx
	.p2align 4,,10
	.p2align 3
.L363:
	movss	(%rdx), %xmm0
	movss	8(%rdx), %xmm1
	addq	$32, %rdx
	mulss	-20(%rdx), %xmm1
	movss	-8(%rdx), %xmm2
	mulss	-28(%rdx), %xmm0
	mulss	-4(%rdx), %xmm2
	mulss	%xmm1, %xmm0
	movss	-16(%rdx), %xmm1
	mulss	-12(%rdx), %xmm1
	mulss	%xmm2, %xmm1
	mulss	%xmm1, %xmm0
	mulss	%xmm0, %xmm3
	cmpq	%rdx, %rcx
	jne	.L363
	leaq	8(,%rsi,8), %rdx
.L362:
	cmpq	%rdx, %rbx
	jle	.L364
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rbx,4), %rax
	.p2align 4,,10
	.p2align 3
.L365:
	mulss	(%rdx), %xmm3
	addq	$4, %rdx
	cmpq	%rdx, %rax
	jne	.L365
.L364:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm3, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L366:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm3
	xorl	%edx, %edx
	jmp	.L362
	.cfi_endproc
.LFE44:
	.size	unroll8aa_combine, .-unroll8aa_combine
	.p2align 4
	.globl	simd_v1_combine
	.type	simd_v1_combine, @function
simd_v1_combine:
.LFB45:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movl	%eax, %edx
	testb	$15, %bl
	je	.L380
	testl	%eax, %eax
	je	.L381
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L376
	.p2align 4,,10
	.p2align 3
.L373:
	testl	%edx, %edx
	je	.L372
.L376:
	mulss	(%rbx), %xmm0
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L373
.L371:
	cmpl	$3, %edx
	jbe	.L387
	subl	$4, %edx
	movaps	.LC1(%rip), %xmm1
	movl	%edx, %ecx
	shrl	$2, %ecx
	leal	1(%rcx), %eax
	salq	$4, %rax
	addq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L377:
	mulps	(%rbx), %xmm1
	addq	$16, %rbx
	cmpq	%rbx, %rax
	jne	.L377
	movaps	%xmm1, %xmm3
	sall	$2, %ecx
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm4
	subl	%ecx, %edx
	unpckhps	%xmm1, %xmm2
	shufps	$85, %xmm1, %xmm3
	shufps	$255, %xmm1, %xmm1
.L375:
	testl	%edx, %edx
	je	.L386
	leaq	(%rax,%rdx,4), %rdx
.L379:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	.L379
.L386:
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
.L372:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L380:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L371
.L381:
	movss	.LC0(%rip), %xmm0
	jmp	.L372
.L387:
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movq	%rbx, %rax
	jmp	.L375
	.cfi_endproc
.LFE45:
	.size	simd_v1_combine, .-simd_v1_combine
	.p2align 4
	.globl	simd_v2_combine
	.type	simd_v2_combine, @function
simd_v2_combine:
.LFB46:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movl	%eax, %edx
	testb	$15, %bl
	je	.L398
	testl	%eax, %eax
	je	.L399
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L394
	.p2align 4,,10
	.p2align 3
.L391:
	testl	%edx, %edx
	je	.L390
.L394:
	mulss	(%rbx), %xmm0
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L391
.L389:
	cmpl	$7, %edx
	jbe	.L405
	subl	$8, %edx
	movaps	.LC1(%rip), %xmm2
	movl	%edx, %ecx
	shrl	$3, %ecx
	movaps	%xmm2, %xmm1
	leal	1(%rcx), %eax
	salq	$5, %rax
	addq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L395:
	mulps	(%rbx), %xmm1
	addq	$32, %rbx
	mulps	-16(%rbx), %xmm2
	cmpq	%rbx, %rax
	jne	.L395
	mulps	%xmm2, %xmm1
	sall	$3, %ecx
	subl	%ecx, %edx
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm4
	unpckhps	%xmm1, %xmm2
	shufps	$85, %xmm1, %xmm3
	shufps	$255, %xmm1, %xmm1
.L393:
	testl	%edx, %edx
	je	.L404
	leaq	(%rax,%rdx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L397:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rdx, %rax
	jne	.L397
.L404:
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
.L390:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L398:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L389
.L399:
	movss	.LC0(%rip), %xmm0
	jmp	.L390
.L405:
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movq	%rbx, %rax
	jmp	.L393
	.cfi_endproc
.LFE46:
	.size	simd_v2_combine, .-simd_v2_combine
	.p2align 4
	.globl	simd_v4_combine
	.type	simd_v4_combine, @function
simd_v4_combine:
.LFB47:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movl	%eax, %edx
	testb	$15, %bl
	je	.L416
	testl	%eax, %eax
	je	.L417
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L412
	.p2align 4,,10
	.p2align 3
.L409:
	testl	%edx, %edx
	je	.L408
.L412:
	mulss	(%rbx), %xmm0
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L409
.L407:
	cmpl	$15, %edx
	jbe	.L423
	subl	$16, %edx
	movaps	.LC1(%rip), %xmm2
	movl	%edx, %ecx
	movaps	%xmm2, %xmm3
	shrl	$4, %ecx
	movaps	%xmm2, %xmm4
	movaps	%xmm2, %xmm1
	leal	1(%rcx), %eax
	salq	$6, %rax
	addq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L413:
	mulps	(%rbx), %xmm1
	addq	$64, %rbx
	mulps	-48(%rbx), %xmm4
	mulps	-32(%rbx), %xmm3
	mulps	-16(%rbx), %xmm2
	cmpq	%rax, %rbx
	jne	.L413
	mulps	%xmm2, %xmm3
	sall	$4, %ecx
	mulps	%xmm4, %xmm1
	subl	%ecx, %edx
	mulps	%xmm3, %xmm1
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm4
	unpckhps	%xmm1, %xmm2
	shufps	$85, %xmm1, %xmm3
	shufps	$255, %xmm1, %xmm1
.L411:
	testl	%edx, %edx
	je	.L422
	leaq	(%rax,%rdx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L415:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rdx, %rax
	jne	.L415
.L422:
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm2, %xmm0
	mulss	%xmm1, %xmm0
.L408:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L416:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L407
.L417:
	movss	.LC0(%rip), %xmm0
	jmp	.L408
.L423:
	movaps	%xmm1, %xmm2
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movq	%rbx, %rax
	jmp	.L411
	.cfi_endproc
.LFE47:
	.size	simd_v4_combine, .-simd_v4_combine
	.p2align 4
	.globl	simd_v8_combine
	.type	simd_v8_combine, @function
simd_v8_combine:
.LFB48:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movl	%eax, %edx
	testb	$15, %bl
	je	.L435
	testl	%eax, %eax
	je	.L436
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L430
	.p2align 4,,10
	.p2align 3
.L427:
	testl	%edx, %edx
	je	.L434
.L430:
	mulss	(%rbx), %xmm0
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L427
.L425:
	cmpl	$31, %edx
	jbe	.L442
	subl	$32, %edx
	movaps	.LC1(%rip), %xmm2
	movl	%edx, %ecx
	movaps	%xmm2, %xmm3
	shrl	$5, %ecx
	movaps	%xmm2, %xmm6
	movaps	%xmm2, %xmm4
	leal	1(%rcx), %eax
	movaps	%xmm2, %xmm7
	movaps	%xmm2, %xmm5
	salq	$7, %rax
	movaps	%xmm2, %xmm8
	movaps	%xmm2, %xmm1
	addq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L431:
	mulps	(%rbx), %xmm1
	subq	$-128, %rbx
	mulps	-112(%rbx), %xmm8
	mulps	-96(%rbx), %xmm5
	mulps	-80(%rbx), %xmm7
	mulps	-64(%rbx), %xmm4
	mulps	-48(%rbx), %xmm6
	mulps	-32(%rbx), %xmm3
	mulps	-16(%rbx), %xmm2
	cmpq	%rax, %rbx
	jne	.L431
	mulps	%xmm8, %xmm1
	sall	$5, %ecx
	mulps	%xmm7, %xmm5
	subl	%ecx, %edx
	mulps	%xmm6, %xmm4
	mulps	%xmm2, %xmm3
	mulps	%xmm5, %xmm1
	mulps	%xmm4, %xmm1
	mulps	%xmm3, %xmm1
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm2
	unpckhps	%xmm1, %xmm3
	shufps	$85, %xmm1, %xmm4
	shufps	$255, %xmm1, %xmm1
.L429:
	testl	%edx, %edx
	je	.L432
	leaq	(%rax,%rdx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L433:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rdx, %rax
	jne	.L433
.L432:
	mulss	%xmm2, %xmm0
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm1, %xmm0
.L434:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L435:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm1
	movaps	%xmm1, %xmm0
	jmp	.L425
.L436:
	movss	.LC0(%rip), %xmm0
	jmp	.L434
.L442:
	movaps	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	movaps	%xmm1, %xmm2
	movq	%rbx, %rax
	jmp	.L429
	.cfi_endproc
.LFE48:
	.size	simd_v8_combine, .-simd_v8_combine
	.p2align 4
	.globl	simd_v12_combine
	.type	simd_v12_combine, @function
simd_v12_combine:
.LFB49:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movss	.LC0(%rip), %xmm0
	movl	%eax, %edx
	movaps	%xmm0, %xmm1
	testb	$15, %bl
	je	.L445
	testl	%eax, %eax
	jne	.L450
	jmp	.L452
	.p2align 4,,10
	.p2align 3
.L447:
	testl	%edx, %edx
	je	.L461
.L450:
	mulss	(%rbx), %xmm1
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L447
	movl	%edx, %eax
.L445:
	cmpl	$47, %eax
	jbe	.L462
	movaps	.LC1(%rip), %xmm2
	movaps	%xmm2, %xmm3
	movaps	%xmm2, %xmm8
	movaps	%xmm2, %xmm4
	movaps	%xmm2, %xmm9
	movaps	%xmm2, %xmm5
	movaps	%xmm2, %xmm10
	movaps	%xmm2, %xmm6
	movaps	%xmm2, %xmm11
	movaps	%xmm2, %xmm7
	movaps	%xmm2, %xmm12
	movaps	%xmm2, %xmm0
	.p2align 4,,10
	.p2align 3
.L448:
	mulps	(%rbx), %xmm0
	subl	$48, %eax
	addq	$192, %rbx
	mulps	-176(%rbx), %xmm12
	mulps	-160(%rbx), %xmm7
	mulps	-144(%rbx), %xmm11
	mulps	-128(%rbx), %xmm6
	mulps	-112(%rbx), %xmm10
	mulps	-96(%rbx), %xmm5
	mulps	-80(%rbx), %xmm9
	mulps	-64(%rbx), %xmm4
	mulps	-48(%rbx), %xmm8
	mulps	-32(%rbx), %xmm3
	mulps	-16(%rbx), %xmm2
	cmpl	$47, %eax
	ja	.L448
	mulps	%xmm12, %xmm0
	movl	%eax, %edx
	mulps	%xmm11, %xmm7
	mulps	%xmm10, %xmm6
	mulps	%xmm9, %xmm5
	mulps	%xmm8, %xmm4
	mulps	%xmm2, %xmm3
	mulps	%xmm7, %xmm0
	mulps	%xmm6, %xmm0
	mulps	%xmm5, %xmm0
	mulps	%xmm4, %xmm0
	mulps	%xmm3, %xmm0
	movaps	%xmm0, %xmm4
	movaps	%xmm0, %xmm3
	movaps	%xmm0, %xmm2
	unpckhps	%xmm0, %xmm3
	shufps	$85, %xmm0, %xmm4
	shufps	$255, %xmm0, %xmm0
.L449:
	testl	%edx, %edx
	je	.L446
	leaq	(%rbx,%rdx,4), %rax
	.p2align 4,,10
	.p2align 3
.L451:
	mulss	(%rbx), %xmm1
	addq	$4, %rbx
	cmpq	%rax, %rbx
	jne	.L451
.L446:
	mulss	%xmm1, %xmm2
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	mulss	%xmm4, %xmm2
	mulss	%xmm3, %xmm2
	mulss	%xmm0, %xmm2
	movss	%xmm2, (%r12)
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L461:
	.cfi_restore_state
	movaps	%xmm0, %xmm3
	movaps	%xmm0, %xmm4
	movaps	%xmm0, %xmm2
	jmp	.L446
.L452:
	movaps	%xmm0, %xmm3
	movaps	%xmm0, %xmm4
	movaps	%xmm0, %xmm2
	jmp	.L446
.L462:
	movaps	%xmm0, %xmm3
	movaps	%xmm0, %xmm4
	movaps	%xmm0, %xmm2
	jmp	.L449
	.cfi_endproc
.LFE49:
	.size	simd_v12_combine, .-simd_v12_combine
	.p2align 4
	.globl	simd_v2a_combine
	.type	simd_v2a_combine, @function
simd_v2a_combine:
.LFB50:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movl	%eax, %edx
	testb	$15, %bl
	je	.L473
	testl	%eax, %eax
	je	.L474
	movss	.LC0(%rip), %xmm2
	movaps	%xmm2, %xmm0
	jmp	.L469
	.p2align 4,,10
	.p2align 3
.L466:
	testl	%edx, %edx
	je	.L465
.L469:
	mulss	(%rbx), %xmm0
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L466
.L464:
	cmpl	$7, %edx
	jbe	.L480
	subl	$8, %edx
	movaps	.LC1(%rip), %xmm2
	movl	%edx, %ecx
	shrl	$3, %ecx
	leal	1(%rcx), %eax
	salq	$5, %rax
	addq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L470:
	movaps	(%rbx), %xmm1
	mulps	16(%rbx), %xmm1
	addq	$32, %rbx
	mulps	%xmm1, %xmm2
	cmpq	%rbx, %rax
	jne	.L470
	movaps	%xmm2, %xmm3
	sall	$3, %ecx
	movaps	%xmm2, %xmm1
	movaps	%xmm2, %xmm4
	subl	%ecx, %edx
	unpckhps	%xmm2, %xmm1
	shufps	$85, %xmm2, %xmm3
	shufps	$255, %xmm2, %xmm2
.L468:
	testl	%edx, %edx
	je	.L479
	leaq	(%rax,%rdx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L472:
	mulss	(%rax), %xmm0
	addq	$4, %rax
	cmpq	%rdx, %rax
	jne	.L472
.L479:
	mulss	%xmm4, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm1, %xmm0
	mulss	%xmm2, %xmm0
.L465:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm0, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L473:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm2
	movaps	%xmm2, %xmm0
	jmp	.L464
.L474:
	movss	.LC0(%rip), %xmm0
	jmp	.L465
.L480:
	movaps	%xmm2, %xmm1
	movaps	%xmm2, %xmm3
	movaps	%xmm2, %xmm4
	movq	%rbx, %rax
	jmp	.L468
	.cfi_endproc
.LFE50:
	.size	simd_v2a_combine, .-simd_v2a_combine
	.p2align 4
	.globl	simd_v4a_combine
	.type	simd_v4a_combine, @function
simd_v4a_combine:
.LFB51:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movl	%eax, %edx
	testb	$15, %bl
	je	.L491
	testl	%eax, %eax
	je	.L492
	movss	.LC0(%rip), %xmm3
	movaps	%xmm3, %xmm1
	jmp	.L487
	.p2align 4,,10
	.p2align 3
.L484:
	testl	%edx, %edx
	je	.L483
.L487:
	mulss	(%rbx), %xmm1
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L484
.L482:
	cmpl	$15, %edx
	jbe	.L498
	subl	$16, %edx
	movaps	.LC1(%rip), %xmm3
	movl	%edx, %ecx
	shrl	$4, %ecx
	leal	1(%rcx), %eax
	salq	$6, %rax
	addq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L488:
	movaps	(%rbx), %xmm0
	movaps	32(%rbx), %xmm2
	addq	$64, %rbx
	mulps	-48(%rbx), %xmm0
	mulps	-16(%rbx), %xmm2
	mulps	%xmm2, %xmm0
	mulps	%xmm0, %xmm3
	cmpq	%rax, %rbx
	jne	.L488
	movaps	%xmm3, %xmm2
	sall	$4, %ecx
	movaps	%xmm3, %xmm0
	movaps	%xmm3, %xmm4
	subl	%ecx, %edx
	unpckhps	%xmm3, %xmm0
	shufps	$85, %xmm3, %xmm2
	shufps	$255, %xmm3, %xmm3
.L486:
	testl	%edx, %edx
	je	.L497
	leaq	(%rax,%rdx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L490:
	mulss	(%rax), %xmm1
	addq	$4, %rax
	cmpq	%rdx, %rax
	jne	.L490
.L497:
	mulss	%xmm4, %xmm1
	mulss	%xmm2, %xmm1
	mulss	%xmm0, %xmm1
	mulss	%xmm3, %xmm1
.L483:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm1, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L491:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm3
	movaps	%xmm3, %xmm1
	jmp	.L482
.L492:
	movss	.LC0(%rip), %xmm1
	jmp	.L483
.L498:
	movaps	%xmm3, %xmm0
	movaps	%xmm3, %xmm2
	movaps	%xmm3, %xmm4
	movq	%rbx, %rax
	jmp	.L486
	.cfi_endproc
.LFE51:
	.size	simd_v4a_combine, .-simd_v4a_combine
	.p2align 4
	.globl	simd_v8a_combine
	.type	simd_v8a_combine, @function
simd_v8a_combine:
.LFB52:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	get_vec_start@PLT
	movq	%rbp, %rdi
	movq	%rax, %rbx
	call	vec_length@PLT
	movl	%eax, %edx
	testb	$15, %bl
	je	.L509
	testl	%eax, %eax
	je	.L510
	movss	.LC0(%rip), %xmm4
	movaps	%xmm4, %xmm2
	jmp	.L505
	.p2align 4,,10
	.p2align 3
.L502:
	testl	%edx, %edx
	je	.L501
.L505:
	mulss	(%rbx), %xmm2
	addq	$4, %rbx
	subl	$1, %edx
	testb	$15, %bl
	jne	.L502
.L500:
	cmpl	$31, %edx
	jbe	.L516
	subl	$32, %edx
	movaps	.LC1(%rip), %xmm4
	movl	%edx, %ecx
	shrl	$5, %ecx
	leal	1(%rcx), %eax
	salq	$7, %rax
	addq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L506:
	movaps	(%rbx), %xmm0
	movaps	32(%rbx), %xmm1
	subq	$-128, %rbx
	mulps	-80(%rbx), %xmm1
	movaps	-32(%rbx), %xmm3
	mulps	-112(%rbx), %xmm0
	mulps	-16(%rbx), %xmm3
	mulps	%xmm1, %xmm0
	movaps	-64(%rbx), %xmm1
	mulps	-48(%rbx), %xmm1
	mulps	%xmm3, %xmm1
	mulps	%xmm1, %xmm0
	mulps	%xmm0, %xmm4
	cmpq	%rax, %rbx
	jne	.L506
	movaps	%xmm4, %xmm3
	sall	$5, %ecx
	movaps	%xmm4, %xmm1
	movaps	%xmm4, %xmm0
	subl	%ecx, %edx
	unpckhps	%xmm4, %xmm1
	shufps	$85, %xmm4, %xmm3
	shufps	$255, %xmm4, %xmm4
.L504:
	testl	%edx, %edx
	je	.L515
	leaq	(%rax,%rdx,4), %rdx
	.p2align 4,,10
	.p2align 3
.L508:
	mulss	(%rax), %xmm2
	addq	$4, %rax
	cmpq	%rdx, %rax
	jne	.L508
.L515:
	mulss	%xmm2, %xmm0
	mulss	%xmm3, %xmm0
	mulss	%xmm1, %xmm0
	movaps	%xmm0, %xmm2
	mulss	%xmm4, %xmm2
.L501:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movss	%xmm2, (%r12)
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L509:
	.cfi_restore_state
	movss	.LC0(%rip), %xmm4
	movaps	%xmm4, %xmm2
	jmp	.L500
.L510:
	movss	.LC0(%rip), %xmm2
	jmp	.L501
.L516:
	movaps	%xmm4, %xmm1
	movaps	%xmm4, %xmm3
	movaps	%xmm4, %xmm0
	movq	%rbx, %rax
	jmp	.L504
	.cfi_endproc
.LFE52:
	.size	simd_v8a_combine, .-simd_v8a_combine
	.p2align 4
	.globl	unroll4x2as_combine
	.type	unroll4x2as_combine, @function
unroll4x2as_combine:
.LFB55:
	.cfi_startproc
	endbr64
	jmp	unrollx2as_combine
	.cfi_endproc
.LFE55:
	.size	unroll4x2as_combine, .-unroll4x2as_combine
	.p2align 4
	.globl	register_combiners
	.type	register_combiners, @function
register_combiners:
.LFB53:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	combine1(%rip), %rbp
	leaq	combine1_descr(%rip), %rdx
	movq	%rbp, %rsi
	movq	%rbp, %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine2_descr(%rip), %rdx
	leaq	combine2(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine3_descr(%rip), %rdx
	leaq	combine3(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine3w_descr(%rip), %rdx
	leaq	combine3w(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine4_descr(%rip), %rdx
	leaq	combine4(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine4b_descr(%rip), %rdx
	leaq	combine4b(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine4p_descr(%rip), %rdx
	leaq	combine4p(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine5_descr(%rip), %rdx
	leaq	combine5(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine5p_descr(%rip), %rdx
	leaq	combine5p(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll2aw_descr(%rip), %rdx
	leaq	unroll2aw_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll3a_descr(%rip), %rdx
	leaq	unroll3a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll4a_descr(%rip), %rdx
	leaq	unroll4a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll5a_descr(%rip), %rdx
	leaq	unroll5a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll6a_descr(%rip), %rdx
	leaq	unroll6a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8a_descr(%rip), %rdx
	leaq	unroll8a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll16a_descr(%rip), %rdx
	leaq	unroll16a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll2_descr(%rip), %rdx
	leaq	unroll2_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll3_descr(%rip), %rdx
	leaq	unroll3_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll4_descr(%rip), %rdx
	leaq	unroll4_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8_descr(%rip), %rdx
	leaq	unroll8_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll16_descr(%rip), %rdx
	leaq	unroll16_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine6_descr(%rip), %rdx
	leaq	combine6(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll4x2a_descr(%rip), %rdx
	leaq	unroll4x2a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8x2a_descr(%rip), %rdx
	leaq	unroll8x2a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll3x3a_descr(%rip), %rdx
	leaq	unroll3x3a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll4x4a_descr(%rip), %rdx
	leaq	unroll4x4a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll5x5a_descr(%rip), %rdx
	leaq	unroll5x5a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll6x6a_descr(%rip), %rdx
	leaq	unroll6x6a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8x4a_descr(%rip), %rdx
	leaq	unroll8x4a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8x8a_descr(%rip), %rdx
	leaq	unroll8x8a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll10x10a_descr(%rip), %rdx
	leaq	unroll10x10a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll12x6a_descr(%rip), %rdx
	leaq	unroll12x6a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll12x12a_descr(%rip), %rdx
	leaq	unroll12x12a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8x2_descr(%rip), %rdx
	leaq	unroll8x2_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8x4_descr(%rip), %rdx
	leaq	unroll8x4_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8x8_descr(%rip), %rdx
	leaq	unroll8x8_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll9x3_descr(%rip), %rdx
	leaq	unroll9x3_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unrollx2as_descr(%rip), %rdx
	leaq	unrollx2as_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	combine7_descr(%rip), %rdx
	leaq	combine7(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll3aa_descr(%rip), %rdx
	leaq	unroll3aa_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll4aa_descr(%rip), %rdx
	leaq	unroll4aa_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll5aa_descr(%rip), %rdx
	leaq	unroll5aa_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll6aa_descr(%rip), %rdx
	leaq	unroll6aa_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	unroll8aa_descr(%rip), %rdx
	leaq	unroll8aa_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v1_descr(%rip), %rdx
	leaq	simd_v1_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v2_descr(%rip), %rdx
	leaq	simd_v2_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v4_descr(%rip), %rdx
	leaq	simd_v4_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v8_descr(%rip), %rdx
	leaq	simd_v8_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v12_descr(%rip), %rdx
	leaq	simd_v12_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v2a_descr(%rip), %rdx
	leaq	simd_v2a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v4a_descr(%rip), %rdx
	leaq	simd_v4a_combine(%rip), %rdi
	call	add_combiner@PLT
	movq	%rbp, %rsi
	leaq	simd_v8a_combine(%rip), %rbp
	leaq	simd_v8a_descr(%rip), %rdx
	movq	%rbp, %rdi
	call	add_combiner@PLT
	movsd	.LC2(%rip), %xmm1
	movsd	.LC3(%rip), %xmm0
	movq	%rbp, %rdi
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	log_combiner@PLT
	.cfi_endproc
.LFE53:
	.size	register_combiners, .-register_combiners
	.globl	simd_v8a_descr
	.data
	.align 32
	.type	simd_v8a_descr, @object
	.size	simd_v8a_descr, 57
simd_v8a_descr:
	.string	"simd_v8a: SSE code, 8*VSIZE-way parallelism, reassociate"
	.globl	simd_v4a_descr
	.align 32
	.type	simd_v4a_descr, @object
	.size	simd_v4a_descr, 57
simd_v4a_descr:
	.string	"simd_v4a: SSE code, 4*VSIZE-way parallelism, reassociate"
	.globl	simd_v2a_descr
	.align 32
	.type	simd_v2a_descr, @object
	.size	simd_v2a_descr, 57
simd_v2a_descr:
	.string	"simd_v2a: SSE code, 2*VSIZE-way parallelism, reassociate"
	.globl	simd_v12_descr
	.align 32
	.type	simd_v12_descr, @object
	.size	simd_v12_descr, 45
simd_v12_descr:
	.string	"simd_v12: SSE code, 12*VSIZE-way parallelism"
	.globl	simd_v8_descr
	.align 32
	.type	simd_v8_descr, @object
	.size	simd_v8_descr, 43
simd_v8_descr:
	.string	"simd_v8: SSE code, 8*VSIZE-way parallelism"
	.globl	simd_v4_descr
	.align 32
	.type	simd_v4_descr, @object
	.size	simd_v4_descr, 43
simd_v4_descr:
	.string	"simd_v4: SSE code, 4*VSIZE-way parallelism"
	.globl	simd_v2_descr
	.align 32
	.type	simd_v2_descr, @object
	.size	simd_v2_descr, 43
simd_v2_descr:
	.string	"simd_v2: SSE code, 2*VSIZE-way parallelism"
	.globl	simd_v1_descr
	.align 32
	.type	simd_v1_descr, @object
	.size	simd_v1_descr, 43
simd_v1_descr:
	.string	"simd_v1: SSE code, 1*VSIZE-way parallelism"
	.globl	unroll8aa_descr
	.align 32
	.type	unroll8aa_descr, @object
	.size	unroll8aa_descr, 62
unroll8aa_descr:
	.string	"unroll8aa: Array code, unrolled by 8, Different Associativity"
	.globl	unroll6aa_descr
	.align 32
	.type	unroll6aa_descr, @object
	.size	unroll6aa_descr, 62
unroll6aa_descr:
	.string	"unroll6aa: Array code, unrolled by 6, Different Associativity"
	.globl	unroll5aa_descr
	.align 32
	.type	unroll5aa_descr, @object
	.size	unroll5aa_descr, 62
unroll5aa_descr:
	.string	"unroll5aa: Array code, unrolled by 5, Different Associativity"
	.globl	unroll4aa_descr
	.align 32
	.type	unroll4aa_descr, @object
	.size	unroll4aa_descr, 62
unroll4aa_descr:
	.string	"unroll4aa: Array code, unrolled by 4, Different Associativity"
	.globl	unroll3aa_descr
	.align 32
	.type	unroll3aa_descr, @object
	.size	unroll3aa_descr, 62
unroll3aa_descr:
	.string	"unroll3aa: Array code, unrolled by 3, Different Associativity"
	.globl	combine7_descr
	.align 32
	.type	combine7_descr, @object
	.size	combine7_descr, 61
combine7_descr:
	.string	"combine7: Array code, unrolled by 2, different associativity"
	.globl	unroll8x8_descr
	.align 32
	.type	unroll8x8_descr, @object
	.size	unroll8x8_descr, 55
unroll8x8_descr:
	.string	"unroll8x8: Pointer code, unrolled by 8, Superscalar x8"
	.globl	unroll8x4_descr
	.align 32
	.type	unroll8x4_descr, @object
	.size	unroll8x4_descr, 55
unroll8x4_descr:
	.string	"unroll8x4: Pointer code, unrolled by 8, Superscalar x4"
	.globl	unroll9x3_descr
	.align 32
	.type	unroll9x3_descr, @object
	.size	unroll9x3_descr, 55
unroll9x3_descr:
	.string	"unroll9x3: Pointer code, unrolled by 9, Superscalar x3"
	.globl	unroll8x2_descr
	.align 32
	.type	unroll8x2_descr, @object
	.size	unroll8x2_descr, 55
unroll8x2_descr:
	.string	"unroll8x2: Pointer code, unrolled by 8, Superscalar x2"
	.globl	unroll4x2as_descr
	.align 32
	.type	unroll4x2as_descr, @object
	.size	unroll4x2as_descr, 67
unroll4x2as_descr:
	.string	"unroll4x2as: Array code, Unroll x4, Superscalar x2, noninterleaved"
	.globl	unrollx2as_descr
	.align 32
	.type	unrollx2as_descr, @object
	.size	unrollx2as_descr, 66
unrollx2as_descr:
	.string	"unrollx2as: Array code, Unroll x2, Superscalar x2, noninterleaved"
	.globl	unroll10x10a_descr
	.align 32
	.type	unroll10x10a_descr, @object
	.size	unroll10x10a_descr, 58
unroll10x10a_descr:
	.string	"unroll10x10a: Array code, unrolled by 10, Superscalar x10"
	.globl	unroll8x8a_descr
	.align 32
	.type	unroll8x8a_descr, @object
	.size	unroll8x8a_descr, 54
unroll8x8a_descr:
	.string	"unroll8x8a: Array code, unrolled by 8, Superscalar x8"
	.globl	unroll6x6a_descr
	.align 32
	.type	unroll6x6a_descr, @object
	.size	unroll6x6a_descr, 54
unroll6x6a_descr:
	.string	"unroll6x6a: Array code, unrolled by 6, Superscalar x6"
	.globl	unroll5x5a_descr
	.align 32
	.type	unroll5x5a_descr, @object
	.size	unroll5x5a_descr, 54
unroll5x5a_descr:
	.string	"unroll5x5a: Array code, unrolled by 5, Superscalar x5"
	.globl	unroll12x12a_descr
	.align 32
	.type	unroll12x12a_descr, @object
	.size	unroll12x12a_descr, 58
unroll12x12a_descr:
	.string	"unroll12x12a: Array code, unrolled by 12, Superscalar x12"
	.globl	unroll12x6a_descr
	.align 32
	.type	unroll12x6a_descr, @object
	.size	unroll12x6a_descr, 55
unroll12x6a_descr:
	.string	"unroll2x6a: Array code, unrolled by 12, Superscalar x6"
	.globl	unroll8x4a_descr
	.align 32
	.type	unroll8x4a_descr, @object
	.size	unroll8x4a_descr, 54
unroll8x4a_descr:
	.string	"unroll8x4a: Array code, unrolled by 8, Superscalar x4"
	.globl	unroll4x4a_descr
	.align 32
	.type	unroll4x4a_descr, @object
	.size	unroll4x4a_descr, 54
unroll4x4a_descr:
	.string	"unroll4x4a: Array code, unrolled by 4, Superscalar x4"
	.globl	unroll3x3a_descr
	.align 32
	.type	unroll3x3a_descr, @object
	.size	unroll3x3a_descr, 54
unroll3x3a_descr:
	.string	"unroll3x3a: Array code, unrolled by 3, Superscalar x3"
	.globl	unroll8x2a_descr
	.align 32
	.type	unroll8x2a_descr, @object
	.size	unroll8x2a_descr, 54
unroll8x2a_descr:
	.string	"unroll8x2a: Array code, unrolled by 8, Superscalar x2"
	.globl	unroll4x2a_descr
	.align 32
	.type	unroll4x2a_descr, @object
	.size	unroll4x2a_descr, 54
unroll4x2a_descr:
	.string	"unroll4x2a: Array code, unrolled by 4, Superscalar x2"
	.globl	combine6_descr
	.align 32
	.type	combine6_descr, @object
	.size	combine6_descr, 52
combine6_descr:
	.string	"combine6: Array code, unrolled by 2, Superscalar x2"
	.globl	unroll16_descr
	.align 32
	.type	unroll16_descr, @object
	.size	unroll16_descr, 39
unroll16_descr:
	.string	"unroll16: Pointer code, unrolled by 16"
	.globl	unroll8_descr
	.align 32
	.type	unroll8_descr, @object
	.size	unroll8_descr, 37
unroll8_descr:
	.string	"unroll8: Pointer code, unrolled by 8"
	.globl	unroll4_descr
	.align 32
	.type	unroll4_descr, @object
	.size	unroll4_descr, 37
unroll4_descr:
	.string	"unroll4: Pointer code, unrolled by 4"
	.globl	unroll3_descr
	.align 32
	.type	unroll3_descr, @object
	.size	unroll3_descr, 37
unroll3_descr:
	.string	"unroll3: Pointer code, unrolled by 3"
	.globl	unroll2_descr
	.align 32
	.type	unroll2_descr, @object
	.size	unroll2_descr, 37
unroll2_descr:
	.string	"unroll2: Pointer code, unrolled by 2"
	.globl	unroll16a_descr
	.align 32
	.type	unroll16a_descr, @object
	.size	unroll16a_descr, 38
unroll16a_descr:
	.string	"unroll16a: Array code, unrolled by 16"
	.globl	unroll8a_descr
	.align 32
	.type	unroll8a_descr, @object
	.size	unroll8a_descr, 36
unroll8a_descr:
	.string	"unroll8a: Array code, unrolled by 8"
	.globl	unroll6a_descr
	.align 32
	.type	unroll6a_descr, @object
	.size	unroll6a_descr, 36
unroll6a_descr:
	.string	"unroll6a: Array code, unrolled by 6"
	.globl	unroll5a_descr
	.align 32
	.type	unroll5a_descr, @object
	.size	unroll5a_descr, 36
unroll5a_descr:
	.string	"unroll5a: Array code, unrolled by 5"
	.globl	unroll4a_descr
	.align 32
	.type	unroll4a_descr, @object
	.size	unroll4a_descr, 36
unroll4a_descr:
	.string	"unroll4a: Array code, unrolled by 4"
	.globl	unroll2aw_descr
	.align 32
	.type	unroll2aw_descr, @object
	.size	unroll2aw_descr, 49
unroll2aw_descr:
	.string	"unroll2aw: Array code, unrolled by 2, while loop"
	.globl	combine5p_descr
	.align 32
	.type	combine5p_descr, @object
	.size	combine5p_descr, 49
combine5p_descr:
	.string	"combine5p: Pointer code, unrolled by 2, for loop"
	.globl	unroll3a_descr
	.align 32
	.type	unroll3a_descr, @object
	.size	unroll3a_descr, 36
unroll3a_descr:
	.string	"unroll3a: Array code, unrolled by 3"
	.globl	combine5_descr
	.align 32
	.type	combine5_descr, @object
	.size	combine5_descr, 36
combine5_descr:
	.string	"combine5: Array code, unrolled by 2"
	.globl	combine4p_descr
	.align 32
	.type	combine4p_descr, @object
	.size	combine4p_descr, 54
combine4p_descr:
	.string	"combine4p: Pointer reference, accumulate in temporary"
	.globl	combine4b_descr
	.align 32
	.type	combine4b_descr, @object
	.size	combine4b_descr, 39
combine4b_descr:
	.string	"combine4b: Include bonds check in loop"
	.globl	combine4_descr
	.align 32
	.type	combine4_descr, @object
	.size	combine4_descr, 51
combine4_descr:
	.string	"combine4: Array reference, accumulate in temporary"
	.globl	combine3w_descr
	.align 32
	.type	combine3w_descr, @object
	.size	combine3w_descr, 52
combine3w_descr:
	.string	"combine3w: Update *dest within loop only with write"
	.globl	combine3_descr
	.align 32
	.type	combine3_descr, @object
	.size	combine3_descr, 41
combine3_descr:
	.string	"combine3: Array reference to vector data"
	.globl	combine2_descr
	.align 32
	.type	combine2_descr, @object
	.size	combine2_descr, 40
combine2_descr:
	.string	"combine2: Take vec_length() out of loop"
	.globl	combine1_descr
	.align 32
	.type	combine1_descr, @object
	.size	combine1_descr, 42
combine1_descr:
	.string	"combine1: Maximum use of data abstraction"
	.set	.LC0,.LC1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC1:
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	-343597384
	.long	1070512209
	.align 8
.LC3:
	.long	1202590843
	.long	1069841121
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
