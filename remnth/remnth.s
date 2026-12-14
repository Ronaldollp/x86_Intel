; Bloque de sección de código: ubica las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text para el ensamblador NASM.

; Bloque de símbolo global: expone 'remnth' al enlazador para que main.c pueda llamarla.
global remnth ; Hace visible la etiqueta remnth fuera de este módulo objeto ELF.

; Bloque de prólogo y carga de argumentos: configura el marco de pila System V i386, salva registros no volátiles y lee s y n.
remnth: ; Punto de entrada de la función remnth.
    push ebp ; Guarda ebp previo porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Establece ebp en el tope actual de la pila para acceder a argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de lectura.
    push edi ; Guarda edi en la pila porque se usará como puntero de escritura.

    mov esi, [ebp + 8] ; Carga en esi el puntero a la cadena s (primer argumento, en [ebp + 8]).
    mov ecx, [ebp + 12] ; Carga en ecx el entero n (segundo argumento, en [ebp + 12]).
    mov edi, esi ; Inicializa edi en el inicio de s para compactar la cadena in-place sobre el mismo búfer.

    cmp ecx, 1 ; Comprueba si n es menor que 1 (n <= 0).
    jl done ; Si n < 1, salta a 'done' para dejar la cadena intacta y devolver s.

    mov ebx, ecx ; Inicializa ebx con el contador restante hasta el próximo carácter a eliminar (empieza en n).

; Bloque principal del bucle: recorre s hasta '\0' y descarta el carácter cuando el contador llega a 0.
loop_start: ; Etiqueta de inicio de cada iteración sobre la cadena.
    mov al, [esi] ; Lee el carácter actual apuntado por esi hacia al.
    inc esi ; Avanza el puntero de lectura esi al siguiente byte.

    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz done ; Si se alcanzó '\0', salta a 'done' para finalizar.

    dec ebx ; Decrementa en 1 el contador de posición dentro del ciclo de n caracteres.
    jz skip_char ; Si ebx llega a 0, este carácter es el n-ésimo y debe omitirse.

    mov [edi], al ; Si no toca eliminarlo, escribe el carácter en la posición de escritura edi.
    inc edi ; Avanza el puntero de escritura edi para el siguiente carácter conservado.
    jmp loop_start ; Continúa con el siguiente carácter de la cadena.

; Bloque de omisión: reinicia el contador a n sin copiar el carácter actual ni avanzar edi.
skip_char: ; Etiqueta ejecutada cuando se descarta el n-ésimo carácter.
    mov ebx, ecx ; Reinicia ebx a n para contar los siguientes n caracteres.
    jmp loop_start ; Vuelve al bucle principal para leer el siguiente carácter.

; Bloque de finalización y epílogo: añade '\0' al final, coloca s en eax, restaura registros y retorna a C.
done: ; Etiqueta de salida de la función.
    mov byte [edi], 0 ; Escribe el terminador nulo '\0' al final de la cadena resultante.
    mov eax, [ebp + 8] ; Coloca el puntero original s en eax como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.