%include 'functions.asm'

SECTION .data
msg1 db 'Hello, MSU-dushanbe', 0Ah, 0h
msg2 db 'Hello, Lomonosov University', 0Ah, 0h

SECTION	.text
global _start

_start:
	mov eax, msg1
	call sprintLF
	
	mov eax, msg2
	call sprintLF
	
	call quit
