.MODEL small
.STACK 100h

.DATA
    inbuf  db 6, 0, 7 dup(0)  
    outbuf db 7 dup('$')      
    
.CODE
main PROC
    mov ax, @data
    mov ds, ax

    mov ah, 0Ah      
    lea dx, inbuf
    int 21h

    mov ah, 02h
    mov dl, 0Dh
    int 21h
    mov dl, 0Ah
    int 21h

    mov si, offset inbuf + 2 
    mov cl, [inbuf + 1]    
    xor bx, bx              
    xor ax, ax
    
parse_loop:
    mov al, [si]             
    cmp al, 0Dh             
    je parse_done

    sub al, '0'
    mov dx, 10
    xchg ax, bx            
    mul dx                
    xchg ax, bx             
    add bx, ax             
    
    inc si
    loop parse_loop

parse_done:
    mov ax, bx              
    mov cx, bx               
    inc cx                 
    mul cx                 
    
    mov cx, 2
    div cx                 

    mov bx, ax               
    lea di, outbuf + 6     
    mov byte ptr [di], '$'  
    
    mov ax, bx
    mov cx, 10

convert_loop:
    dec di                   
    xor dx, dx              
    div cx                 
    add dl, '0'              
    mov [di], dl           
    test ax, ax             
    jnz convert_loop

    mov ah, 09h
    mov dx, di            
    int 21h

    mov ax, 4C00h
    int 21h

main ENDP
END main