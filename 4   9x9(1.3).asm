.LC0:
        .string "*"                     ; 定义字符串常量 "*"，
.LC1:
        .string "="                     ; 定义字符串常量 "="，

main:
        push    rbp                     ; 保存调用者的基址寄存器
        mov     rbp, rsp                ; 建立新的栈帧
        sub     rsp, 16                 

        mov     DWORD PTR [rbp-4], 9    ; 外层循环变量 i = 9
        jmp     .L2                     ; 跳转到外层循环条件检查

.L5:
        mov     DWORD PTR [rbp-8], 1    ; 内层循环变量 j = 1
        jmp     .L3                     ; 跳转到内层循环条件判断

.L4:
        mov     eax, DWORD PTR [rbp-4]  ; eax = i
        mov     esi, eax                ; 第二个参数 esi = i
        mov     edi, OFFSET FLAT:std::cout ; 第一个参数 edi = &std::cout
        call    std::ostream::operator<<(int) ; 调用 cout << i

        mov     esi, OFFSET FLAT:.LC0   ; esi = 地址("*")
        mov     rdi, rax                ; rdi = cout 返回对象引用
        call    std::basic_ostream<char, std::char_traits<char>>& std::operator<<<std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&, char const*) 
                                        ; 调用 cout << "*"

        mov     rdx, rax                ; 保存 cout 流对象引用到 rdx
        mov     eax, DWORD PTR [rbp-8]  ; eax = j
        mov     esi, eax                ; esi = j
        mov     rdi, rdx                ; rdi = cout
        call    std::ostream::operator<<(int) ; 调用 cout << j

        mov     esi, OFFSET FLAT:.LC1   ; esi = 地址("=")
        mov     rdi, rax                ; rdi = cout
        call    std::basic_ostream<char, std::char_traits<char>>& std::operator<<<std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&, char const*) 
                                        ; 调用 cout << "="

        mov     rdx, rax                ; 保存 cout 对象
        mov     eax, DWORD PTR [rbp-4]  ; eax = i
        imul    eax, DWORD PTR [rbp-8]  ; eax = i * j
        mov     esi, eax                ; esi = 乘积结果
        mov     rdi, rdx                ; rdi = cout
        call    std::ostream::operator<<(int) ; 调用 cout << (i * j)

        mov     esi, 32                 ; esi = 字符 ' '（ASCII 32）
        mov     rdi, rax                ; rdi = cout
        call    std::basic_ostream<char, std::char_traits<char>>& std::operator<<<std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&, char) 
                                        ; 调用 cout << ' '

        add     DWORD PTR [rbp-8], 1    ; j++
.L3:
        mov     eax, DWORD PTR [rbp-8]  ; eax = j
        cmp     eax, DWORD PTR [rbp-4]  ; 比较 j 和 i
        jle     .L4                     ; 若 j <= i，跳转到 .L4 执行内层循环体

        mov     esi, OFFSET FLAT:std::basic_ostream<char, std::char_traits<char>>& std::endl<char, std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&) 
                                        ; esi = endl 函数地址
        mov     edi, OFFSET FLAT:std::cout ; edi = cout
        call    std::ostream::operator<<(std::ostream& (*)(std::ostream&)) 
                                        ; 调用 cout << endl（换行）

        sub     DWORD PTR [rbp-4], 1    ; i-- 外层循环变量递减
.L2:
        cmp     DWORD PTR [rbp-4], 0    ; 判断 i 是否大于0
        jg      .L5                     ; 若 i > 0，跳转到 .L5 继续外层循环

        mov     eax, 0                  ; 返回值 = 0
        leave                           ; 恢复栈帧（mov rsp, rbp; pop rbp）
        ret                             ; 函数返回
