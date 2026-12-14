; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'gethex' al enlazador para que main.c pueda llamarla.
global gethex ; Hace visible la etiqueta gethex fuera de este objeto ELF.

; Bloque de prólogo e inicialización: configura el marco System V i386, salva registros no volátiles y prepara acumuladores.
gethex: ; Punto de entrada de la función gethex.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de lectura sobre s.
    push edi ; Guarda edi en la pila para cumplir con la convención System V i386.

    mov esi, [ebp + 8] ; Carga en esi el puntero a la cadena s (primer argumento, en [ebp + 8]).
    xor eax, eax ; Inicializa eax en 0: acumulará el valor hexadecimal sin signo y será el valor de retorno.

; Bloque de búsqueda del primer dígito hexadecimal: avanza por s hasta encontrar un carácter en '0'..'9', 'a'..'f' o 'A'..'F'.
find_hex: ; Etiqueta para localizar el inicio del primer número hexadecimal.
    mov cl, [esi] ; Lee el byte actual apuntado por esi en cl.
    inc esi ; Avanza el puntero de lectura esi al siguiente carácter.

    test cl, cl ; Comprueba si cl == 0 (fin de cadena '\0') sin alterar cl.
    jz done ; Si se alcanzó '\0' sin hallar dígitos hexadecimales, salta a 'done' devolviendo 0.

    call hex_digit_val ; Convierte cl a valor 0..15 en dl; si no es dígito hexadecimal, devuelve -1 (0xFF) en dl.
    cmp dl, -1 ; Comprueba si el carácter actual no es un dígito hexadecimal válido.
    je find_hex ; Si no es hexadecimal, continúa buscando en el resto de la cadena.

    movzx edx, dl ; Amplía con ceros el primer dígito (0..15) de 8 bits a 32 bits en edx.
    add eax, edx ; Inicializa el acumulador eax con el primer dígito hexadecimal encontrado.

; Bloque de acumulación hexadecimal: lee dígitos hexadecimales contiguos desplazando eax 4 bits a la izquierda (*16) y sumando.
parse_hex: ; Etiqueta para leer dígitos hexadecimales consecutivos del número encontrado.
    mov cl, [esi] ; Lee el siguiente carácter de la cadena hacia cl.
    inc esi ; Avanza el puntero de lectura esi.

    test cl, cl ; Comprueba si se llegó al fin de cadena '\0'.
    jz done ; Si es '\0', finaliza el escaneo del número.

    call hex_digit_val ; Convierte cl a valor 0..15 en dl, o -1 si no es un carácter hexadecimal.
    cmp dl, -1 ; Comprueba si el carácter actual rompe la secuencia hexadecimal.
    je done ; Si no es hexadecimal, termina el número actual y sale a 'done'.

    shl eax, 4 ; Multiplica el acumulador eax por 16 desplazándolo 4 bits a la izquierda (potencia de 2).
    movzx edx, dl ; Amplía con ceros el nuevo dígito (0..15) a 32 bits en edx.
    add eax, edx ; Suma el nuevo dígito hexadecimal al valor acumulado en eax.
    jmp parse_hex ; Continúa leyendo el siguiente carácter.

; Bloque de epílogo: deja el número escaneado (o 0) en eax, restaura registros no volátiles y retorna a C.
done: ; Etiqueta de salida de la función.
    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna a main.c con el resultado en eax.

; Bloque de rutina auxiliar interna: convierte un carácter ASCII en cl ('0'..'9', 'a'..'f', 'A'..'F') a su valor 0..15 en dl.
hex_digit_val: ; Procedimiento interno no llamado directamente desde C (no requiere prólogo/epílogo C).
    cmp cl, '0' ; Compara cl con el ASCII de '0'.
    jb not_hex ; Si cl < '0', no es dígito hexadecimal.
    cmp cl, '9' ; Compara cl con el ASCII de '9'.
    ja check_lower ; Si cl > '9', comprueba si está en minúsculas 'a'..'f'.

    sub cl, '0' ; Convierte '0'..'9' a valor numérico 0..9.
    mov dl, cl ; Guarda el valor 0..9 en dl.
    ret ; Regresa al llamador.

check_lower: ; Etiqueta para comprobar letras hexadecimales minúsculas 'a'..'f'.
    cmp cl, 'a' ; Compara cl con el ASCII de 'a'.
    jb check_upper ; Si cl < 'a', comprueba si está en mayúsculas 'A'..'F'.
    cmp cl, 'f' ; Compara cl con el ASCII de 'f'.
    ja not_hex ; Si cl > 'f', no es dígito hexadecimal.

    sub cl, 'a' ; Calcula el desplazamiento respecto a 'a' (0..5).
    add cl, 10 ; Suma 10 para obtener valores hexadecimales 10..15 ('a'=10 .. 'f'=15).
    mov dl, cl ; Guarda el valor 10..15 en dl.
    ret ; Regresa al llamador.

check_upper: ; Etiqueta para comprobar letras hexadecimales mayúsculas 'A'..'F'.
    cmp cl, 'A' ; Compara cl con el ASCII de 'A'.
    jb not_hex ; Si cl < 'A', no es dígito hexadecimal.
    cmp cl, 'F' ; Compara cl con el ASCII de 'F'.
    ja not_hex ; Si cl > 'F', no es dígito hexadecimal.

    sub cl, 'A' ; Calcula el desplazamiento respecto a 'A' (0..5).
    add cl, 10 ; Suma 10 para obtener valores hexadecimales 10..15 ('A'=10 .. 'F'=15).
    mov dl, cl ; Guarda el valor 10..15 en dl.
    ret ; Regresa al llamador.

not_hex: ; Etiqueta cuando cl no corresponde a ningún dígito hexadecimal válido.
    mov dl, -1 ; Asigna -1 (0xFF) en dl para indicar que cl no es hexadecimal.
    ret ; Regresa al llamador.