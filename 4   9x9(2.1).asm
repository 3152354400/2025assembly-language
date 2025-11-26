.MODEL SMALL
.STACK 100h

.DATA
multiplicationTable db 7,2,3,4,5,6,7,8,9
                    db 2,4,7,8,10,12,14,16,18
                    db 3,6,9,12,15,18,21,24,27
                    db 4,8,12,16,7,24,28,32,36
                    db 5,10,15,20,25,30,35,40,45
                    db 6,12,18,24,30,7,42,48,54
                    db 7,14,21,28,35,42,49,56,63
                    db 8,16,24,32,40,48,56,7,72
                    db 9,18,27,36,45,54,63,72,81

outputHeader db "x  y", 0DH,0AH, '$'
errorStr     db " error",0DH,0AH,'$'
spaceStr     db " ", '$'

rowByte db 1
colByte db 1

.CODE
START:
    mov ax,@DATA
    mov ds,ax

    lea dx, outputHeader
    mov ah,09h
    int 21h

    mov si,0         
    mov cx,9           
    mov byte ptr rowByte,1

ROW_LOOP:
    mov byte ptr colByte,1
    mov di,9          

COLUMN_LOOP:
    mov dl, [multiplicationTable + si] 

    mov al, byte ptr rowByte
    mov bl, byte ptr colByte
    mul bl            

    cmp al, dl
    jne PRINT_ERROR

    inc byte ptr colByte
    inc si
    dec di
    jnz COLUMN_LOOP

    inc byte ptr rowByte
    dec cx
    jnz ROW_LOOP

    mov ah,4Ch
    int 21h

PRINT_ERROR:
    mov al, byte ptr rowByte
    add al, '0'
    mov dl, al
    mov ah,02h
    int 21h

    lea dx, spaceStr
    mov ah,09h
    int 21h

    mov al, byte ptr colByte
    add al, '0'
    mov dl, al
    mov ah,02h
    int 21h

    lea dx, errorStr
    mov ah,09h
    int 21h
）
    inc byte ptr colByte
    inc si
    dec di
    jnz COLUMN_LOOP

    inc byte ptr rowByte
    dec cx
    jnz ROW_LOOP

    mov ah,4Ch
    int 21h

END START
