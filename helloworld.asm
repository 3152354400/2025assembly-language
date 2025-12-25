.model small
.stack 100h

.data
hello db 'hello,world$'

.code
main proc
    mov ax, @data      
    mov ds, ax
    
    mov ah, 09h        
    mov dx, offset hello
    int 21h            
    
    mov ah, 4ch         
    mov al, 0          
    int 21h

main endp
end main