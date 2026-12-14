; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'reverselet' al enlazador para que main.c pueda llamarla.
global reverselet ; Hace visible la etiqueta reverselet fuera de este objeto ELF.

; Bloque de prólogo e inicialización: configura System V i386, salva registros no volátiles y prepara punteros.
reverselet: ; Punto de entrada de la función reverselet.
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
    je prepare_swap ; Si llegó a '\0', salta a preparar el intercambio de letras desde ambos extremos.
    inc edi ; Avanza edi al siguiente carácter de la cadena.
    jmp find_end ; Continúa hasta encontrar '\0'.

prepare_swap: ; Etiqueta previa al bucle de dos punteros.
    dec edi ; Retrocede edi un byte para apuntar al último carácter real de s (o a s-1 si la cadena está vacía).

; Bloque principal de intercambio: busca una letra desde la izquierda (esi) y otra desde la derecha (edi) y las intercambia.
swap_loop: ; Etiqueta principal del algoritmo de dos punteros convergiendo hacia el centro.
    cmp esi, edi ; Comprueba si los punteros izquierdo (esi) y derecho (edi) ya se cruzaron o encontraron.
    jae done ; Si esi >= edi, ya no quedan pares de letras por intercambiar: salta a 'done'.

    mov al, [esi] ; Lee el carácter apuntado por el puntero izquierdo esi.
    call is_alpha_al ; Comprueba si al es letra ('A'..'Z' o 'a'..'z'): ZF=1 si es letra, ZF=0 si no lo es.
    jnz inc_left ; Si no es letra, avanza esi hacia la derecha.

    mov bl, [edi] ; Lee el carácter apuntado por el puntero derecho edi.
    xchg al, bl ; Intercambia temporalmente al y bl para reutilizar is_alpha_al sobre el carácter de [edi].
    call is_alpha_al ; Comprueba si el carácter de [edi] (ahora en al) es letra: ZF=1 si es letra, ZF=0 si no lo es.
    xchg al, bl ; Restaura al = [esi] y bl = [edi] sin alterar los indicadores de estado (flags).
    jnz dec_right ; Si [edi] no es letra, retrocede edi hacia la izquierda.

    mov [esi], bl ; Escribe la letra derecha (bl) en la posición de la letra izquierda (esi).
    mov [edi], al ; Escribe la letra izquierda (al) en la posición de la letra derecha (edi).

    inc esi ; Avanza el puntero izquierdo hacia el centro.
    dec edi ; Retrocede el puntero derecho hacia el centro.
    jmp swap_loop ; Continúa buscando el siguiente par de letras.

inc_left: ; Etiqueta para avanzar esi cuando [esi] no es letra.
    inc esi ; Mueve esi un carácter hacia la derecha.
    jmp swap_loop ; Reanuda el bucle de intercambio.

dec_right: ; Etiqueta para retroceder edi cuando [edi] no es letra.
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

; Bloque auxiliar interno: activa ZF=1 (cmp cl, cl) si al está en 'A'..'Z' o 'a'..'z'; deja ZF=0 en caso contrario.
is_alpha_al: ; Procedimiento interno que no modifica al ni bl.
    cmp al, 'A' ; Compara al con el ASCII de 'A'.
    jb not_alpha ; Si al < 'A', no es letra.
    cmp al, 'Z' ; Compara al con el ASCII de 'Z'.
    jbe is_alpha ; Si 'A' <= al <= 'Z', es letra mayúscula.

    cmp al, 'a' ; Compara al con el ASCII de 'a'.
    jb not_alpha ; Si al < 'a', no es letra.
    cmp al, 'z' ; Compara al con el ASCII de 'z'.
    jbe is_alpha ; Si 'a' <= al <= 'z', es letra minúscula.

not_alpha: ; Etiqueta cuando al no es letra.
    cmp al, 0 ; Asegura ZF=0 (al no es 0 cuando se llama con un carácter de la cadena; forzamos ZF=0 con test).
    or al, al ; Como los caracteres de la cadena son distintos de 0, limpia ZF (ZF=0).
    ret ; Regresa al llamador con ZF=0.

is_alpha: ; Etiqueta cuando al es letra ('A'..'Z' o 'a'..'z').
    xor ecx, ecx ; Pone ecx a 0 y activa ZF=1 para indicar que al sí es letra.
    ret ; Regresa al llamador con ZF=1.