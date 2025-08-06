	.section .data
msg:    .asciz "Hello, World!\n"

	.section .text
	.globl _start

_start:
	# Write the message to stdout
	movl $4, %eax
	movl $1, %ebx
	leal msg, %ecx
	movl $14, %edx
	int $0x80

	# Terminate the program
	movl $1, %eax
	xorl %ebx, %ebx
	int $0x80
