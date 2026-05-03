; Fullname: Sunusi Bashir 
; Registration Number: U21DLCS10083
; Course: COSC204 - Organization and Assembly Languages
; Date: 2026-05-01
; A program to extract digits from my regNo, sum the digits and print the result as a message

section .data
    regNo db "U21DLCS10083", 0       ; Here is a variable to hold my registration number as a string
    msg db "The sum of the digits in U21DLCS10083 is: "
    msg_len equ $ - msg
    newline db 10

section .bss
    digitSum resq 1                   ; Here is a variable to hold the sum of digits
    buffer resb 20                    ; Buffer for the output number

section .text
    global _start

_start:
    mov rsi, regNo                    ; RSI points to my registration number
    mov qword [digitSum], 0           ; Initialize digitSum to 0

scan_loop:
    mov al, [rsi]                     ; Load current character
    cmp al, 0                         ; Check for null terminator
    je display_result

    cmp al, '0'                       ; If less than '0', then it means it is not a digit
    jl next_char

    cmp al, '9'                       ; If greater than '9', it is also not a digit
    jg next_char

    sub al, '0'                       ; Convert from ASCII digit to number
    movzx rax, al
    add [digitSum], rax               ; Add digit to the variable, digitSum

next_char:
    inc rsi
    jmp scan_loop

display_result:
    ; Print "The sum of the digits in U21DLCS10083 is: "
    mov rax, 1                        ; sys_write
    mov rdi, 1                        ; stdout
    mov rsi, msg
    mov rdx, msg_len
    syscall

    ; Convert digitSum to ASCII
    mov rax, [digitSum]
    mov rdi, buffer + 19
    mov byte [rdi], 0
    dec rdi

    cmp rax, 0
    jne convert_loop

    mov byte [rdi], '0'
    jmp print_number

convert_loop:
    mov rbx, 10

convert_digit:
    xor rdx, rdx
    div rbx                           ; RAX / 10, remainder in RDX
    add dl, '0'
    mov [rdi], dl
    dec rdi
    cmp rax, 0
    jne convert_digit

    inc rdi

print_number:
    ; Now this section will Calculate length of the converted number
    mov rsi, rdi
    mov rdx, buffer + 19
    sub rdx, rsi

    ; Print digitSum
    mov rax, 1                        ; sys_write
    mov rdi, 1                        ; stdout
    syscall

    ; Print newline
    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; Exit
    mov rax, 60                       ; sys_exit
    xor rdi, rdi
    syscall