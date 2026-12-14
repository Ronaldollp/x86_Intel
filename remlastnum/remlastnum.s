; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'remlastnum' al enlazador para que main.c pueda llamarla.
global remlastnum ; Hace visible la etiqueta remlastnum fuera de este objeto ELF.

; Bloque de prólogo e inicialización: configura el marco System V i386, salva registros no volátiles y prepara punteros.
remlastnum: ; Punto de entrada de la función remlastnum.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de recorrido/lectura.
    push edi ; Guarda edi en la pila porque se usará como puntero de escritura.

    mov esi, [ebp + 8] ; Carga en esi el puntero inicial a la cadena s (primer argumento, en [ebp + 8]).
    xor ebx, ebx ; Inicializa ebx en 0: guardará el puntero al primer dígito de la última secuencia encontrada (0 si no hubo).
    xor edx, edx ; Inicializa edx en 0: guardará el puntero al byte inmediatamente posterior al último dígito de esa secuencia.

; Bloque de búsqueda de la última secuencia de dígitos: recorre s hasta '\0' recordando inicio y fin de cada racha numérica.
scan_loop: ; Etiqueta de inicio de cada iteración del recorrido.
    mov al, [esi] ; Lee el byte actual apuntado por esi hacia al.
    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz remove_last_seq ; Si llegó al terminador nulo, salta a eliminar la última secuencia registrada.

    cmp al, '0' ; Compara el carácter actual con el código ASCII de '0'.
    jb scan_next ; Si al < '0', no es dígito decimal y continúa el recorrido.
    cmp al, '9' ; Compara el carácter actual con el código ASCII de '9'.
    ja scan_next ; Si al > '9', no es dígito decimal y continúa el recorrido.

    mov ebx, esi ; Marca ebx con el inicio de la secuencia de dígitos actual (al entrar en la racha, esi apunta a su primer dígito).

digit_run: ; Etiqueta para avanzar hasta el final de la racha contigua de dígitos actual.
    inc esi ; Avanza esi al siguiente carácter de la cadena.
    mov al, [esi] ; Lee el siguiente byte para comprobar si sigue siendo dígito.
    test al, al ; Comprueba si se alcanzó el terminador nulo '\0'.
    jz end_run_at_null ; Si llegó a '\0', la secuencia termina exactamente aquí.

    cmp al, '0' ; Compara el carácter actual con '0'.
    jb end_run ; Si al < '0', aquí termina la racha de dígitos actual.
    cmp al, '9' ; Compara el carácter actual con '9'.
    ja end_run ; Si al > '9', aquí termina la racha de dígitos actual.
    jmp digit_run ; Si sigue siendo un dígito ('0'..'9'), continúa dentro de la misma racha.

end_run: ; Etiqueta cuando la racha de dígitos termina antes de '\0'.
    mov edx, esi ; Guarda en edx la dirección del primer carácter tras la racha actual (donde empieza la cola a conservar).
    inc esi ; Avanza esi más allá del carácter no numérico ya inspeccionado.
    jmp scan_loop ; Continúa escaneando el resto de la cadena por si aparece otra secuencia más adelante.

end_run_at_null: ; Etiqueta cuando la racha de dígitos llega hasta el final de la cadena ('\0').
    mov edx, esi ; Guarda en edx la dirección del terminador nulo '\0'.
    jmp remove_last_seq ; Como ya estamos al final de la cadena, pasa directamente a eliminar esta última secuencia.

; Bloque de compactación: si se encontró alguna secuencia (ebx != 0), desplaza el resto desde edx hacia ebx.
remove_last_seq: ; Etiqueta que elimina la última secuencia de dígitos hallada.
    test ebx, ebx ; Comprueba si se encontró al menos una secuencia de dígitos (ebx != 0).
    jz done ; Si ebx == 0, no había dígitos en s: salta directamente a retornar s sin cambios.

    mov edi, ebx ; Inicializa edi (puntero de escritura) en el primer carácter de la última secuencia de dígitos.
    mov esi, edx ; Inicializa esi (puntero de lectura) en el primer carácter posterior a esa secuencia (incluyendo '\0' si era al final).

copy_tail: ; Etiqueta del bucle que copia la parte posterior de la cadena sobre la zona eliminada.
    mov al, [esi] ; Lee el siguiente byte de la cola restante (o el '\0' final).
    mov [edi], al ; Escribe el byte en la posición actual de edi, sobrescribiendo los dígitos eliminados.
    inc esi ; Avanza el puntero de lectura esi.
    inc edi ; Avanza el puntero de escritura edi.
    test al, al ; Comprueba si el byte copiado era el terminador nulo '\0'.
    jnz copy_tail ; Si aún no se copió '\0', continúa copiando el resto de la cadena.

; Bloque de epílogo: coloca el puntero original s en eax, restaura registros no volátiles y devuelve el control a C.
done: ; Etiqueta de salida de la función.
    mov eax, [ebp + 8] ; Coloca en eax el puntero original s como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.

scan_next: ; Etiqueta auxiliar para avanzar esi cuando el byte actual no es dígito.
    inc esi ; Avanza esi al siguiente carácter.
    jmp scan_loop ; Vuelve al bucle principal de escaneo.