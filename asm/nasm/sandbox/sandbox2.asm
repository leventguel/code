section .data
section .text

global _start

_start:
	nop
; put your experiments between the two nops

	mov ax,067FEh
	mov bx,ax
	mov cl,bh
	mov ch,bl
	mov eax,1
	mov ebx,0
	int 80H
; put your your experiments between the two nops
	nop

section .bss
