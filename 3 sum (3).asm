main:
        push    rbp                    ; 保存旧的基址指针
        mov     rbp, rsp              ; 设置新的基址指针
        sub     rsp, 16               ; 在栈上分配16字节空间
        
        lea     rax, [rbp-4]          ; 将变量n的地址加载到RAX
        mov     rsi, rax              ; 将n的地址作为第二个参数传递给operator>>
        mov     edi, OFFSET FLAT:std::cin  ; 将std::cin的地址作为第一个参数
        call    std::istream::operator>>(int&)  ; 调用cin >> n
        
        mov     eax, DWORD PTR [rbp-4]    ; 从栈中读取n的值到EAX
        lea     edx, [rax+1]          ; EDX = n + 1
        mov     eax, DWORD PTR [rbp-4]    ; 再次读取n的值到EAX
        imul    eax, edx              ; EAX = n * (n + 1)

        mov     edx, eax              ; 将乘积复制到EDX
        shr     edx, 31               ; 将EDX右移31位，得到符号位，0表示正数，-1表示负数
        add     eax, edx              ; 如果EAX是负数，加-1；如果是正数，加0
        sar     eax, 1                ; 除以2
        
        mov     esi, eax              ; 将计算结果作为第二个参数传递给operator<<
        mov     edi, OFFSET FLAT:std::cout  ; 将std::cout的地址作为第一个参数
        call    std::ostream::operator<<(int)  ; 调用cout << 计算结果
        
        mov     eax, 0                ; 设置返回值0
        leave                         
        ret                           