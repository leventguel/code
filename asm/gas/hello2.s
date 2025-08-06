	.section .data
message: .ascii "hello, world!\n"
	.section .text
	.globl _start
_start:
	mov $1, %rax #system call number should be stored in rax
	mov $1, %rdi # argument #1 in rdi: where to write (descriptor)?	
	mov $message, %rsi # argument #2 in rsi: where does the string start?	
	mov $14, %rdx # argument #3 in rdx: how many bytes to write?
	syscall # this instruction invokes a system call

	mov $60, %rax # 'exit' syscall number
	xor %rdi,%rdi #
	syscall
