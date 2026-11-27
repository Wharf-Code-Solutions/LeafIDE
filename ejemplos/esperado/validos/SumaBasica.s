# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
V_a: .space 8        # $a (entero)
V_b: .space 8        # $b (entero)
V_suma: .space 8        # $suma (entero)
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
    # $a = 1
    mov eax, 1
    mov dword ptr [V_a], eax
    # $b = 2
    mov eax, 2
    mov dword ptr [V_b], eax
    # $suma = 3
    mov eax, 3
    mov dword ptr [V_suma], eax
    # halt
    call _leaf_fin
    xor eax, eax
    mov esp, ebp
    pop ebp
    ret
