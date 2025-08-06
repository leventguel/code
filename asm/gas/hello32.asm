	section .data
msg:    db "Hello, World!", 10

	section .text
	global _start

_start:
	; Write the message to stdout
	mov eax, 4
	mov ebx, 1
	lea ecx, msg
	mov edx, 14
	int 80h

	; Terminate the program
	mov eax, 1
	xor ebx, ebx
	int 80h
