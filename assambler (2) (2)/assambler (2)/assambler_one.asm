section .data
    msg db 'Hello, MSU-Dushanbe!', 0Ah, 0

section .text
    global _start

_start:
    mov eax, msg         ; загружаем адрес строки в eax
    call strlen          ; вызываем функцию strlen
    
    mov edx, eax         ; длина строки в eax после вызова strlen
    mov ecx, msg         ; адрес строки в ecx
    mov ebx, 1           ; дескриптор файла (stdout)
    mov eax, 4           ; системный вызов sys_write
    int 80h              ; вызов прерывания для вывода

    ; Завершение программы
    mov ebx, 0           ; код возврата 0
    mov eax, 1           ; системный вызов sys_exit
    int 80h              ; вызов прерывания для завершения программы

strlen:
    push ebx             ; сохраняем регистр ebx
    mov ebx, eax         ; сохраняем начальный адрес строки в ebx

nextchar:
    cmp byte [eax], 0    ; проверяем, достигли ли нулевого байта
    jz finished          ; если да, переходим к завершению
    inc eax              ; иначе переходим к следующему символу
    jmp nextchar         ; продолжаем цикл

finished:
    sub eax, ebx         ; разница между начальным и текущим адресом - длина строки
    pop ebx              ; восстанавливаем регистр ebx
    ret                  ; возвращаемся из функции

