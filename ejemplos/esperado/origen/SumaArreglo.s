# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "La suma total de los elementos del arreglo es: "

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
T1: .space 8        # t1 (arreglo:entero)
V_datos: .space 8        # $datos (arreglo:entero)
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
    # t1 = newarray 4
    sub esp, 4
    mov eax, 4
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_nuevo
    add esp, 4
    mov dword ptr [T1], eax
    # t1[0] = 5
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 0
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 5
    mov dword ptr [eax], ecx
    # t1[1] = 10
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 1
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 10
    mov dword ptr [eax], ecx
    # t1[2] = 15
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 2
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 15
    mov dword ptr [eax], ecx
    # t1[3] = 20
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 3
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 20
    mov dword ptr [eax], ecx
    # $datos = t1
    mov eax, dword ptr [T1]
    mov dword ptr [V_datos], eax
    # param $datos
    # t2 = call sumarArreglo, 1
    sub esp, 8
    mov eax, dword ptr [V_datos]
    mov dword ptr [esp+0], eax
    call F_sumarArreglo
    add esp, 8
    mov dword ptr [T2], eax
    # print "La suma total de los elementos del arreglo es: "
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println t2
    sub esp, 4
    mov eax, dword ptr [T2]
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

# ---- funcion sumarArreglo ----
#   $arr@sumarArreglo -> [ebp+8]
#   $suma@sumarArreglo -> [ebp-8]
#   t3 -> [ebp-16]
#   t4 -> [ebp-24]
#   $limite@sumarArreglo -> [ebp-32]
#   $i@sumarArreglo -> [ebp-40]
#   t5 -> [ebp-48]
#   t6 -> [ebp-56]
#   t7 -> [ebp-64]
F_sumarArreglo:
    push ebp
    mov ebp, esp
    sub esp, 64
    # recibe $arr@sumarArreglo
    # el argumento ya está en [ebp+8]
    # $suma@sumarArreglo = 0
    mov eax, 0
    mov dword ptr [ebp-8], eax
    # t3 = length $arr@sumarArreglo
    sub esp, 4
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_longitud
    add esp, 4
    mov dword ptr [ebp-16], eax
    # t4 = t3 - 1
    mov eax, dword ptr [ebp-16]
    sub eax, 1
    mov dword ptr [ebp-24], eax
    # $limite@sumarArreglo = t4
    mov eax, dword ptr [ebp-24]
    mov dword ptr [ebp-32], eax
    # $i@sumarArreglo = 0
    mov eax, 0
    mov dword ptr [ebp-40], eax
L1:
    # t5 = $i@sumarArreglo <= $limite@sumarArreglo
    mov eax, dword ptr [ebp-40]
    cmp eax, dword ptr [ebp-32]
    setle al
    movzx eax, al
    mov dword ptr [ebp-48], eax
    # ifFalse t5 goto L3
    cmp dword ptr [ebp-48], 0
    je L3
    # t6 = $arr@sumarArreglo[$i@sumarArreglo]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-40]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-56], eax
    # t7 = $suma@sumarArreglo + t6
    mov eax, dword ptr [ebp-8]
    add eax, dword ptr [ebp-56]
    mov dword ptr [ebp-64], eax
    # $suma@sumarArreglo = t7
    mov eax, dword ptr [ebp-64]
    mov dword ptr [ebp-8], eax
L2:
    # $i@sumarArreglo = $i@sumarArreglo + 1
    mov eax, dword ptr [ebp-40]
    add eax, 1
    mov dword ptr [ebp-40], eax
    # goto L1
    jmp L1
L3:
    # return $suma@sumarArreglo
    mov eax, dword ptr [ebp-8]
    mov esp, ebp
    pop ebp
    ret
    # endfunc sumarArreglo
