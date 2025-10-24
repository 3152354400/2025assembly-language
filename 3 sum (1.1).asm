.MODEL small
.STACK 100h
.DATA
msg db '$'
result db 6 dup(0)      

.CODE
main PROC
    mov ax, @data
    mov ds, ax

    mov cx, 100        
    mov ax, 0            
    mov bx, 1            

sum_loop:
    add ax, bx           
    inc bx
    loop sum_loop         

    mov bx, 10           
    lea di, result + 5   
    mov byte ptr [di], '$' 
    dec di

convert_loop:
    xor dx, dx         
    div bx               
    add dl, '0'         
    mov [di], dl
    dec di
    cmp ax, 0
    jne convert_loop
    inc di              
    mov dx, OFFSET msg
    mov ah, 09h
    int 21h

    mov dx, di
    mov ah, 09h
    int 21h

    mov ah, 4Ch
    int 21h
main ENDP
END main
