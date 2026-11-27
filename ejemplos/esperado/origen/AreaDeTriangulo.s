# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
D1: .quad 0x4031800000000000        # 17.5
S1: .asciz "Calculando el area de un triangulo de 5x7..."
S2: .asciz "El area resultante es: "

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
V_base: .space 8        # $base (entero)
V_altura: .space 8        # $altura (entero)
V_area: .space 8        # $area (decimal)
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
    # $base = 5
    mov eax, 5
    mov dword ptr [V_base], eax
    # $altura = 7
    mov eax, 7
    mov dword ptr [V_altura], eax
    # $area = 17.5
    movsd xmm0, qword ptr [D1]
    movsd qword ptr [V_area], xmm0
    # println "Calculando el area de un triangulo de 5x7..."
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # print "El area resultante es: "
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println 17.5
    sub esp, 8
    movsd xmm0, qword ptr [D1]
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
