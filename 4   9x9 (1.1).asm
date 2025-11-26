.MODEL small
.STACK 100h

.DATA
msgTitle db 'The 9*9 table:',0Dh,0Ah,'$'
msgNL    db 0Dh,0Ah,'$'

.CODE
main PROC
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, msgTitle
    int 21h

    mov bl, 9         
outerLoop:
    mov bh, 1         
innerLoop:
    mov al, bl
    mov ah, bh
    call printItem     
    inc bh
    cmp bh, bl        
    jbe innerLoop      
    
    ; 换行
    mov ah, 09h
    lea dx, msgNL
    int 21h
    
    dec bl
    jnz outerLoop     

    mov ax, 4C00h
    int 21h
main ENDP

printItem PROC
    push ax
    push bx
    push cx
    push dx

    mov dl, bl
    add dl, '0'
    mov ah, 02h
    int 21h

    mov dl, '*'
    int 21h

    mov dl, bh
    add dl, '0'
    int 21h

    mov dl, '='
    int 21h

    mov al, bl
    mov ah, 0
    mov cl, bh
    mul cl       
    call printNum 

    mov dl, ' '
    mov ah, 02h
    int 21h

    pop dx
    pop cx
    pop bx
    pop ax
    ret
printItem ENDP

printNum PROC
    push ax
    push bx
    push cx
    push dx
    mov bx, 10
    xor cx, cx
convLoop:
    xor dx, dx
    div bx
    push dx
    inc cx
    test ax, ax
    jnz convLoop
printLoop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop printLoop
    pop dx
    pop cx
    pop bx
    pop ax
    ret
printNum ENDP

END main