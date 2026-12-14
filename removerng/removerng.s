// Bloque de sección de código: agrupa las instrucciones ejecutables del programa en el segmento .text.
section .text // Declara la sección .text donde residen las instrucciones de máquina de la función removerng.

// Bloque de exportación de símbolo: hace visible la etiqueta 'removerng' al enlazador para que main.c pueda llamarla.
global removerng // Expone el nombre 'removerng' como símbolo global en el formato objeto ELF de 32 bits.

// Bloque de prólogo y carga de parámetros: establece el marco de pila conforme a la convención System V i386, salva registros no volátiles y lee los argumentos pasados por pila.
removerng: // Etiqueta de entrada de la función llamada desde C.
    push ebp // Guarda el valor anterior de ebp en la pila porque ebp es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp // Fija el puntero base del marco actual (ebp) en el tope actual de la pila (esp) para acceder a argumentos con desplazamientos fijos.
    push ebx // Guarda ebx en la pila porque System V i386 exige que la función llamada conserve su valor antes de retornar.
    push esi // Guarda esi en la pila porque se usará como puntero de lectura y debe restaurarse al salir.
    push edi // Guarda edi en la pila porque se usará como puntero de escritura y debe restaurarse al salir.

    mov esi, [ebp + 8] // Carga en esi el primer argumento (char *s), ubicado en [ebp + 8] tras push ebp (4 bytes) y la dirección de retorno (4 bytes).
    mov edi, esi // Inicializa edi con la misma dirección que esi para compactar la cadena in-place sobre el mismo búfer sin usar memoria extra.
    mov dl, [ebp + 12] // Carga en dl (8 bits) el segundo argumento (char a, límite inferior) desde la pila para compararlo como carácter sin signo.
    mov dh, [ebp + 16] // Carga en dh (8 bits) el tercer argumento (char b, límite superior) desde la pila, aprovechando la mitad alta de dx en 32 bits.

// Bloque principal de recorrido y filtrado: lee carácter a carácter hasta el terminador nulo y decide si conserva o descarta cada byte según el rango [a, b].
loop_start: // Etiqueta de inicio de cada iteración sobre la cadena de entrada.
    mov al, [esi] // Lee el carácter actual apuntado por esi hacia al (registro de 8 bits) para evaluarlo sin tocar el resto de eax.
    inc esi // Avanza el puntero de lectura esi al siguiente byte usando inc en lugar de add esi, 1 por ser más compacto.

    test al, al // Comprueba si al es 0 (fin de cadena '\0') mediante AND bit a bit sin alterar al; se prefiere test reg, reg frente a cmp reg, 0.
    jz done // Salta a 'done' si la bandera ZF se activa (al == 0), terminando el bucle al llegar al final de la cadena.

    cmp al, dl // Compara el carácter actual (al) con el límite inferior (dl) para actualizar las banderas de comparación.
    jb keep_char // Salta a 'keep_char' si al < dl (salto para valores sin signo 'below'), conservando caracteres anteriores al rango.
    cmp al, dh // Compara el carácter actual (al) con el límite superior (dh) sabiendo ya que al >= dl.
    ja keep_char // Salta a 'keep_char' si al > dh (salto para valores sin signo 'above'), conservando caracteres posteriores al rango.

    jmp loop_start // Si no saltó antes, el carácter cumple a <= al <= b: se omite (no se copia a [edi]) y se pasa al siguiente carácter.

// Bloque de escritura de caracteres conservados: copia en la posición de escritura los caracteres que quedan fuera del rango [a, b].
keep_char: // Etiqueta para los caracteres que deben mantenerse en la cadena resultante.
    mov [edi], al // Escribe el carácter conservado en la dirección apuntada por edi, compactando la cadena hacia la izquierda si hubo borrados.
    inc edi // Avanza el puntero de escritura edi para preparar la posición del siguiente carácter válido.
    jmp loop_start // Vuelve al inicio del bucle para procesar el siguiente carácter de la cadena.

// Bloque de cierre y epílogo: añade el carácter nulo final, coloca el puntero de retorno en eax, restaura registros y vuelve a C.
done: // Etiqueta de salida cuando se ha leído el terminador nulo de la cadena original.
    mov byte [edi], 0 // Escribe el byte nulo '\0' en [edi] para cerrar correctamente la cadena modificada, ya que al acortarse el final puede contener basura.
    mov eax, [ebp + 8] // Coloca en eax el puntero original s porque en x86 32 bits el valor de retorno de funciones se entrega en eax.

    pop edi // Restaura edi al valor que tenía antes de entrar en removerng.
    pop esi // Restaura esi al valor que tenía antes de entrar en removerng.
    pop ebx // Restaura ebx al valor que tenía antes de entrar en removerng.
    mov esp, ebp // Restaura el puntero de pila esp al inicio del marco de la función, descartando variables locales si las hubiera.
    pop ebp // Restaura el puntero base ebp del llamador.
    ret // Extrae la dirección de retorno de la pila y salta de vuelta a main.c.