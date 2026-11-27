# Código objeto generado por el compilador Leaf
# Ensamblador x86 de 32 bits, sintaxis Intel. Se ensambla y enlaza con MinGW:
#     gcc programa.s leaf_runtime.c -o programa.exe
    .intel_syntax noprefix

    .data
    .balign 8
SIGNO: .quad 0x8000000000000000        # máscara del signo (negar un decimal)
S1: .asciz "--- INICIANDO BATERIA DE PRUEBAS DE ORDENAMIENTO QA ---"
S2: .asciz "--- PRUEBA 1: BURBUJA ---"
S3: .asciz "Array original :"
S4: .asciz "entero"
S5: .asciz "Array ordenado :"
S6: .asciz "--- PRUEBA 2: INSERCION ---"
S7: .asciz "--- PRUEBA 3: SELECCION ---"
S8: .asciz "--- BATERIA DE PRUEBAS COMPLETADA. ESPERANDO RESULTADOS DEL VISITANTE SEMANTICO ---"

    .bss
    .balign 8
# Variables globales y temporales del programa principal (8 bytes cada una)
T1: .space 8        # t1 (arreglo:entero)
V_listaBurbuja: .space 8        # $listaBurbuja (arreglo:entero)
T2: .space 8        # t2 (arreglo:entero)
V_resultadoBurbuja: .space 8        # $resultadoBurbuja (arreglo:entero)
T3: .space 8        # t3 (arreglo:entero)
V_listaInsercion: .space 8        # $listaInsercion (arreglo:entero)
T4: .space 8        # t4 (arreglo:entero)
V_resultadoInsercion: .space 8        # $resultadoInsercion (arreglo:entero)
T5: .space 8        # t5 (arreglo:entero)
V_listaSeleccion: .space 8        # $listaSeleccion (arreglo:entero)
T6: .space 8        # t6 (arreglo:entero)
V_resultadoSeleccion: .space 8        # $resultadoSeleccion (arreglo:entero)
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
    # println "--- INICIANDO BATERIA DE PRUEBAS DE ORDENAMIENTO QA ---"
    sub esp, 4
    mov eax, OFFSET S1
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # t1 = newarray 9
    sub esp, 4
    mov eax, 9
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_nuevo
    add esp, 4
    mov dword ptr [T1], eax
    # t1[0] = 45
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 0
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 45
    mov dword ptr [eax], ecx
    # t1[1] = 12
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 1
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 12
    mov dword ptr [eax], ecx
    # t1[2] = 89
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 2
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 89
    mov dword ptr [eax], ecx
    # t1[3] = 2
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 3
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 2
    mov dword ptr [eax], ecx
    # t1[4] = 33
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 4
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 33
    mov dword ptr [eax], ecx
    # t1[5] = 71
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 5
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 71
    mov dword ptr [eax], ecx
    # t1[6] = 5
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 6
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 5
    mov dword ptr [eax], ecx
    # t1[7] = 100
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 7
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 100
    mov dword ptr [eax], ecx
    # t1[8] = 1
    sub esp, 8
    mov eax, dword ptr [T1]
    mov dword ptr [esp+0], eax
    mov eax, 8
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 1
    mov dword ptr [eax], ecx
    # $listaBurbuja = t1
    mov eax, dword ptr [T1]
    mov dword ptr [V_listaBurbuja], eax
    # println "--- PRUEBA 1: BURBUJA ---"
    sub esp, 4
    mov eax, OFFSET S2
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # print "Array original :"
    sub esp, 4
    mov eax, OFFSET S3
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $listaBurbuja
    sub esp, 8
    mov eax, dword ptr [V_listaBurbuja]
    mov dword ptr [esp+0], eax
    mov eax, OFFSET S4
    mov dword ptr [esp+4], eax
    call _leaf_mostrar_arreglo
    add esp, 8
    call _leaf_salto_linea
    # param $listaBurbuja
    # t2 = call ordenarBurbuja, 1
    sub esp, 8
    mov eax, dword ptr [V_listaBurbuja]
    mov dword ptr [esp+0], eax
    call F_ordenarBurbuja
    add esp, 8
    mov dword ptr [T2], eax
    # $resultadoBurbuja = t2
    mov eax, dword ptr [T2]
    mov dword ptr [V_resultadoBurbuja], eax
    # print "Array ordenado :"
    sub esp, 4
    mov eax, OFFSET S5
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $resultadoBurbuja
    sub esp, 8
    mov eax, dword ptr [V_resultadoBurbuja]
    mov dword ptr [esp+0], eax
    mov eax, OFFSET S4
    mov dword ptr [esp+4], eax
    call _leaf_mostrar_arreglo
    add esp, 8
    call _leaf_salto_linea
    # t3 = newarray 9
    sub esp, 4
    mov eax, 9
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_nuevo
    add esp, 4
    mov dword ptr [T3], eax
    # t3[0] = 99
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 0
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 99
    mov dword ptr [eax], ecx
    # t3[1] = 10
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 1
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 10
    mov dword ptr [eax], ecx
    # t3[2] = 10
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 2
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 10
    mov dword ptr [eax], ecx
    # t3[3] = 55
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 3
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 55
    mov dword ptr [eax], ecx
    # t3[4] = 3
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 4
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 3
    mov dword ptr [eax], ecx
    # t3[5] = 77
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 5
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 77
    mov dword ptr [eax], ecx
    # t3[6] = 14
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 6
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 14
    mov dword ptr [eax], ecx
    # t3[7] = 8
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 7
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 8
    mov dword ptr [eax], ecx
    # t3[8] = 99
    sub esp, 8
    mov eax, dword ptr [T3]
    mov dword ptr [esp+0], eax
    mov eax, 8
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 99
    mov dword ptr [eax], ecx
    # $listaInsercion = t3
    mov eax, dword ptr [T3]
    mov dword ptr [V_listaInsercion], eax
    # println "--- PRUEBA 2: INSERCION ---"
    sub esp, 4
    mov eax, OFFSET S6
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # print "Array original :"
    sub esp, 4
    mov eax, OFFSET S3
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $listaInsercion
    sub esp, 8
    mov eax, dword ptr [V_listaInsercion]
    mov dword ptr [esp+0], eax
    mov eax, OFFSET S4
    mov dword ptr [esp+4], eax
    call _leaf_mostrar_arreglo
    add esp, 8
    call _leaf_salto_linea
    # param $listaInsercion
    # t4 = call ordenarInsercion, 1
    sub esp, 8
    mov eax, dword ptr [V_listaInsercion]
    mov dword ptr [esp+0], eax
    call F_ordenarInsercion
    add esp, 8
    mov dword ptr [T4], eax
    # $resultadoInsercion = t4
    mov eax, dword ptr [T4]
    mov dword ptr [V_resultadoInsercion], eax
    # print "Array ordenado :"
    sub esp, 4
    mov eax, OFFSET S5
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $resultadoInsercion
    sub esp, 8
    mov eax, dword ptr [V_resultadoInsercion]
    mov dword ptr [esp+0], eax
    mov eax, OFFSET S4
    mov dword ptr [esp+4], eax
    call _leaf_mostrar_arreglo
    add esp, 8
    call _leaf_salto_linea
    # t5 = newarray 10
    sub esp, 4
    mov eax, 10
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_nuevo
    add esp, 4
    mov dword ptr [T5], eax
    # t5[0] = 90
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 0
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 90
    mov dword ptr [eax], ecx
    # t5[1] = 80
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 1
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 80
    mov dword ptr [eax], ecx
    # t5[2] = 70
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 2
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 70
    mov dword ptr [eax], ecx
    # t5[3] = 60
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 3
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 60
    mov dword ptr [eax], ecx
    # t5[4] = 50
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 4
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 50
    mov dword ptr [eax], ecx
    # t5[5] = 40
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 5
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 40
    mov dword ptr [eax], ecx
    # t5[6] = 30
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 6
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 30
    mov dword ptr [eax], ecx
    # t5[7] = 20
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 7
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 20
    mov dword ptr [eax], ecx
    # t5[8] = 10
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 8
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 10
    mov dword ptr [eax], ecx
    # t5[9] = 0
    sub esp, 8
    mov eax, dword ptr [T5]
    mov dword ptr [esp+0], eax
    mov eax, 9
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, 0
    mov dword ptr [eax], ecx
    # $listaSeleccion = t5
    mov eax, dword ptr [T5]
    mov dword ptr [V_listaSeleccion], eax
    # println "--- PRUEBA 3: SELECCION ---"
    sub esp, 4
    mov eax, OFFSET S7
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    call _leaf_salto_linea
    # print "Array original :"
    sub esp, 4
    mov eax, OFFSET S3
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $listaSeleccion
    sub esp, 8
    mov eax, dword ptr [V_listaSeleccion]
    mov dword ptr [esp+0], eax
    mov eax, OFFSET S4
    mov dword ptr [esp+4], eax
    call _leaf_mostrar_arreglo
    add esp, 8
    call _leaf_salto_linea
    # param $listaSeleccion
    # t6 = call ordenarSeleccion, 1
    sub esp, 8
    mov eax, dword ptr [V_listaSeleccion]
    mov dword ptr [esp+0], eax
    call F_ordenarSeleccion
    add esp, 8
    mov dword ptr [T6], eax
    # $resultadoSeleccion = t6
    mov eax, dword ptr [T6]
    mov dword ptr [V_resultadoSeleccion], eax
    # print "Array ordenado :"
    sub esp, 4
    mov eax, OFFSET S5
    mov dword ptr [esp+0], eax
    call _leaf_mostrar_texto
    add esp, 4
    # println $resultadoSeleccion
    sub esp, 8
    mov eax, dword ptr [V_resultadoSeleccion]
    mov dword ptr [esp+0], eax
    mov eax, OFFSET S4
    mov dword ptr [esp+4], eax
    call _leaf_mostrar_arreglo
    add esp, 8
    call _leaf_salto_linea
    # println "--- BATERIA DE PRUEBAS COMPLETADA. ESPERANDO RESULTADOS DEL VISITANTE SEMANTICO ---"
    sub esp, 4
    mov eax, OFFSET S8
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

# ---- funcion ordenarBurbuja ----
#   $arr@ordenarBurbuja -> [ebp+8]
#   t7 -> [ebp-8]
#   $n@ordenarBurbuja -> [ebp-16]
#   $temp@ordenarBurbuja -> [ebp-24]
#   t8 -> [ebp-32]
#   $limiteI@ordenarBurbuja -> [ebp-40]
#   $i@ordenarBurbuja -> [ebp-48]
#   t9 -> [ebp-56]
#   t10 -> [ebp-64]
#   t11 -> [ebp-72]
#   $limiteJ@ordenarBurbuja -> [ebp-80]
#   $j@ordenarBurbuja -> [ebp-88]
#   t12 -> [ebp-96]
#   t13 -> [ebp-104]
#   t14 -> [ebp-112]
#   t15 -> [ebp-120]
#   t16 -> [ebp-128]
#   t17 -> [ebp-136]
#   t18 -> [ebp-144]
#   t19 -> [ebp-152]
#   t20 -> [ebp-160]
F_ordenarBurbuja:
    push ebp
    mov ebp, esp
    sub esp, 160
    # recibe $arr@ordenarBurbuja
    # el argumento ya está en [ebp+8]
    # t7 = length $arr@ordenarBurbuja
    sub esp, 4
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_longitud
    add esp, 4
    mov dword ptr [ebp-8], eax
    # $n@ordenarBurbuja = t7
    mov eax, dword ptr [ebp-8]
    mov dword ptr [ebp-16], eax
    # $temp@ordenarBurbuja = 0
    mov eax, 0
    mov dword ptr [ebp-24], eax
    # t8 = $n@ordenarBurbuja - 1
    mov eax, dword ptr [ebp-16]
    sub eax, 1
    mov dword ptr [ebp-32], eax
    # $limiteI@ordenarBurbuja = t8
    mov eax, dword ptr [ebp-32]
    mov dword ptr [ebp-40], eax
    # $i@ordenarBurbuja = 0
    mov eax, 0
    mov dword ptr [ebp-48], eax
L1:
    # t9 = $i@ordenarBurbuja <= $limiteI@ordenarBurbuja
    mov eax, dword ptr [ebp-48]
    cmp eax, dword ptr [ebp-40]
    setle al
    movzx eax, al
    mov dword ptr [ebp-56], eax
    # ifFalse t9 goto L3
    cmp dword ptr [ebp-56], 0
    je L3
    # t10 = $n@ordenarBurbuja - $i@ordenarBurbuja
    mov eax, dword ptr [ebp-16]
    sub eax, dword ptr [ebp-48]
    mov dword ptr [ebp-64], eax
    # t11 = t10 - 2
    mov eax, dword ptr [ebp-64]
    sub eax, 2
    mov dword ptr [ebp-72], eax
    # $limiteJ@ordenarBurbuja = t11
    mov eax, dword ptr [ebp-72]
    mov dword ptr [ebp-80], eax
    # $j@ordenarBurbuja = 0
    mov eax, 0
    mov dword ptr [ebp-88], eax
L4:
    # t12 = $j@ordenarBurbuja <= $limiteJ@ordenarBurbuja
    mov eax, dword ptr [ebp-88]
    cmp eax, dword ptr [ebp-80]
    setle al
    movzx eax, al
    mov dword ptr [ebp-96], eax
    # ifFalse t12 goto L6
    cmp dword ptr [ebp-96], 0
    je L6
    # t13 = $arr@ordenarBurbuja[$j@ordenarBurbuja]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-88]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-104], eax
    # t14 = $j@ordenarBurbuja + 1
    mov eax, dword ptr [ebp-88]
    add eax, 1
    mov dword ptr [ebp-112], eax
    # t15 = $arr@ordenarBurbuja[t14]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-112]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-120], eax
    # t16 = t13 > t15
    mov eax, dword ptr [ebp-104]
    cmp eax, dword ptr [ebp-120]
    setg al
    movzx eax, al
    mov dword ptr [ebp-128], eax
    # ifFalse t16 goto L7
    cmp dword ptr [ebp-128], 0
    je L7
    # t17 = $arr@ordenarBurbuja[$j@ordenarBurbuja]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-88]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-136], eax
    # $temp@ordenarBurbuja = t17
    mov eax, dword ptr [ebp-136]
    mov dword ptr [ebp-24], eax
    # t18 = $j@ordenarBurbuja + 1
    mov eax, dword ptr [ebp-88]
    add eax, 1
    mov dword ptr [ebp-144], eax
    # t19 = $arr@ordenarBurbuja[t18]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-144]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-152], eax
    # $arr@ordenarBurbuja[$j@ordenarBurbuja] = t19
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-88]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, dword ptr [ebp-152]
    mov dword ptr [eax], ecx
    # t20 = $j@ordenarBurbuja + 1
    mov eax, dword ptr [ebp-88]
    add eax, 1
    mov dword ptr [ebp-160], eax
    # $arr@ordenarBurbuja[t20] = $temp@ordenarBurbuja
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-160]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, dword ptr [ebp-24]
    mov dword ptr [eax], ecx
L7:
L5:
    # $j@ordenarBurbuja = $j@ordenarBurbuja + 1
    mov eax, dword ptr [ebp-88]
    add eax, 1
    mov dword ptr [ebp-88], eax
    # goto L4
    jmp L4
L6:
L2:
    # $i@ordenarBurbuja = $i@ordenarBurbuja + 1
    mov eax, dword ptr [ebp-48]
    add eax, 1
    mov dword ptr [ebp-48], eax
    # goto L1
    jmp L1
L3:
    # return $arr@ordenarBurbuja
    mov eax, dword ptr [ebp+8]
    mov esp, ebp
    pop ebp
    ret
    # endfunc ordenarBurbuja

# ---- funcion ordenarInsercion ----
#   $arr@ordenarInsercion -> [ebp+8]
#   t21 -> [ebp-8]
#   $n@ordenarInsercion -> [ebp-16]
#   $clave@ordenarInsercion -> [ebp-24]
#   $j@ordenarInsercion -> [ebp-32]
#   t22 -> [ebp-40]
#   $limite@ordenarInsercion -> [ebp-48]
#   $i@ordenarInsercion -> [ebp-56]
#   t23 -> [ebp-64]
#   t24 -> [ebp-72]
#   t25 -> [ebp-80]
#   t26 -> [ebp-88]
#   t27 -> [ebp-96]
#   t28 -> [ebp-104]
#   t29 -> [ebp-112]
#   t30 -> [ebp-120]
#   t31 -> [ebp-128]
#   t32 -> [ebp-136]
F_ordenarInsercion:
    push ebp
    mov ebp, esp
    sub esp, 136
    # recibe $arr@ordenarInsercion
    # el argumento ya está en [ebp+8]
    # t21 = length $arr@ordenarInsercion
    sub esp, 4
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_longitud
    add esp, 4
    mov dword ptr [ebp-8], eax
    # $n@ordenarInsercion = t21
    mov eax, dword ptr [ebp-8]
    mov dword ptr [ebp-16], eax
    # $clave@ordenarInsercion = 0
    mov eax, 0
    mov dword ptr [ebp-24], eax
    # $j@ordenarInsercion = 0
    mov eax, 0
    mov dword ptr [ebp-32], eax
    # t22 = $n@ordenarInsercion - 1
    mov eax, dword ptr [ebp-16]
    sub eax, 1
    mov dword ptr [ebp-40], eax
    # $limite@ordenarInsercion = t22
    mov eax, dword ptr [ebp-40]
    mov dword ptr [ebp-48], eax
    # $i@ordenarInsercion = 1
    mov eax, 1
    mov dword ptr [ebp-56], eax
L8:
    # t23 = $i@ordenarInsercion <= $limite@ordenarInsercion
    mov eax, dword ptr [ebp-56]
    cmp eax, dword ptr [ebp-48]
    setle al
    movzx eax, al
    mov dword ptr [ebp-64], eax
    # ifFalse t23 goto L10
    cmp dword ptr [ebp-64], 0
    je L10
    # t24 = $arr@ordenarInsercion[$i@ordenarInsercion]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-56]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-72], eax
    # $clave@ordenarInsercion = t24
    mov eax, dword ptr [ebp-72]
    mov dword ptr [ebp-24], eax
    # t25 = $i@ordenarInsercion - 1
    mov eax, dword ptr [ebp-56]
    sub eax, 1
    mov dword ptr [ebp-80], eax
    # $j@ordenarInsercion = t25
    mov eax, dword ptr [ebp-80]
    mov dword ptr [ebp-32], eax
L11:
    # t26 = $j@ordenarInsercion >= 0
    mov eax, dword ptr [ebp-32]
    cmp eax, 0
    setge al
    movzx eax, al
    mov dword ptr [ebp-88], eax
    # ifFalse t26 goto L12
    cmp dword ptr [ebp-88], 0
    je L12
    # t27 = $arr@ordenarInsercion[$j@ordenarInsercion]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-32]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-96], eax
    # t28 = t27 > $clave@ordenarInsercion
    mov eax, dword ptr [ebp-96]
    cmp eax, dword ptr [ebp-24]
    setg al
    movzx eax, al
    mov dword ptr [ebp-104], eax
    # ifFalse t28 goto L14
    cmp dword ptr [ebp-104], 0
    je L14
    # t29 = $j@ordenarInsercion + 1
    mov eax, dword ptr [ebp-32]
    add eax, 1
    mov dword ptr [ebp-112], eax
    # t30 = $arr@ordenarInsercion[$j@ordenarInsercion]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-32]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-120], eax
    # $arr@ordenarInsercion[t29] = t30
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-112]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, dword ptr [ebp-120]
    mov dword ptr [eax], ecx
    # t31 = $j@ordenarInsercion - 1
    mov eax, dword ptr [ebp-32]
    sub eax, 1
    mov dword ptr [ebp-128], eax
    # $j@ordenarInsercion = t31
    mov eax, dword ptr [ebp-128]
    mov dword ptr [ebp-32], eax
    # goto L13
    jmp L13
L14:
    # goto L12
    jmp L12
L13:
    # goto L11
    jmp L11
L12:
    # t32 = $j@ordenarInsercion + 1
    mov eax, dword ptr [ebp-32]
    add eax, 1
    mov dword ptr [ebp-136], eax
    # $arr@ordenarInsercion[t32] = $clave@ordenarInsercion
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-136]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, dword ptr [ebp-24]
    mov dword ptr [eax], ecx
L9:
    # $i@ordenarInsercion = $i@ordenarInsercion + 1
    mov eax, dword ptr [ebp-56]
    add eax, 1
    mov dword ptr [ebp-56], eax
    # goto L8
    jmp L8
L10:
    # return $arr@ordenarInsercion
    mov eax, dword ptr [ebp+8]
    mov esp, ebp
    pop ebp
    ret
    # endfunc ordenarInsercion

# ---- funcion ordenarSeleccion ----
#   $arr@ordenarSeleccion -> [ebp+8]
#   t33 -> [ebp-8]
#   $n@ordenarSeleccion -> [ebp-16]
#   $min_idx@ordenarSeleccion -> [ebp-24]
#   $temp@ordenarSeleccion -> [ebp-32]
#   t34 -> [ebp-40]
#   $limiteI@ordenarSeleccion -> [ebp-48]
#   t35 -> [ebp-56]
#   $limiteJ@ordenarSeleccion -> [ebp-64]
#   $i@ordenarSeleccion -> [ebp-72]
#   t36 -> [ebp-80]
#   t37 -> [ebp-88]
#   $inicioJ@ordenarSeleccion -> [ebp-96]
#   $j@ordenarSeleccion -> [ebp-104]
#   t38 -> [ebp-112]
#   t39 -> [ebp-120]
#   t40 -> [ebp-128]
#   t41 -> [ebp-136]
#   t42 -> [ebp-144]
#   t43 -> [ebp-152]
F_ordenarSeleccion:
    push ebp
    mov ebp, esp
    sub esp, 152
    # recibe $arr@ordenarSeleccion
    # el argumento ya está en [ebp+8]
    # t33 = length $arr@ordenarSeleccion
    sub esp, 4
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    call _leaf_arreglo_longitud
    add esp, 4
    mov dword ptr [ebp-8], eax
    # $n@ordenarSeleccion = t33
    mov eax, dword ptr [ebp-8]
    mov dword ptr [ebp-16], eax
    # $min_idx@ordenarSeleccion = 0
    mov eax, 0
    mov dword ptr [ebp-24], eax
    # $temp@ordenarSeleccion = 0
    mov eax, 0
    mov dword ptr [ebp-32], eax
    # t34 = $n@ordenarSeleccion - 2
    mov eax, dword ptr [ebp-16]
    sub eax, 2
    mov dword ptr [ebp-40], eax
    # $limiteI@ordenarSeleccion = t34
    mov eax, dword ptr [ebp-40]
    mov dword ptr [ebp-48], eax
    # t35 = $n@ordenarSeleccion - 1
    mov eax, dword ptr [ebp-16]
    sub eax, 1
    mov dword ptr [ebp-56], eax
    # $limiteJ@ordenarSeleccion = t35
    mov eax, dword ptr [ebp-56]
    mov dword ptr [ebp-64], eax
    # $i@ordenarSeleccion = 0
    mov eax, 0
    mov dword ptr [ebp-72], eax
L15:
    # t36 = $i@ordenarSeleccion <= $limiteI@ordenarSeleccion
    mov eax, dword ptr [ebp-72]
    cmp eax, dword ptr [ebp-48]
    setle al
    movzx eax, al
    mov dword ptr [ebp-80], eax
    # ifFalse t36 goto L17
    cmp dword ptr [ebp-80], 0
    je L17
    # $min_idx@ordenarSeleccion = $i@ordenarSeleccion
    mov eax, dword ptr [ebp-72]
    mov dword ptr [ebp-24], eax
    # t37 = $i@ordenarSeleccion + 1
    mov eax, dword ptr [ebp-72]
    add eax, 1
    mov dword ptr [ebp-88], eax
    # $inicioJ@ordenarSeleccion = t37
    mov eax, dword ptr [ebp-88]
    mov dword ptr [ebp-96], eax
    # $j@ordenarSeleccion = $inicioJ@ordenarSeleccion
    mov eax, dword ptr [ebp-96]
    mov dword ptr [ebp-104], eax
L18:
    # t38 = $j@ordenarSeleccion <= $limiteJ@ordenarSeleccion
    mov eax, dword ptr [ebp-104]
    cmp eax, dword ptr [ebp-64]
    setle al
    movzx eax, al
    mov dword ptr [ebp-112], eax
    # ifFalse t38 goto L20
    cmp dword ptr [ebp-112], 0
    je L20
    # t39 = $arr@ordenarSeleccion[$j@ordenarSeleccion]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-104]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-120], eax
    # t40 = $arr@ordenarSeleccion[$min_idx@ordenarSeleccion]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-24]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-128], eax
    # t41 = t39 < t40
    mov eax, dword ptr [ebp-120]
    cmp eax, dword ptr [ebp-128]
    setl al
    movzx eax, al
    mov dword ptr [ebp-136], eax
    # ifFalse t41 goto L21
    cmp dword ptr [ebp-136], 0
    je L21
    # $min_idx@ordenarSeleccion = $j@ordenarSeleccion
    mov eax, dword ptr [ebp-104]
    mov dword ptr [ebp-24], eax
L21:
L19:
    # $j@ordenarSeleccion = $j@ordenarSeleccion + 1
    mov eax, dword ptr [ebp-104]
    add eax, 1
    mov dword ptr [ebp-104], eax
    # goto L18
    jmp L18
L20:
    # t42 = $arr@ordenarSeleccion[$min_idx@ordenarSeleccion]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-24]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-144], eax
    # $temp@ordenarSeleccion = t42
    mov eax, dword ptr [ebp-144]
    mov dword ptr [ebp-32], eax
    # t43 = $arr@ordenarSeleccion[$i@ordenarSeleccion]
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-72]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov eax, dword ptr [eax]
    mov dword ptr [ebp-152], eax
    # $arr@ordenarSeleccion[$min_idx@ordenarSeleccion] = t43
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-24]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, dword ptr [ebp-152]
    mov dword ptr [eax], ecx
    # $arr@ordenarSeleccion[$i@ordenarSeleccion] = $temp@ordenarSeleccion
    sub esp, 8
    mov eax, dword ptr [ebp+8]
    mov dword ptr [esp+0], eax
    mov eax, dword ptr [ebp-72]
    mov dword ptr [esp+4], eax
    call _leaf_arreglo_celda
    add esp, 8
    mov ecx, dword ptr [ebp-32]
    mov dword ptr [eax], ecx
L16:
    # $i@ordenarSeleccion = $i@ordenarSeleccion + 1
    mov eax, dword ptr [ebp-72]
    add eax, 1
    mov dword ptr [ebp-72], eax
    # goto L15
    jmp L15
L17:
    # return $arr@ordenarSeleccion
    mov eax, dword ptr [ebp+8]
    mov esp, ebp
    pop ebp
    ret
    # endfunc ordenarSeleccion
