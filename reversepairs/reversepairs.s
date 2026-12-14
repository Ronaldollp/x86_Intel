; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'reversepairs' al enlazador para que main.c pueda llamarla.
global reversepairs ; Hace visible la etiqueta reversepairs fuera de este objeto ELF.

; Bloque de prólogo e inicialización: configura System V i386, salva registros no volátiles y carga el puntero s.
reversepairs: ; Punto de entrada de la función reversepairs.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de recorrido sobre s.
    push edi ; Guarda edi en la pila para cumplir con la convención System V i386.

    mov esi, [ebp + 8] ; Carga en esi el puntero inicial a la cadena s (primer argumento, en [ebp + 8]).

; Bloque principal de intercambio por pares: comprueba si existen al menos dos caracteres antes de intercambiarlos.
pair_loop: ; Etiqueta de inicio de cada par de caracteres.
    mov al, [esi] ; Lee el primer carácter del par actual (en [esi]).
    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz done ; Si se alcanzó '\0', no hay más caracteres: salta a 'done'.

    mov bl, [esi + 1] ; Lee el segundo carácter del par actual (en [esi + 1]).
    test bl, bl ; Comprueba si bl == 0 (longitud impar: último carácter sin pareja).
    jz done ; Si [esi + 1] es '\0', el último carácter queda igual y salta a 'done'.

    mov [esi], bl ; Escribe el segundo carácter (bl) en la posición del primero ([esi]).
    mov [esi + 1], al ; Escribe el primer carácter (al) en la posición del segundo ([esi + 1]).

    add esi, 2 ; Avanza esi 2 bytes para pasar al siguiente par de caracteres.
    jmp pair_loop ; Continúa con el siguiente par.

; Bloque de epílogo: coloca el puntero original s en eax, restaura registros no volátiles y devuelve el control a C.
done: ; Etiqueta de salida de la función.
    mov eax, [ebp + 8] ; Coloca en eax el puntero original s como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.