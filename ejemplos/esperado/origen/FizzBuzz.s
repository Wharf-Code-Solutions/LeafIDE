# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "Ingresa un n\303\272mero entero"
S2: .asciz "--- Iniciando secuencia FizzBuzz hasta el "
S3: .asciz " ---"
S4: .asciz "FizzBuzz"
S5: .asciz "Fizz"
S6: .asciz "Buzz"

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
T1: .space 8        # t1 (?)
V_n: .space 8        # $n (entero)
# Celdas auxiliares para conversiones dentro de una misma cuádrupla
AUX0: .space 8
AUX1: .space 8
AUX2: .space 8
AUX3: .space 8
AUX4: .space 8
AUX5: .space 8
AUX6: .space 8
AUX7: .space 8

    .text
    .globl _main

# ---- programa principal ----
_main:
    push ebp
    mov ebp, esp
    call _leaf_inicio
    # t1 = read "Ingresa un número entero"
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_leer
    add esp, 4
    mov dword ptr [T1], eax
    # $n = t1
    sub esp, 4
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    call _leaf_texto_a_entero
    add esp, 4
    mov dword ptr [AUX0], eax
    mov eax, dword ptr [AUX0]
    mov dword ptr [V_n], eax
    # param $n
    # call ejecutarFizzBuzz, 1
    sub esp, 8
    mov eax, dword ptr [V_n]
    mov dword ptr [esp+0], eax
    call F_ejecutarFizzBuzz
    add esp, 8
    # print "--- Iniciando secuencia FizzBuzz hasta el "
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # print $n
    sub esp, 4
    mov eax, dword ptr [V_n]
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    # println " ---"
    sub esp, 4
    mov eax, OFFSET S3
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # halt
    call _leaf_fin
    xor eax, eax
    mov esp, ebp
    pop ebp
    ret

# ---- funcion ejecutarFizzBuzz ----
#   $limite@ejecutarFizzBuzz -> [ebp+8]
#   $i@ejecutarFizzBuzz -> [ebp-8]
#   t2 -> [ebp-16]
#   t4 -> [ebp-24]
#   t5 -> [ebp-32]
#   t3 -> [ebp-40]
#   t6 -> [ebp-48]
#   t7 -> [ebp-56]
#   t8 -> [ebp-64]
#   t9 -> [ebp-72]
#   t10 -> [ebp-80]
#   t11 -> [ebp-88]
F_ejecutarFizzBuzz:
    push ebp
    mov ebp, esp
    sub esp, 88
    # recibe $limite@ejecutarFizzBuzz
    # el argumento ya está en [ebp+8]
    # $i@ejecutarFizzBuzz = 1
    mov eax, 1
    mov dword ptr [ebp-8], eax
L1:
    # t2 = $i@ejecutarFizzBuzz <= $limite@ejecutarFizzBuzz
    mov eax, dword ptr [ebp-8]
    cmp eax, dword ptr [ebp+8]
    setle al
    movzx eax, al
    mov dword ptr [ebp-16], eax
    # ifFalse t2 goto L3
    cmp dword ptr [ebp-16], 0
    je L3
    # t4 = $i@ejecutarFizzBuzz % 3
    mov eax, dword ptr [ebp-8]
    mov ecx, 3
    test ecx, ecx
    jne LX1
    call _leaf_error_modulo
LX1:
    cmp ecx, -1
    jne LX2
    xor edx, edx
    jmp LX3
LX2:
    cdq
    idiv ecx
LX3:
    mov eax, edx
    mov dword ptr [ebp-24], eax
    # t5 = t4 == 0
    mov eax, dword ptr [ebp-24]
    cmp eax, 0
    sete al
    movzx eax, al
    mov dword ptr [ebp-32], eax
    # t3 = t5
    mov eax, dword ptr [ebp-32]
    mov dword ptr [ebp-40], eax
    # ifFalse t3 goto L5
    cmp dword ptr [ebp-40], 0
    je L5
    # t6 = $i@ejecutarFizzBuzz % 5
    mov eax, dword ptr [ebp-8]
    mov ecx, 5
    test ecx, ecx
    jne LX4
    call _leaf_error_modulo
LX4:
    cmp ecx, -1
    jne LX5
    xor edx, edx
    jmp LX6
LX5:
    cdq
    idiv ecx
LX6:
    mov eax, edx
    mov dword ptr [ebp-48], eax
    # t7 = t6 == 0
    mov eax, dword ptr [ebp-48]
    cmp eax, 0
    sete al
    movzx eax, al
    mov dword ptr [ebp-56], eax
    # t3 = t7
    mov eax, dword ptr [ebp-56]
    mov dword ptr [ebp-40], eax
L5:
    # ifFalse t3 goto L6
    cmp dword ptr [ebp-40], 0
    je L6
    # println "FizzBuzz"
    sub esp, 4
    mov eax, OFFSET S4
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # goto L4
    jmp L4
L6:
    # t8 = $i@ejecutarFizzBuzz % 3
    mov eax, dword ptr [ebp-8]
    mov ecx, 3
    test ecx, ecx
    jne LX7
    call _leaf_error_modulo
LX7:
    cmp ecx, -1
    jne LX8
    xor edx, edx
    jmp LX9
LX8:
    cdq
    idiv ecx
LX9:
    mov eax, edx
    mov dword ptr [ebp-64], eax
    # t9 = t8 == 0
    mov eax, dword ptr [ebp-64]
    cmp eax, 0
    sete al
    movzx eax, al
    mov dword ptr [ebp-72], eax
    # ifFalse t9 goto L7
    cmp dword ptr [ebp-72], 0
    je L7
    # println "Fizz"
    sub esp, 4
    mov eax, OFFSET S5
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # goto L4
    jmp L4
L7:
    # t10 = $i@ejecutarFizzBuzz % 5
    mov eax, dword ptr [ebp-8]
    mov ecx, 5
    test ecx, ecx
    jne LX10
    call _leaf_error_modulo
LX10:
    cmp ecx, -1
    jne LX11
    xor edx, edx
    jmp LX12
LX11:
    cdq
    idiv ecx
LX12:
    mov eax, edx
    mov dword ptr [ebp-80], eax
    # t11 = t10 == 0
    mov eax, dword ptr [ebp-80]
    cmp eax, 0
    sete al
    movzx eax, al
    mov dword ptr [ebp-88], eax
    # ifFalse t11 goto L8
    cmp dword ptr [ebp-88], 0
    je L8
    # println "Buzz"
    sub esp, 4
    mov eax, OFFSET S6
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # goto L4
    jmp L4
L8:
    # println $i@ejecutarFizzBuzz
    sub esp, 4
    mov eax, dword ptr [ebp-8]
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
L4:
L2:
    # $i@ejecutarFizzBuzz = $i@ejecutarFizzBuzz + 1
    mov eax, dword ptr [ebp-8]
    add eax, 1
    mov dword ptr [ebp-8], eax
    # goto L1
    jmp L1
L3:
    # return
    mov esp, ebp
    pop ebp
    ret
    # endfunc ejecutarFizzBuzz
