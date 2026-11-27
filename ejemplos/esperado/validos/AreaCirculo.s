# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
D1: .quad 0x400921F9F01B866E        # 3.14159
S1: .asciz "Calculando el area de un circulo de radio "
S2: .asciz "Resultado: "

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
V_radio: .space 8        # $radio (entero)
T1: .space 8        # t1 (decimal)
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
    # $radio = 6
    mov eax, 6
    mov dword ptr [V_radio], eax
    # print "Calculando el area de un circulo de radio "
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println 6
    sub esp, 4
    mov eax, 6
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
    # param 6
    # t1 = call calcularArea, 1
    sub esp, 8
    mov eax, 6
    mov dword ptr [esp+0], eax
    call F_calcularArea
    add esp, 8
    movsd qword ptr [T1], xmm0
    # print "Resultado: "
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println t1
    sub esp, 8
    movsd xmm0, qword ptr [T1]
    movsd qword ptr [esp+0], xmm0
    call _leaf_mostrar_decimal
    add esp, 8
    call _leaf_salto_linea
    # halt
    call _leaf_fin
    xor eax, eax
    mov esp, ebp
    pop ebp
    ret

# ---- funcion calcularArea ----
#   $radio@calcularArea -> [ebp+8]
#   $PI@calcularArea -> [ebp-8]
#   t2 -> [ebp-16]
#   t3 -> [ebp-24]
#   t4 -> [ebp-32]
F_calcularArea:
    push ebp
    mov ebp, esp
    sub esp, 32
    # recibe $radio@calcularArea
    # el argumento ya está en [ebp+8]
    # $PI@calcularArea = 3.14159
    movsd xmm0, qword ptr [D1]
    movsd qword ptr [ebp-8], xmm0
    # t2 = $radio@calcularArea * $radio@calcularArea
    mov eax, dword ptr [ebp+8]
    imul eax, dword ptr [ebp+8]
    mov dword ptr [ebp-16], eax
    # t3 = (decimal) t2
    cvtsi2sd xmm7, dword ptr [ebp-16]
    movsd qword ptr [AUX0], xmm7
    movsd xmm0, qword ptr [AUX0]
    movsd qword ptr [ebp-24], xmm0
    # t4 = 3.14159 * t3
    movsd xmm0, qword ptr [D1]
    movsd xmm1, qword ptr [ebp-24]
    mulsd xmm0, xmm1
    movsd qword ptr [ebp-32], xmm0
    # return t4
    movsd xmm0, qword ptr [ebp-32]
    mov esp, ebp
    pop ebp
    ret
    # endfunc calcularArea
