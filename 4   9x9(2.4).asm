c:
        .long   7 ;第一行开始
        .long   2
        .long   3
        .long   4
        .long   5
        .long   6
        .long   7
        .long   8
        .long   9
        .long   2 ;第二行开始
        .long   4
        .long   7
        .long   8
        .long   10
        .long   12
        .long   14
        .long   16
        .long   18
        .long   3
        .long   6
        .long   9
        .long   12
        .long   15
        .long   18
        .long   21
        .long   24
        .long   27
        .long   4
        .long   8
        .long   12
        .long   16
        .long   7
        .long   24
        .long   28
        .long   32
        .long   36
        .long   5
        .long   10
        .long   15
        .long   20
        .long   25
        .long   30
        .long   35
        .long   40
        .long   45
        .long   6
        .long   12
        .long   18
        .long   24
        .long   30
        .long   7
        .long   42
        .long   48
        .long   54
        .long   7
        .long   14
        .long   21
        .long   28
        .long   35
        .long   42
        .long   49
        .long   56
        .long   63
        .long   8
        .long   16
        .long   24
        .long   32
        .long   40
        .long   48
        .long   56
        .long   7
        .long   72
        .long   9
        .long   18
        .long   27
        .long   36
        .long   45
        .long   54
        .long   63
        .long   72
        .long   81
mu(int, int):
        push    rbp
        mov     rbp, rsp
        mov     DWORD PTR [rbp-4], edi ;x->局部变量 
        mov     DWORD PTR [rbp-8], esi ;y->局部变量 
        mov     eax, DWORD PTR [rbp-4] ;eax=x
        imul    eax, DWORD PTR [rbp-8] ;eax=x*y
        pop     rbp
        ret ;返回x*y
.LC0:
        .string "x" ;输出x
.LC1:
        .string " "
.LC2:
        .string "y" ;输出y
.LC3:
        .string "   error" ;输出error
main:
        push    rbp
        mov     rbp, rsp
        sub     rsp, 16 ;保存局部变量
        mov     esi, OFFSET FLAT:.LC0
        mov     edi, OFFSET FLAT:std::cout
        call    std::basic_ostream<char, std::char_traits<char>>& std::operator<<<std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&, char const*)
        mov     esi, OFFSET FLAT:.LC1
        mov     rdi, rax
        call    std::basic_ostream<char, std::char_traits<char>>& std::operator<<<std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&, char const*)
        mov     esi, OFFSET FLAT:.LC2
        mov     rdi, rax
        call    std::basic_ostream<char, std::char_traits<char>>& std::operator<<<std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&, char const*)
        mov     esi, OFFSET FLAT:std::basic_ostream<char, std::char_traits<char>>& std::endl<char, std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&)
        mov     rdi, rax
        call    std::ostream::operator<<(std::ostream& (*)(std::ostream&))
        mov     DWORD PTR [rbp-4], 0
        jmp     .L4 ;进入外层循环
.L8:
        mov     DWORD PTR [rbp-8], 0
        jmp     .L5 ;内存循环
.L7:
        mov     eax, DWORD PTR [rbp-8]      ; eax = j
        lea     edx, [rax+1]                ; edx = j+1
        mov     eax, DWORD PTR [rbp-4]      ; eax = i
        add     eax, 1                      ; eax = i+1
        mov     esi, edx                    ; y = j+1
        mov     edi, eax                    ; x = i+1
        call    mu(int,int)                 ; ECX = x*(y)
        mov     ecx, eax                    ; 保存结果 ECX
        mov     eax, DWORD PTR [rbp-8]      ; j
        movsx   rsi, eax                    ; rsi = j
        mov     eax, DWORD PTR [rbp-4]      ; i
        movsx   rdx, eax                    ; rdx = i

        mov     rax, rdx
        sal     rax, 3                      ; i * 8
        add     rax, rdx                    ; i * 9     ← 每行 9 个元素
        add     rax, rsi                    ; i*9 + j
        mov     eax, DWORD PTR c[0+rax*4]   ; 取出表格中的值
        cmp     ecx, eax ; 比较 mu(i+1,j+1) 和 c[i][j]
        setne   al                           ; al = (不相等)
        test    al, al
        je      .L6                          ; 若无错误跳过
        mov     eax, DWORD PTR [rbp-4]
        add     eax, 1                       ; x = i+1
        mov     esi, eax
        mov     edi, OFFSET FLAT:std::cout   ; cout << x
        call    std::ostream::operator<<(int)
        mov     esi, OFFSET FLAT:.LC1       
        mov     rdi, rax
        call    std::operator<<
        mov     rdx, rax
        mov     eax, DWORD PTR [rbp-8]
        add     eax, 1                       ; y = j+1
        mov     esi, eax
        mov     rdi, rdx
        call    std::ostream::operator<<(int)
        mov     esi, OFFSET FLAT:.LC3       
        mov     rdi, rax
        call    std::operator<<
        mov     esi, OFFSET FLAT:std::endl
        mov     rdi, rax
        call    std::ostream::operator<<
.L6:
        add     DWORD PTR [rbp-8], 1        ; j++
.L5:
        cmp     DWORD PTR [rbp-8], 8
        jle     .L7                         ; j <= 8
        add     DWORD PTR [rbp-4], 1 ;i++
.L4:
        cmp     DWORD PTR [rbp-4], 8
        jle     .L8
        mov     eax, 0
        leave
        ret