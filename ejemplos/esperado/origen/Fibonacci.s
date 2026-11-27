# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "Buscando el numero de Fibonacci en la posicion "
S2: .asciz "El resultado optimizado es: "

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
V_n: .space 8        # $n (entero)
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
    # $n = 8
    mov eax, 8
    mov dword ptr [V_n], eax
    # print "Buscando el numero de Fibonacci en la posicion "
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println 8
    sub esp, 4
    mov eax, 8
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_entero
    add esp, 4
    call _leaf_salto_linea
    # param 8
    # t1 = call fibonacciOptimo, 1
    sub esp, 8
    mov eax, 8
    mov dword ptr [esp+0], eax
    call F_fibonacciOptimo
    add esp, 8
    mov dword ptr [T1], eax
    # print "El resultado optimizado es: "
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

# ---- funcion fibonacciOptimo ----
#   $posicion@fibonacciOptimo -> [ebp+8]
#   t2 -> [ebp-8]
#   t3 -> [ebp-16]
#   $a@fibonacciOptimo -> [ebp-24]
#   $b@fibonacciOptimo -> [ebp-32]
#   $c@fibonacciOptimo -> [ebp-40]
#   t4 -> [ebp-48]
#   $limite@fibonacciOptimo -> [ebp-56]
#   $i@fibonacciOptimo -> [ebp-64]
#   t5 -> [ebp-72]
#   t6 -> [ebp-80]
F_fibonacciOptimo:
    push ebp
    mov ebp, esp
    sub esp, 80
    # recibe $posicion@fibonacciOptimo
    # el argumento ya está en [ebp+8]
    # t2 = $posicion@fibonacciOptimo <= 0
    mov eax, dword ptr [ebp+8]
    cmp eax, 0
    setle al
    movzx eax, al
    mov dword ptr [ebp-8], eax
    # ifFalse t2 goto L1
    cmp dword ptr [ebp-8], 0
    je L1
    # return 0
    mov eax, 0
    mov esp, ebp
    pop ebp
    ret
L1:
    # t3 = $posicion@fibonacciOptimo == 1
    mov eax, dword ptr [ebp+8]
    cmp eax, 1
    sete al
    movzx eax, al
    mov dword ptr [ebp-16], eax
    # ifFalse t3 goto L2
    cmp dword ptr [ebp-16], 0
    je L2
    # return 1
    mov eax, 1
    mov esp, ebp
    pop ebp
    ret
L2:
    # $a@fibonacciOptimo = 0
    mov eax, 0
    mov dword ptr [ebp-24], eax
    # $b@fibonacciOptimo = 1
    mov eax, 1
    mov dword ptr [ebp-32], eax
    # $c@fibonacciOptimo = 0
    mov eax, 0
    mov dword ptr [ebp-40], eax
    # t4 = $posicion@fibonacciOptimo - 1
    mov eax, dword ptr [ebp+8]
    sub eax, 1
    mov dword ptr [ebp-48], eax
    # $limite@fibonacciOptimo = t4
    mov eax, dword ptr [ebp-48]
    mov dword ptr [ebp-56], eax
    # $i@fibonacciOptimo = 1
    mov eax, 1
    mov dword ptr [ebp-64], eax
L3:
    # t5 = $i@fibonacciOptimo <= $limite@fibonacciOptimo
    mov eax, dword ptr [ebp-64]
    cmp eax, dword ptr [ebp-56]
    setle al
    movzx eax, al
    mov dword ptr [ebp-72], eax
    # ifFalse t5 goto L5
    cmp dword ptr [ebp-72], 0
    je L5
    # t6 = $a@fibonacciOptimo + $b@fibonacciOptimo
    mov eax, dword ptr [ebp-24]
    add eax, dword ptr [ebp-32]
    mov dword ptr [ebp-80], eax
    # $c@fibonacciOptimo = t6
    mov eax, dword ptr [ebp-80]
    mov dword ptr [ebp-40], eax
    # $a@fibonacciOptimo = $b@fibonacciOptimo
    mov eax, dword ptr [ebp-32]
    mov dword ptr [ebp-24], eax
    # $b@fibonacciOptimo = $c@fibonacciOptimo
    mov eax, dword ptr [ebp-40]
    mov dword ptr [ebp-32], eax
L4:
    # $i@fibonacciOptimo = $i@fibonacciOptimo + 1
    mov eax, dword ptr [ebp-64]
    add eax, 1
    mov dword ptr [ebp-64], eax
    # goto L3
    jmp L3
L5:
    # return $b@fibonacciOptimo
    mov eax, dword ptr [ebp-32]
    mov esp, ebp
    pop ebp
    ret
    # endfunc fibonacciOptimo
