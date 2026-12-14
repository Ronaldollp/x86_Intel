; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'removerng' al enlazador para que main.c pueda llamarla.
global removerng ; Hace visible la etiqueta removerng fuera de este objeto ELF.

; Bloque de prólogo y carga de argumentos: configura el marco de pila System V i386, salva registros no volátiles y lee s, a y b.
removerng: ; Punto de entrada de la función removerng.
    push ebp ; Guarda ebp previo porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope actual de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de lectura.
    push edi ; Guarda edi en la pila porque se usará como puntero de escritura.

    mov esi, [ebp + 8] ; Carga en esi el puntero a la cadena s (primer argumento, en [ebp + 8]).
    mov edi, esi ; Inicializa edi en el inicio de s para compactar la cadena in-place sobre el mismo búfer.
    mov dl, [ebp + 12] ; Carga en dl el carácter a (límite inferior, en [ebp + 12]).
    mov dh, [ebp + 16] ; Carga en dh el carácter b (límite superior, en [ebp + 16]).

; Bloque principal de filtrado: recorre s hasta '\0' y conserva solo los caracteres fuera del rango [a, b].
loop_start: ; Etiqueta de inicio de cada iteración del bucle.
    mov al, [esi] ; Lee el byte actual apuntado por esi hacia al.
    inc esi ; Avanza el puntero de lectura esi al siguiente carácter.

    test al, al ; Comprueba si al == 0 (fin de cadena '\0') mediante AND bit a bit sin modificar al.
    jz done ; Salta a 'done' si al es 0, terminando el recorrido de la cadena.

    cmp al, dl ; Compara el carácter actual (al) con el límite inferior (dl).
    jb keep_char ; Salta a 'keep_char' si al < dl (sin signo), conservando caracteres previos al rango.
    cmp al, dh ; Compara el carácter actual (al) con el límite superior (dh).
    ja keep_char ; Salta a 'keep_char' si al > dh (sin signo), conservando caracteres posteriores al rango.

    jmp loop_start ; Si a <= al <= b, omite el carácter (no copia ni avanza edi) y continúa con el siguiente.

; Bloque de conservación: escribe en [edi] los caracteres que quedan fuera de [a, b].
keep_char: ; Etiqueta para caracteres válidos que deben mantenerse.
    mov [edi], al ; Escribe el carácter conservado en la posición actual de escritura edi.
    inc edi ; Avanza el puntero de escritura edi para el siguiente carácter válido.
    jmp loop_start ; Vuelve al inicio del bucle para leer el próximo byte.

; Bloque de finalización y epílogo: añade '\0' al final, coloca s en eax, restaura registros y retorna a C.
done: ; Etiqueta de salida de la función.
    mov byte [edi], 0 ; Escribe el terminador nulo '\0' para cerrar la cadena compactada.
    mov eax, [ebp + 8] ; Coloca el puntero original s en eax como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.