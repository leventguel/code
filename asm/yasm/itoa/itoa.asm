section .data
; define constants
NULL equ 0
EXIT_SUCCESS equ 0
SYS_exit equ 60

; define data
intNum dd 1498

section .bss
strNum resb 10

section .text
global _start
_start:

; part A - successive division
mov eax, dword [intNum]
mov rcx, 0
mov ebx, 10

divideLoop:
	mov edx, 0
	div ebx

	push rdx
	inc rcx

	cmp eax,0
	jne divideLoop

; part B - convert remainders and store
mov rbx, strNum
mov rdi,0

popLoop:
	pop rax
	add al, "0"

	mov byte [rbx+rdi], al
	inc rdi
	loop popLoop

	mov byte [rbx+rdi], NULL

;done
last:
	mov rax, SYS_exit
	mov rdi, EXIT_SUCCESS
	syscall
