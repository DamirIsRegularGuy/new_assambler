%include 'functions.asm'

section .data
response1 db 'HTTP/1.1 200 OK', 0Dh, 0Ah, 'Content-Type: text/html', 0Dh, 0Ah, 'Content-Length: 20', 0Dh, 0Ah, 0Dh, 0Ah, 'Hello, MSU-Dushanbe!', 0Dh, 0Ah, 0h
response db 'GET / HTTP/1.1', 0Dh, 0Ah, 'Host:139.162.39.66:80', 0Dh, 0Ah, 0Dh, 0Ah,

section .bss
buffer resb 1, 

section .text
global _start

_start:
    xor eax, eax
    xor ebx, ebx
    xor edi, edi

_socket:
    push byte 6
    push byte 1
    push byte 2
    mov ecx, esp
    mov ebx, 1
    mov eax, 102
    int 80h

_connect:
    mov edi, eax
    push dword 0x4227a28b
    push word 0x5000
    push word 2
    mov ecx, esp
    push byte 16
    push ecx
    push edi
    mov ecx, esp
    mov ebx, 3
    mov eax, 102
    int 80h 
_listen:
    push byte 1
    push edi
    mov ecx, esp
    mov ebx, 4
    mov eax, 102
    int 80h

_accept:
    push byte 0
    push byte 0
    push edi
    mov ecx, esp
    mov ebx, 5
    mov eax, 102
    int 80h

_fork:
    mov esi, eax
    mov eax, 2
    int 80h

    cmp eax, 0
    jz _read

    jmp _accept

_write:
    mov edx, 43
    mov ecx, response
    mov ebx, edi
    mov eax, 4
    int 80h

_read:
    mov edx, 255
    mov ecx, buffer
    mov ebx, edi
    mov eax, 3
    int 80h

    cmp eax, 0
    jz _close

    mov eax, buffer
    call sprint
    jmp _read




_close:
    mov ebx, edi
    mov eax, 6
    int 80h

_exit:
    call quit