; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'replnum' al enlazador para que main.c pueda llamarla.
global replnum ; Hace visible la etiqueta replnum fuera de este objeto ELF.

; Bloque de prólogo y carga de argumentos: configura el marco System V i386, salva registros no volátiles y lee s y c.
replnum: ; Punto de entrada de la función replnum.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de lectura.
    push edi ; Guarda edi en la pila porque se usará como puntero de escritura.

    mov esi, [ebp + 8] ; Carga en esi el puntero a la cadena s (primer argumento, en [ebp + 8]).
    mov edi, esi ; Inicializa edi en el inicio de s para compactar la cadena in-place sobre el mismo búfer.
    mov dl, [ebp + 12] ; Carga en dl el carácter de reemplazo c (segundo argumento, en [ebp + 12]).

; Bloque principal de recorrido y reemplazo: lee caracteres de s hasta '\0' y colapsa cada racha de dígitos en un solo 'c'.
scan_loop: ; Etiqueta de inicio de cada iteración sobre s.
    mov al, [esi] ; Lee el byte actual apuntado por esi hacia al.
    inc esi ; Avanza el puntero de lectura esi al siguiente carácter.

    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz done ; Si se alcanzó '\0', salta a 'done' para cerrar la cadena.

    cmp al, '0' ; Compara el carácter actual con el código ASCII de '0'.
    jb copy_other ; Si al < '0', no es dígito decimal: copia el carácter tal cual.
    cmp al, '9' ; Compara el carácter actual con el código ASCII de '9'.
    ja copy_other ; Si al > '9', no es dígito decimal: copia el carácter tal cual.

    mov [edi], dl ; Al entrar en una secuencia de dígitos, escribe un único carácter de reemplazo c en [edi].
    inc edi ; Avanza el puntero de escritura edi tras colocar c.

; Bloque de consumo de racha numérica: salta todos los dígitos restantes de la secuencia actual sin escribir nada extra.
skip_digits: ; Etiqueta para consumir dígitos contiguos de la misma secuencia.
    mov al, [esi] ; Lee el siguiente byte de la cadena hacia al.
    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz done ; Si llegó a '\0', la racha terminó al final de s: salta a 'done'.

    cmp al, '0' ; Compara el siguiente carácter con '0'.
    jb scan_loop ; Si al < '0', terminó la secuencia de dígitos: vuelve a scan_loop para procesar este carácter.
    cmp al, '9' ; Compara el siguiente carácter con '9'.
    ja scan_loop ; Si al > '9', terminó la secuencia de dígitos: vuelve a scan_loop para procesar este carácter.

    inc esi ; Si sigue siendo dígito ('0'..'9'), avanza esi y continúa consumiendo la misma racha.
    jmp skip_digits ; Repite hasta salir de la racha numérica o llegar a '\0'.

; Bloque de copia de caracteres no numéricos: escribe en [edi] cualquier byte que no sea dígito decimal.
copy_other: ; Etiqueta para caracteres distintos de '0'..'9'.
    mov [edi], al ; Escribe el carácter no numérico en la posición de escritura edi.
    inc edi ; Avanza el puntero de escritura edi.
    jmp scan_loop ; Continúa con el siguiente carácter de la cadena.

; Bloque de cierre y epílogo: añade '\0' al final de la cadena, coloca s en eax, restaura registros y devuelve el control a C.
done: ; Etiqueta de salida de la función.
    mov byte [edi], 0 ; Escribe el terminador nulo '\0' al final de la cadena resultante.
    mov eax, [ebp + 8] ; Coloca en eax el puntero original s como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.