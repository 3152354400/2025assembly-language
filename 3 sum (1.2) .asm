.MODEL small
.STACK 100h
.DATA
    sum dw 0                   
    buf db 6 dup('$')          

.CODE
main PROC
    mov ax, @data
    mov ds, ax                 

    xor ax, ax               
    mov cx, 100                
    mov bx, 1                 

sum_mem_loop:
    add ax, bx               
    inc bx                    
    loop sum_mem_loop          

    mov sum, ax                

    mov ax, sum              

    lea di, buf+5             
    mov byte ptr [di], '$'    
    dec di                      

    mov bx, 10                

convert_mem:
    xor dx, dx                 
    div bx                  
    add dl, '0'               
    mov [di], dl
    dec di                    
    test ax, ax                
    jnz convert_mem             

    lea dx, [di+1]             
    mov ah, 09h                
    int 21h

    mov ax, 4C00h
    int 21h
main ENDP
END main