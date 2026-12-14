; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'reversedig' al enlazador para que main.c pueda llamarla.
global reversedig ; Hace visible la etiqueta reversedig fuera de este objeto ELF.

; Bloque de prólogo e inicialización: configura System V i386, salva registros no volátiles y prepara punteros.
reversedig: ; Punto de entrada de la función reversedig.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero izquierdo.
    push edi ; Guarda edi en la pila porque se usará como puntero derecho.

    mov esi, [ebp + 8] ; Carga en esi el puntero inicial a la cadena s (primer argumento, en [ebp + 8]).
    mov edi, esi ; Inicializa edi en el inicio de s antes de avanzar hasta el final de la cadena.

; Bloque de localización del final: avanza edi hasta el terminador nulo '\0'.
find_end: ; Etiqueta para situar edi en el byte '\0' de s.
    cmp byte [edi], 0 ; Comprueba si el byte apuntado por edi es el terminador nulo '\0'.
    je prepare_swap ; Si llegó a '\0', salta a preparar el intercambio de dígitos desde ambos extremos.
    inc edi ; Avanza edi al siguiente carácter de la cadena.
    jmp find_end ; Continúa hasta encontrar '\0'.

prepare_swap: ; Etiqueta previa al bucle de dos punteros.
    dec edi ; Retrocede edi un byte para apuntar al último carácter real de s (o a s-1 si la cadena está vacía).

; Bloque principal de intercambio: busca un dígito desde la izquierda (esi) y otro desde la derecha (edi) y los intercambia.
swap_loop: ; Etiqueta principal del algoritmo de dos punteros convergiendo hacia el centro.
    cmp esi, edi ; Comprueba si los punteros izquierdo (esi) y derecho (edi) ya se cruzaron o encontraron.
    jae done ; Si esi >= edi, ya no quedan pares de dígitos por intercambiar: salta a 'done'.

    mov al, [esi] ; Lee el carácter apuntado por el puntero izquierdo esi.
    cmp al, '0' ; Compara el carácter izquierdo con el ASCII de '0'.
    jb inc_left ; Si al < '0', no es dígito decimal: avanza esi a la derecha.
    cmp al, '9' ; Compara el carácter izquierdo con el ASCII de '9'.
    ja inc_left ; Si al > '9', no es dígito decimal: avanza esi a la derecha.

    mov bl, [edi] ; Lee el carácter apuntado por el puntero derecho edi.
    cmp bl, '0' ; Compara el carácter derecho con el ASCII de '0'.
    jb dec_right ; Si bl < '0', no es dígito decimal: retrocede edi a la izquierda.
    cmp bl, '9' ; Compara el carácter derecho con el ASCII de '9'.
    ja dec_right ; Si bl > '9', no es dígito decimal: retrocede edi a la izquierda.

    mov [esi], bl ; Escribe el dígito derecho (bl) en la posición del dígito izquierdo (esi).
    mov [edi], al ; Escribe el dígito izquierdo (al) en la posición del dígito derecho (edi).

    inc esi ; Avanza el puntero izquierdo hacia el centro.
    dec edi ; Retrocede el puntero derecho hacia el centro.
    jmp swap_loop ; Continúa buscando el siguiente par de dígitos.

inc_left: ; Etiqueta para avanzar esi cuando [esi] no es dígito.
    inc esi ; Mueve esi un carácter hacia la derecha.
    jmp swap_loop ; Reanuda el bucle de intercambio.

dec_right: ; Etiqueta para retroceder edi cuando [edi] no es dígito.
    dec edi ; Mueve edi un carácter hacia la izquierda.
    jmp swap_loop ; Reanuda el bucle de intercambio.

; Bloque de epílogo: coloca el puntero original s en eax, restaura registros no volátiles y devuelve el control a C.
done: ; Etiqueta de salida de la función.
    mov eax, [ebp + 8] ; Coloca en eax el puntero original s como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.