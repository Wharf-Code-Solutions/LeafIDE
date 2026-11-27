# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "Calcular operaci\303\263n de 2 n\303\272mero"
S2: .asciz "Ingresa un n\303\272mero entero"
S3: .asciz "Elije la operaci\303\263n a realizar: 1)Suma 2)Resta 3)Multipliaci\303\263n 4)Divisi\303\263n"
S4: .asciz "Suma: "
S5: .asciz "Resta: "
S6: .asciz "Multiplicacion: "
S7: .asciz "Division: "
S8: .asciz "Error: Opcion no valida"

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
T1: .space 8        # t1 (?)
V_a: .space 8        # $a (entero)
T2: .space 8        # t2 (?)
V_b: .space 8        # $b (entero)
T3: .space 8        # t3 (?)
V_opcion: .space 8        # $opcion (entero)
T4: .space 8        # t4 (logico)
T5: .space 8        # t5 (logico)
T6: .space 8        # t6 (logico)
T7: .space 8        # t7 (logico)
T8: .space 8        # t8 (entero)
T9: .space 8        # t9 (entero)
T10: .space 8        # t10 (entero)
T11: .space 8        # t11 (decimal)
T12: .space 8        # t12 (decimal)
T13: .space 8        # t13 (decimal)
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
    # println "Calcular operación de 2 número"
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # t1 = read "Ingresa un número entero"
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_leer
    add esp, 4
    mov dword ptr [T1], eax
    # $a = t1
    sub esp, 4
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    call _leaf_texto_a_entero
    add esp, 4
    mov dword ptr [AUX0], eax
    mov eax, dword ptr [AUX0]
    mov dword ptr [V_a], eax
    # t2 = read "Ingresa un número entero"
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_leer
    add esp, 4
    mov dword ptr [T2], eax
    # $b = t2
    sub esp, 4
    mov eax, dword ptr [T2]
    mov dword ptr [esp+0], eax
    call _leaf_texto_a_entero
    add esp, 4
    mov dword ptr [AUX0], eax
    mov eax, dword ptr [AUX0]
    mov dword ptr [V_b], eax
    # t3 = read "Elije la operación a realizar: 1)Suma 2)Resta 3)Multipliación 4)División"
    sub esp, 4
    mov eax, OFFSET S3
    mov dword ptr [esp+0], eax
    call _leaf_leer
    add esp, 4
    mov dword ptr [T3], eax
    # $opcion = t3
    sub esp, 4
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    call _leaf_texto_a_entero
    add esp, 4
    mov dword ptr [AUX0], eax
    mov eax, dword ptr [AUX0]
    mov dword ptr [V_opcion], eax
    # t4 = $opcion == 1
    mov eax, dword ptr [V_opcion]
    cmp eax, 1
    sete al
    movzx eax, al
    mov dword ptr [T4], eax
    # if t4 goto L3
    cmp dword ptr [T4], 0
    jne L3
    # t5 = $opcion == 2
    mov eax, dword ptr [V_opcion]
    cmp eax, 2
    sete al
    movzx eax, al
    mov dword ptr [T5], eax
    # if t5 goto L4
    cmp dword ptr [T5], 0
    jne L4
    # t6 = $opcion == 3
    mov eax, dword ptr [V_opcion]
    cmp eax, 3
    sete al
    movzx eax, al
    mov dword ptr [T6], eax
    # if t6 goto L5
    cmp dword ptr [T6], 0
    jne L5
    # t7 = $opcion == 4
    mov eax, dword ptr [V_opcion]
    cmp eax, 4
    sete al
    movzx eax, al
    mov dword ptr [T7], eax
    # if t7 goto L6
    cmp dword ptr [T7], 0
    jne L6
    # goto L2
    jmp L2
L3:
    # t8 = $a + $b
    mov eax, dword ptr [V_a]
    add eax, dword ptr [V_b]
    mov dword ptr [T8], eax
    # print "Suma: "
    sub esp, 4
    mov eax, OFFSET S4
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println t8
    sub esp, 4
    mov eax, dword ptr [T8]
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
    # goto L1
    jmp L1
L4:
    # t9 = $a - $b
    mov eax, dword ptr [V_a]
    sub eax, dword ptr [V_b]
    mov dword ptr [T9], eax
    # print "Resta: "
    sub esp, 4
    mov eax, OFFSET S5
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println t9
    sub esp, 4
    mov eax, dword ptr [T9]
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
    # goto L1
    jmp L1
L5:
    # t10 = $a * $b
    mov eax, dword ptr [V_a]
    imul eax, dword ptr [V_b]
    mov dword ptr [T10], eax
    # print "Multiplicacion: "
    sub esp, 4
    mov eax, OFFSET S6
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println t10
    sub esp, 4
    mov eax, dword ptr [T10]
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
    # goto L1
    jmp L1
L6:
    # t11 = (decimal) $a
    cvtsi2sd xmm7, dword ptr [V_a]
    movsd qword ptr [AUX0], xmm7
    movsd xmm0, qword ptr [AUX0]
    movsd qword ptr [T11], xmm0
    # t12 = (decimal) $b
    cvtsi2sd xmm7, dword ptr [V_b]
    movsd qword ptr [AUX0], xmm7
    movsd xmm0, qword ptr [AUX0]
    movsd qword ptr [T12], xmm0
    # t13 = t11 / t12
    movsd xmm0, qword ptr [T11]
    movsd xmm1, qword ptr [T12]
    xorpd xmm2, xmm2
    ucomisd xmm1, xmm2
    jne LX1
    call _leaf_error_division
LX1:
    divsd xmm0, xmm1
    movsd qword ptr [T13], xmm0
    # print "Division: "
    sub esp, 4
    mov eax, OFFSET S7
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println t13
    sub esp, 8
    movsd xmm0, qword ptr [T13]
    movsd qword ptr [esp+0], xmm0
    call _leaf_mostrar_decimal
    add esp, 8
    call _leaf_salto_linea
    # goto L1
    jmp L1
L2:
    # println "Error: Opcion no valida"
    sub esp, 4
    mov eax, OFFSET S8
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
L1:
    # halt
    call _leaf_fin
    xor eax, eax
    mov esp, ebp
    pop ebp
    ret
