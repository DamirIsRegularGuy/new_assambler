section .data
    msg db 'Hello, afkalaa skjdf ', 0Ah, 0

section .text
    global _start


_start:
    mov eax, msg
    mov ebx, eax
    call countmsg

    mov eax, ebx
    mov ecx, 10
    call printnumber        ; вывод числа

    mov eax, 1              ; sys_exit
    mov ebx, 0
    int 80h


countmsg:
    cmp byte [ebx], 0
    jz finished
    inc ebx
    jmp countmsg


finished:
    sub ebx, eax
    ret


finished1:
    ret


printnumber:
    xor ecx, ecx           ; счетчик цифр

convert_loop:
    xor edx, edx
    mov ebx, 10
    div ebx                 ; EAX / 10, остаток в EDX
    push edx
    inc ecx
    cmp eax, 0
    jne convert_loop

print_loop:
    cmp ecx, 0
    je done_print
    pop edx
    add dl, '0'
    mov [char], dl
    mov eax, 4
    mov ebx, 1
    mov ecx, char
    mov edx, 1
    int 80h
    dec ecx
    jmp print_loop

done_print:
    ret
section .bss
    char resb 1