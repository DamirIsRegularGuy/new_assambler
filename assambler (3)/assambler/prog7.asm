%include 'functions.asm'

SECTION .text
msg1 db ' remainder'

SECTION .text
global _start

_start:
	mov eax, 90
	mov ebx, 8
	div ebx
	call iprint
	mov eax, msg1
	call sprint
	mov eax, edx
	call iprintLF
	call quit
