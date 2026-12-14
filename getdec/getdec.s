; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'getdec' al enlazador para que main.c pueda llamarla.
global getdec ; Hace visible la etiqueta getdec fuera de este objeto ELF.

; Bloque de prólogo e inicialización: configura el marco System V i386, salva registros no volátiles y prepara acumuladores.
getdec: ; Punto de entrada de la función getdec.
    push ebp ; Guarda ebp previo en la pila porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Fija ebp en el tope de la pila para acceder a los argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de lectura sobre s.
    push edi ; Guarda edi en la pila para cumplir con la convención System V i386.

    mov esi, [ebp + 8] ; Carga en esi el puntero a la cadena s (primer argumento, en [ebp + 8]).
    xor eax, eax ; Inicializa eax en 0: acumulará el valor decimal sin signo y será el valor de retorno.

; Bloque de búsqueda del primer dígito: avanza por s hasta encontrar un carácter en '0'..'9' o llegar a '\0'.
find_digit: ; Etiqueta para localizar el inicio del primer número decimal.
    mov cl, [esi] ; Lee el byte actual apuntado por esi en cl.
    inc esi ; Avanza el puntero de lectura esi al siguiente carácter.

    test cl, cl ; Comprueba si cl == 0 (fin de cadena '\0') sin alterar cl.
    jz done ; Si se alcanzó '\0' sin hallar dígitos, salta a 'done' devolviendo 0.

    cmp cl, '0' ; Compara el carácter actual con el ASCII de '0'.
    jb find_digit ; Si cl < '0', no es un dígito decimal y continúa buscando.
    cmp cl, '9' ; Compara el carácter actual con el ASCII de '9'.
    ja find_digit ; Si cl > '9', no es un dígito decimal y continúa buscando.

    sub cl, '0' ; Convierte el carácter ASCII ('0'..'9') a su valor numérico decimal (0..9).
    movzx edx, cl ; Amplía con ceros el dígito de 8 bits (cl) a 32 bits (edx) para sumarlo sin signo.
    add eax, edx ; Incorpora el primer dígito al acumulador eax (eax = dígito).

; Bloque de acumulación decimal: lee los dígitos contiguos restantes multiplicando el acumulado por 10 y sumando el nuevo dígito.
parse_digits: ; Etiqueta para leer dígitos consecutivos del número encontrado.
    mov cl, [esi] ; Lee el siguiente carácter de la cadena hacia cl.
    inc esi ; Avanza el puntero de lectura esi.

    test cl, cl ; Comprueba si se llegó al fin de cadena '\0'.
    jz done ; Si es '\0', finaliza el escaneo del número.

    cmp cl, '0' ; Verifica si el carácter es menor que '0'.
    jb done ; Si cl < '0', termina la secuencia numérica actual y sale a 'done'.
    cmp cl, '9' ; Verifica si el carácter es mayor que '9'.
    ja done ; Si cl > '9', termina la secuencia numérica actual y sale a 'done'.

    sub cl, '0' ; Convierte el carácter ASCII del dígito actual a su valor numérico 0..9.
    movzx edx, cl ; Amplía el dígito a 32 bits en edx.

    ; Multiplica eax por 10 usando desplazamiento y suma: eax * 10 = (eax * 8) + (eax * 2).
    mov ebx, eax ; Copia el valor acumulado actual en ebx.
    shl eax, 3 ; Desplaza eax 3 bits a la izquierda (eax = valor * 8).
    shl ebx, 1 ; Desplaza ebx 1 bit a la izquierda (ebx = valor * 2).
    add eax, ebx ; Suma (valor * 8) + (valor * 2) = valor * 10 en eax.
    add eax, edx ; Suma el nuevo dígito (0..9) al resultado multiplicado por 10.
    jmp parse_digits ; Continúa leyendo el siguiente carácter.

; Bloque de epílogo: deja el número escaneado (o 0) en eax, restaura registros no volátiles y retorna a C.
done: ; Etiqueta de salida de la función.
    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna a main.c con el resultado en eax.