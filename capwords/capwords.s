; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'capwords' al enlazador para que main.c pueda llamarla.
global capwords ; Hace visible la etiqueta capwords fuera de este objeto ELF.

; Bloque de prólogo e inicialización: configura System V i386, salva registros no volátiles y prepara puntero y estado.
capwords: ; Punto de entrada de la función capwords.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de recorrido sobre s.
    push edi ; Guarda edi en la pila para cumplir con la convención System V i386.

    mov esi, [ebp + 8] ; Carga en esi el puntero inicial a la cadena s (primer argumento, en [ebp + 8]).
    xor ebx, ebx ; Inicializa ebx en 0: indica si actualmente estamos dentro de una palabra (0 = fuera, 1 = dentro).

; Bloque principal del bucle: recorre s hasta '\0', reinicia el estado en separadores y capitaliza el inicio de cada palabra.
loop_start: ; Etiqueta de inicio de cada iteración sobre s.
    mov al, [esi] ; Lee el byte actual apuntado por esi hacia al.
    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz done ; Si se alcanzó '\0', salta a 'done' para finalizar.

    cmp al, ' ' ; Comprueba si el carácter actual es un espacio (' ', ASCII 32).
    je is_sep ; Si es espacio, salta a 'is_sep' para marcar que estamos fuera de palabra.
    cmp al, 9 ; Comprueba si el carácter actual es tabulación horizontal ('\t', ASCII 9).
    je is_sep ; Si es tabulación, salta a 'is_sep'.
    cmp al, 10 ; Comprueba si el carácter actual es salto de línea ('\n', ASCII 10).
    je is_sep ; Si es salto de línea, salta a 'is_sep'.
    cmp al, 13 ; Comprueba si el carácter actual es retorno de carro ('\r', ASCII 13).
    je is_sep ; Si es retorno de carro, salta a 'is_sep'.

    test ebx, ebx ; Comprueba si ya estábamos dentro de una palabra (ebx != 0).
    jnz advance_char ; Si ebx == 1, no es el primer carácter de la palabra: avanza sin modificar.

    mov ebx, 1 ; Marca ebx = 1 porque acabamos de entrar en el primer carácter de una palabra.

    cmp al, 'a' ; Compara el primer carácter de la palabra con el ASCII de 'a'.
    jb advance_char ; Si al < 'a', no es letra minúscula: avanza sin modificar.
    cmp al, 'z' ; Compara el primer carácter de la palabra con el ASCII de 'z'.
    ja advance_char ; Si al > 'z', no es letra minúscula: avanza sin modificar.

    sub byte [esi], 32 ; Convierte la letra minúscula ('a'..'z') a mayúscula ('A'..'Z') restando 32 en ASCII.
    jmp advance_char ; Avanza al siguiente carácter.

; Bloque de separador: limpia el indicador 'dentro de palabra' al encontrar espacio o salto de línea/tabulación.
is_sep: ; Etiqueta ejecutada cuando el carácter actual es un separador.
    xor ebx, ebx ; Pone ebx = 0 para indicar que el próximo carácter no-separador iniciará una palabra.

; Bloque de avance: mueve el puntero esi al siguiente byte de la cadena.
advance_char: ; Etiqueta para continuar hacia el siguiente carácter.
    inc esi ; Avanza esi una posición en la cadena.
    jmp loop_start ; Vuelve al inicio del bucle.

; Bloque de epílogo: coloca el puntero original s en eax, restaura registros no volátiles y devuelve el control a C.
done: ; Etiqueta de salida de la función.
    mov eax, [ebp + 8] ; Coloca en eax el puntero original s como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.