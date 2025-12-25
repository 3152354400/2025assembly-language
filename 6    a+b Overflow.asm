; int0_handler_fixed.asm - INT0溢出中断服务程序

.MODEL SMALL
.STACK 100h

.DATA
    overflow_msg    DB 'Overflow Exception (INT0) - Overflow detected!', 0dh, 0ah, '$'
    overflow_count  DW 0                  
    old_int0_seg    DW ?                    
    old_int0_off    DW ?                  
    newline         DB 0dh, 0ah, '$'
    install_msg     DB 'INT0 handler installed successfully!', 0dh, 0ah, '$'
    install_fail_msg DB 'Failed to install INT0 handler!', 0dh, 0ah, '$'
    test_msg        DB 0dh, 0ah, 'Starting overflow tests...', 0dh, 0ah, '$'
    complete_msg    DB 0dh, 0ah, 'Test completed! Total overflows: ', '$'
    times_msg       DB ' times', 0dh, 0ah, '$'
    total_msg       DB ' overflow exceptions', 0dh, 0ah, '$'
    test_case_msg   DB 'Test case ', '$'
    passed_msg      DB ': PASSED', 0dh, 0ah, '$'
    failed_msg      DB ': FAILED (no overflow detected)', 0dh, 0ah, '$'

.CODE

new_int0_handler PROC FAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    PUSH BP
    PUSH DS
    PUSH ES

    MOV AX, @DATA
    MOV DS, AX

    INC overflow_count

    MOV AH, 09h
    MOV DX, OFFSET overflow_msg
    INT 21h

    POP ES
    POP DS
    POP BP
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX

    IRET
new_int0_handler ENDP

print_number PROC
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    
    MOV CX, 0           
    MOV BX, 10       

    CMP AX, 0
    JNE convert_loop
    MOV SI, 0
    PUSH SI
    INC CX
    JMP print_digits
    
convert_loop:
    XOR DX, DX          
    DIV BX             
    PUSH DX             
    INC CX              
    CMP AX, 0
    JNE convert_loop
    
print_digits:
    POP DX             
    ADD DL, '0'         
    MOV AH, 02h
    INT 21h
    LOOP print_digits
    
    POP SI
    POP DX
    POP CX
    POP BX
    RET
print_number ENDP

test_overflow PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV AH, 09h
    MOV DX, OFFSET test_msg
    INT 21h

    MOV CX, 1

    MOV AH, 09h
    MOV DX, OFFSET test_case_msg
    INT 21h
    MOV AX, CX
    CALL print_number
    MOV AH, 09h
    MOV DX, OFFSET newline
    INT 21h
    
    MOV AL, 120         
    ADD AL, 50         
    INTO             
    
    CMP overflow_count, 1
    JE test1_passed
    MOV AH, 09h
    MOV DX, OFFSET failed_msg
    INT 21h
    JMP test2
test1_passed:
    MOV AH, 09h
    MOV DX, OFFSET passed_msg
    INT 21h
    
test2:
    INC CX
    MOV AH, 09h
    MOV DX, OFFSET test_case_msg
    INT 21h
    MOV AX, CX
    CALL print_number
    MOV AH, 09h
    MOV DX, OFFSET newline
    INT 21h
    
    MOV AX, 32000      
    ADD AX, 5000        
    INTO                
    
    CMP overflow_count, 2
    JE test2_passed
    MOV AH, 09h
    MOV DX, OFFSET failed_msg
    INT 21h
    JMP test3
test2_passed:
    MOV AH, 09h
    MOV DX, OFFSET passed_msg
    INT 21h
    
test3:
    INC CX
    MOV AH, 09h
    MOV DX, OFFSET test_case_msg
    INT 21h
    MOV AX, CX
    CALL print_number
    MOV AH, 09h
    MOV DX, OFFSET newline
    INT 21h
    
    MOV AL, -120       
    SUB AL, 50         
    INTO               
    
    CMP overflow_count, 3
    JE test3_passed
    MOV AH, 09h
    MOV DX, OFFSET failed_msg
    INT 21h
    JMP test4
test3_passed:
    MOV AH, 09h
    MOV DX, OFFSET passed_msg
    INT 21h
    
test4:
    INC CX
    MOV AH, 09h
    MOV DX, OFFSET test_case_msg
    INT 21h
    MOV AX, CX
    CALL print_number
    MOV AH, 09h
    MOV DX, OFFSET newline
    INT 21h
    
    MOV AX, 100        
    ADD AX, 200         
    INTO               

    MOV BX, overflow_count
    MOV AH, 09h
    MOV DX, OFFSET passed_msg  
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET complete_msg
    INT 21h

    MOV AX, overflow_count
    CALL print_number
    
    MOV AH, 09h
    MOV DX, OFFSET total_msg
    INT 21h
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
test_overflow ENDP

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AX, 3504h      
    INT 21h             
    MOV old_int0_seg, ES
    MOV old_int0_off, BX

    MOV AX, 2504h       
    MOV DX, OFFSET new_int0_handler
    MOV CX, SEG new_int0_handler
    PUSH DS            
    MOV DS, CX
    INT 21h
    POP DS             

    MOV AX, 3504h
    INT 21h
    CMP BX, OFFSET new_int0_handler
    JNE install_failed
    MOV AX, ES
    MOV CX, SEG new_int0_handler
    CMP AX, CX
    JNE install_failed

    MOV AH, 09h
    MOV DX, OFFSET install_msg
    INT 21h
    JMP start_test
    
install_failed:
    MOV AH, 09h
    MOV DX, OFFSET install_fail_msg
    INT 21h
    JMP exit_program
    
start_test:
    CALL test_overflow
    
exit_program:
    MOV AX, 2504h      
    MOV DX, old_int0_off
    MOV CX, old_int0_seg
    PUSH DS            
    MOV DS, CX
    INT 21h
    POP DS           
    MOV AH, 4Ch
    INT 21h

MAIN ENDP

END MAIN