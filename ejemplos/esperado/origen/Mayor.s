# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "Arreglo analizado: "
S2: .asciz "entero"
S3: .asciz "El numero mayor es: "

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
T1: .space 8        # t1 (arreglo:entero)
V_numeros: .space 8        # $numeros (arreglo:entero)
T2: .space 8        # t2 (entero)
V_mayor: .space 8        # $mayor (entero)
T3: .space 8        # t3 (entero)
T4: .space 8        # t4 (entero)
V_limite: .space 8        # $limite (entero)
V_i: .space 8        # $i (entero)
T5: .space 8        # t5 (logico)
T6: .space 8        # t6 (entero)
T7: .space 8        # t7 (logico)
T8: .space 8        # t8 (entero)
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
    # t1 = newarray 5
    sub esp, 4
    mov eax, 5
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_nuevo
    add esp, 4
    mov dword ptr [T1], eax
    # t1[0] = 12
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 0
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 12
    mov dword ptr [eax], ecx
    # t1[1] = 45
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 1
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 45
    mov dword ptr [eax], ecx
    # t1[2] = 7
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 2
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 7
    mov dword ptr [eax], ecx
    # t1[3] = 89
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 3
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 89
    mov dword ptr [eax], ecx
    # t1[4] = 23
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 4
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 23
    mov dword ptr [eax], ecx
    # $numeros = t1
    mov eax, dword ptr [T1]
    mov dword ptr [V_numeros], eax
    # t2 = $numeros[0]
    sub esp, 8
    mov eax, dword ptr [V_numeros]
    mov dword ptr [esp+0], eax
    mov eax, 0
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [T2], eax
    # $mayor = t2
    mov eax, dword ptr [T2]
    mov dword ptr [V_mayor], eax
    # t3 = length $numeros
    sub esp, 4
    mov eax, dword ptr [V_numeros]
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_longitud
    add esp, 4
    mov dword ptr [T3], eax
    # t4 = t3 - 1
    mov eax, dword ptr [T3]
    sub eax, 1
    mov dword ptr [T4], eax
    # $limite = t4
    mov eax, dword ptr [T4]
    mov dword ptr [V_limite], eax
    # $i = 1
    mov eax, 1
    mov dword ptr [V_i], eax
L1:
    # t5 = $i <= $limite
    mov eax, dword ptr [V_i]
    cmp eax, dword ptr [V_limite]
    setle al
    movzx eax, al
    mov dword ptr [T5], eax
    # ifFalse t5 goto L3
    cmp dword ptr [T5], 0
    je L3
    # t6 = $numeros[$i]
    sub esp, 8
    mov eax, dword ptr [V_numeros]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [V_i]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [T6], eax
    # t7 = t6 > $mayor
    mov eax, dword ptr [T6]
    cmp eax, dword ptr [V_mayor]
    setg al
    movzx eax, al
    mov dword ptr [T7], eax
    # ifFalse t7 goto L4
    cmp dword ptr [T7], 0
    je L4
    # t8 = $numeros[$i]
    sub esp, 8
    mov eax, dword ptr [V_numeros]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [V_i]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [T8], eax
    # $mayor = t8
    mov eax, dword ptr [T8]
    mov dword ptr [V_mayor], eax
L4:
L2:
    # $i = $i + 1
    mov eax, dword ptr [V_i]
    add eax, 1
    mov dword ptr [V_i], eax
    # goto L1
    jmp L1
L3:
    # print "Arreglo analizado: "
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $numeros
    sub esp, 8
    mov eax, dword ptr [V_numeros]
    mov dword ptr [esp+0], eax
    mov eax, OFFSET S2
    mov dword ptr [esp+4], eax
    call _leaf_mostrar_arreglo
    add esp, 8
    call _leaf_salto_linea
    # print "El numero mayor es: "
    sub esp, 4
    mov eax, OFFSET S3
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $mayor
    sub esp, 4
    mov eax, dword ptr [V_mayor]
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
