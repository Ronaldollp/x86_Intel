; Bloque de sección de código: ubica las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'remrep' al enlazador para que main.c pueda llamarla.
global remrep ; Hace visible la etiqueta remrep fuera de este módulo objeto ELF.

; Bloque de prólogo y carga inicial: configura el marco System V i386, salva registros no volátiles y prepara punteros.
remrep: ; Punto de entrada de la función remrep.
    push ebp ; Guarda ebp previo porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de lectura.
    push edi ; Guarda edi en la pila porque se usará como puntero de escritura.

    mov esi, [ebp + 8] ; Carga en esi el puntero a la cadena s (primer argumento, en [ebp + 8]).
    mov edi, esi ; Inicializa edi en el inicio de s para compactar la cadena in-place sobre el mismo búfer.

; Bloque del primer carácter: lee el primer byte para comprobar si la cadena está vacía o establecer el primer carácter conservado.
first_char: ; Etiqueta para evaluar el primer carácter de la cadena.
    mov al, [esi] ; Lee el primer byte apuntado por esi hacia al.
    inc esi ; Avanza el puntero de lectura esi al siguiente carácter.

    test al, al ; Comprueba si al == 0 (cadena vacía '\0') sin alterar al.
    jz done ; Si la cadena está vacía, salta directamente a cerrar y retornar s.

    mov [edi], al ; Escribe el primer carácter en la posición inicial de escritura edi.
    inc edi ; Avanza el puntero de escritura edi para el siguiente carácter válido.
    mov dl, al ; Guarda en dl el último carácter conservado para compararlo con los siguientes.

; Bloque principal del bucle: recorre el resto de la cadena hasta '\0' y omite bytes iguales al último conservado.
loop_start: ; Etiqueta de inicio para los caracteres posteriores al primero.
    mov al, [esi] ; Lee el carácter actual apuntado por esi hacia al.
    inc esi ; Avanza el puntero de lectura esi al siguiente byte.

    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz done ; Si se alcanzó el terminador nulo, salta a 'done'.

    cmp al, dl ; Compara el carácter actual (al) con el último carácter conservado (dl).
    je loop_start ; Si son iguales (repetición consecutiva), omite el carácter y pasa al siguiente.

    mov [edi], al ; Si es distinto del anterior conservado, escribe el carácter en [edi].
    inc edi ; Avanza el puntero de escritura edi.
    mov dl, al ; Actualiza dl con este nuevo carácter conservado como referencia para la próxima iteración.
    jmp loop_start ; Vuelve al inicio del bucle para procesar el siguiente carácter.

; Bloque de cierre y epílogo: escribe '\0' al final de la cadena compactada, coloca s en eax, restaura registros y retorna.
done: ; Etiqueta de salida de la función.
    mov byte [edi], 0 ; Escribe el terminador nulo '\0' para cerrar correctamente la cadena resultante.
    mov eax, [ebp + 8] ; Coloca el puntero original s en eax como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.