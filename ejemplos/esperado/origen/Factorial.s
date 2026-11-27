# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "Calculando recursivamente el factorial de "
S2: .asciz "El resultado es: "

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
V_numeroEvaluar: .space 8        # $numeroEvaluar (entero)
T1: .space 8        # t1 (entero)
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
    # $numeroEvaluar = 5
    mov eax, 5
    mov dword ptr [V_numeroEvaluar], eax
    # print "Calculando recursivamente el factorial de "
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println 5
    sub esp, 4
    mov eax, 5
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
    # param 5
    # t1 = call factorial, 1
    sub esp, 8
    mov eax, 5
    mov dword ptr [esp+0], eax
    call F_factorial
    add esp, 8
    mov dword ptr [T1], eax
    # print "El resultado es: "
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println t1
    sub esp, 4
    mov eax, dword ptr [T1]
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

# ---- funcion factorial ----
#   $n@factorial -> [ebp+8]
#   t2 -> [ebp-8]
#   t3 -> [ebp-16]
#   t4 -> [ebp-24]
#   t5 -> [ebp-32]
F_factorial:
    push ebp
    mov ebp, esp
    sub esp, 32
    # recibe $n@factorial
    # el argumento ya está en [ebp+8]
    # t2 = $n@factorial <= 1
    mov eax, dword ptr [ebp+8]
    cmp eax, 1
    setle al
    movzx eax, al
    mov dword ptr [ebp-8], eax
    # ifFalse t2 goto L2
    cmp dword ptr [ebp-8], 0
    je L2
    # return 1
    mov eax, 1
    mov esp, ebp
    pop ebp
    ret
    # goto L1
    jmp L1
L2:
    # t3 = $n@factorial - 1
    mov eax, dword ptr [ebp+8]
    sub eax, 1
    mov dword ptr [ebp-16], eax
    # param t3
    # t4 = call factorial, 1
    sub esp, 8
    mov eax, dword ptr [ebp-16]
    mov dword ptr [esp+0], eax
    call F_factorial
    add esp, 8
    mov dword ptr [ebp-24], eax
    # t5 = $n@factorial * t4
    mov eax, dword ptr [ebp+8]
    imul eax, dword ptr [ebp-24]
    mov dword ptr [ebp-32], eax
    # return t5
    mov eax, dword ptr [ebp-32]
    mov esp, ebp
    pop ebp
    ret
L1:
    # return
    mov esp, ebp
    pop ebp
    ret
    # endfunc factorial
