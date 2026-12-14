; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'leavelongestnum' al enlazador para que main.c pueda llamarla.
global leavelongestnum ; Hace visible la etiqueta leavelongestnum fuera de este objeto ELF.

; Bloque de prólogo y preparación de marcos: configura System V i386, salva registros no volátiles y reserva variables locales en pila.
leavelongestnum: ; Punto de entrada de la función leavelongestnum.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope actual de la pila para acceder a argumentos y variables locales.
    sub esp, 16 ; Reserva 16 bytes en la pila para variables locales: [ebp-4]=best_start, [ebp-8]=best_len, [ebp-12]=curr_start, [ebp-16]=curr_len.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de recorrido/lectura.
    push edi ; Guarda edi en la pila porque se usará como puntero de escritura.

    mov esi, [ebp + 8] ; Carga en esi el puntero inicial a la cadena s (primer argumento, en [ebp + 8]).
    mov dword [ebp - 4], 0 ; Inicializa best_start a 0 (puntero al inicio de la mejor secuencia de dígitos hallada).
    mov dword [ebp - 8], 0 ; Inicializa best_len a 0 (longitud de la secuencia más larga encontrada hasta ahora).
    mov dword [ebp - 12], 0 ; Inicializa curr_start a 0 (puntero al inicio de la secuencia de dígitos actual).
    mov dword [ebp - 16], 0 ; Inicializa curr_len a 0 (longitud de la secuencia de dígitos actual).

; Bloque de búsqueda de la secuencia más larga: recorre s hasta '\0' midiendo secuencias contiguas de dígitos '0'..'9'.
scan_loop: ; Etiqueta de inicio de cada iteración del recorrido.
    mov al, [esi] ; Lee el byte actual apuntado por esi hacia al.
    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz check_end_seq ; Si llegó al terminador nulo, salta a evaluar la última secuencia activa antes de salir.

    cmp al, '0' ; Compara el carácter actual con el ASCII de '0'.
    jb not_digit ; Si al < '0', no es un dígito decimal: salta a cerrar la secuencia actual si existía.
    cmp al, '9' ; Compara el carácter actual con el ASCII de '9'.
    ja not_digit ; Si al > '9', no es un dígito decimal: salta a cerrar la secuencia actual si existía.

    mov ecx, [ebp - 16] ; Carga en ecx la longitud acumulada de la secuencia de dígitos actual.
    test ecx, ecx ; Comprueba si ya estábamos dentro de una secuencia de dígitos (curr_len > 0).
    jnz extend_seq ; Si curr_len != 0, ya tenemos curr_start fijado: salta a incrementar curr_len.

    mov [ebp - 12], esi ; Guarda esi como inicio de la nueva secuencia de dígitos (curr_start = esi).
    mov dword [ebp - 16], 1 ; Establece la longitud inicial de la nueva secuencia en 1 (curr_len = 1).
    inc esi ; Avanza esi al siguiente carácter de la cadena.
    jmp scan_loop ; Continúa el recorrido.

extend_seq: ; Etiqueta para continuar una secuencia de dígitos ya iniciada.
    inc ecx ; Incrementa en 1 la longitud de la secuencia actual.
    mov [ebp - 16], ecx ; Guarda la nueva longitud actual en [ebp - 16].
    inc esi ; Avanza esi al siguiente carácter de la cadena.
    jmp scan_loop ; Continúa el recorrido.

; Bloque de cierre de secuencia al encontrar un no-dígito: compara la secuencia terminada con la mejor registrada.
not_digit: ; Etiqueta ejecutada cuando el carácter actual no está en '0'..'9'.
    mov ecx, [ebp - 16] ; Carga la longitud de la secuencia de dígitos que acaba de terminar.
    test ecx, ecx ; Comprueba si había una secuencia activa (curr_len > 0).
    jz advance_non_digit ; Si curr_len == 0, no había secuencia previa que evaluar.

    cmp ecx, [ebp - 8] ; Compara curr_len (ecx) con best_len ([ebp - 8]).
    jbe reset_curr ; Si curr_len <= best_len, no supera el máximo actual (conserva la primera en caso de empate).

    mov [ebp - 8], ecx ; Actualiza best_len con la nueva longitud máxima (best_len = curr_len).
    mov eax, [ebp - 12] ; Lee curr_start desde la pila.
    mov [ebp - 4], eax ; Actualiza best_start con el inicio de esta nueva secuencia más larga.

reset_curr: ; Etiqueta para reiniciar los contadores de la secuencia actual.
    mov dword [ebp - 16], 0 ; Reinicia curr_len a 0.
    mov dword [ebp - 12], 0 ; Reinicia curr_start a 0.

advance_non_digit: ; Etiqueta para avanzar sobre el carácter no numérico.
    inc esi ; Avanza esi al siguiente carácter.
    jmp scan_loop ; Continúa el recorrido.

; Bloque de cierre de última secuencia: evalúa si una secuencia que llega hasta '\0' supera a best_len.
check_end_seq: ; Etiqueta alcanzada cuando [esi] == 0.
    mov ecx, [ebp - 16] ; Carga curr_len por si la cadena terminó justo tras una secuencia de dígitos.
    test ecx, ecx ; Comprueba si había una secuencia activa al final de s.
    jz copy_best ; Si curr_len == 0, salta directamente a copiar la mejor secuencia encontrada.

    cmp ecx, [ebp - 8] ; Compara curr_len con best_len.
    jbe copy_best ; Si curr_len <= best_len, conserva la mejor secuencia anterior.

    mov [ebp - 8], ecx ; Actualiza best_len con curr_len.
    mov eax, [ebp - 12] ; Lee curr_start.
    mov [ebp - 4], eax ; Actualiza best_start con curr_start.

; Bloque de compactación final: copia solo la secuencia ganadora al inicio de s y añade el terminador nulo '\0'.
copy_best: ; Etiqueta de copia de la secuencia más larga hacia el búfer s.
    mov edi, [ebp + 8] ; Inicializa edi en el inicio de s para escribir el resultado final in-place.
    mov ecx, [ebp - 8] ; Carga en ecx best_len (cuántos dígitos copiar).
    test ecx, ecx ; Comprueba si se encontró algún dígito en toda la cadena (best_len == 0).
    jz finish_null ; Si best_len == 0, no hay dígitos que copiar: salta a escribir '\0' en [edi].

    mov esi, [ebp - 4] ; Carga en esi best_start (puntero al primer dígito de la secuencia más larga).

copy_loop: ; Etiqueta del bucle de copia de los dígitos ganadores.
    mov al, [esi] ; Lee un dígito de la secuencia más larga.
    mov [edi], al ; Escribe el dígito en la posición actual de escritura edi.
    inc esi ; Avanza al siguiente dígito de la secuencia ganadora.
    inc edi ; Avanza el puntero de escritura edi.
    dec ecx ; Decrementa el contador de dígitos restantes por copiar.
    jnz copy_loop ; Repite mientras queden dígitos por copiar (ecx != 0).

; Bloque de terminación y epílogo: añade '\0', coloca s en eax, restaura registros y devuelve el control a C.
finish_null: ; Etiqueta de cierre de la cadena resultante.
    mov byte [edi], 0 ; Escribe el terminador nulo '\0' al final de la secuencia copiada.
    mov eax, [ebp + 8] ; Coloca el puntero original s en eax como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Libera las variables locales restaurando esp a ebp.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.