main:
        push    rbp                ; 保存上一个函数栈基址
        mov     rbp, rsp           ; 设置当前函数栈基址
        sub     rsp, 16            ; 为局部变量分配栈空间

        mov     DWORD PTR [rbp-8], 0  ; 局部变量 count = 0，
        mov     BYTE PTR [rbp-1], 97 ; 局部变量 ch = 97 ('a')，

        jmp     .L2                ; 跳到循环条件判断部分

.L4:                               ; 循环体开始
        movsx   eax, BYTE PTR [rbp-1]  ; 将 ch（BYTE）符号扩展到 EAX 寄存器
        mov     edi, eax               ; 准备调用 putchar，参数放到 edi
        call    putchar                ; 输出当前字符 ch

        add     DWORD PTR [rbp-8], 1   ; count++
        cmp     DWORD PTR [rbp-8], 13  ; 判断当前行是否已经输出 13 个字符
        jne     .L3                     ; 如果没到 13 个字符，跳到 .L3 继续

        mov     edi, 10                 ; ASCII 换行符 '\n' = 10
        call    putchar                 ; 输出换行
        mov     DWORD PTR [rbp-8], 0   ; count 重置为 0

.L3:
        movzx   eax, BYTE PTR [rbp-1]  ; 将 ch（BYTE）零扩展到 EAX
        add     eax, 1                  ; ch++
        mov     BYTE PTR [rbp-1], al    ; 保存回局部变量 ch

.L2:
        cmp     BYTE PTR [rbp-1], 122  ; 判断 ch 是否 <= 'z'
        jle     .L4                     ; 如果 ch <= 'z'，继续循环输出

        mov     eax, 0                  ; 函数返回值 0
        leave                           
        ret                            
