# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "La suma de todos los numeros del 1 al "
S2: .asciz " es: "

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
V_limite: .space 8        # $limite (entero)
V_suma: .space 8        # $suma (entero)
V_i: .space 8        # $i (entero)
T1: .space 8        # t1 (logico)
T2: .space 8        # t2 (entero)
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
    # $limite = 10
    mov eax, 10
    mov dword ptr [V_limite], eax
    # $suma = 0
    mov eax, 0
    mov dword ptr [V_suma], eax
    # $i = 1
    mov eax, 1
    mov dword ptr [V_i], eax
L1:
    # t1 = $i <= $limite
    mov eax, dword ptr [V_i]
    cmp eax, dword ptr [V_limite]
    setle al
    movzx eax, al
    mov dword ptr [T1], eax
    # ifFalse t1 goto L3
    cmp dword ptr [T1], 0
    je L3
    # t2 = $suma + $i
    mov eax, dword ptr [V_suma]
    add eax, dword ptr [V_i]
    mov dword ptr [T2], eax
    # $suma = t2
    mov eax, dword ptr [T2]
    mov dword ptr [V_suma], eax
L2:
    # $i = $i + 1
    mov eax, dword ptr [V_i]
    add eax, 1
    mov dword ptr [V_i], eax
    # goto L1
    jmp L1
L3:
    # print "La suma de todos los numeros del 1 al "
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # print $limite
    sub esp, 4
    mov eax, dword ptr [V_limite]
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    # print " es: "
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $suma
    sub esp, 4
    mov eax, dword ptr [V_suma]
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
    # halt
    call _leaf_fin
    xor eax, eax
    mov esp, ebp
    pop ebp
    ret
