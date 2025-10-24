.MODEL small
.STACK 100h
.DATA
msg db 0Ah,0Dh,'$'     
.CODE
main PROC
    mov ax, @data
    mov ds, ax

    mov cx, 26          
    mov al, 'a'        
    mov bl, 0           
print_loop:
    mov dl, al
    mov ah, 02h
    int 21h

    inc al
    inc bl

    cmp bl, 13        
    jne skip_newline
    mov dx, OFFSET msg
    mov ah, 09h
    int 21h
    mov bl, 0
skip_newline:

    loop print_loop     
    mov ah, 4Ch
    int 21h
main ENDP
END main
