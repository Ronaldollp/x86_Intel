; Bloque de sección de código: agrupa las instrucciones ejecutables en el segmento .text.
section .text ; Declara la sección .text donde residen las instrucciones de máquina.

; Bloque de símbolo global: expone 'leavelastndig' al enlazador para que main.c pueda llamarla.
global leavelastndig ; Hace visible la etiqueta leavelastndig fuera de este objeto ELF.

; Bloque de prólogo y carga de argumentos: configura el marco System V i386, salva registros no volátiles y lee s y n.
leavelastndig: ; Punto de entrada de la función leavelastndig.
    push ebp ; Guarda ebp previo porque es un registro preservado por la función llamada (callee-saved).
    mov ebp, esp ; Establece ebp en el tope de la pila para acceder a argumentos con desplazamientos fijos.
    push ebx ; Guarda ebx en la pila para cumplir con la convención System V i386.
    push esi ; Guarda esi en la pila porque se usará como puntero de recorrido/lectura.
    push edi ; Guarda edi en la pila porque se usará como puntero de escritura.

    mov esi, [ebp + 8] ; Carga en esi el puntero a la cadena s (primer argumento, en [ebp + 8]).
    mov ecx, [ebp + 12] ; Carga en ecx el entero n (segundo argumento, en [ebp + 12]).
    mov edi, esi ; Inicializa edi en el inicio de s para compactar el resultado in-place en el mismo búfer.
    xor ebx, ebx ; Pone ebx a 0 para llevar el conteo de dígitos desde cero sin basura residual.

    cmp ecx, 0 ; Comprueba si n es menor o igual que 0.
    jle write_null ; Si n <= 0, no hay que conservar ningún dígito: salta directamente a poner '\0' en [edi].

; Bloque de conteo de dígitos: recorre s hasta '\0' para contar cuántos dígitos decimales ('0'..'9') contiene la cadena.
count_start: ; Etiqueta de inicio del primer recorrido sobre s.
    mov al, [esi] ; Lee el byte actual apuntado por esi hacia al.
    inc esi ; Avanza el puntero de lectura esi al siguiente carácter.

    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz prepare_copy ; Si llegó al final de la cadena, salta a calcular cuántos dígitos hay que saltar.

    cmp al, '0' ; Compara el carácter actual con el código ASCII de '0'.
    jb count_start ; Si al < '0', no es un dígito decimal y continúa el bucle.
    cmp al, '9' ; Compara el carácter actual con el código ASCII de '9'.
    ja count_start ; Si al > '9', no es un dígito decimal y continúa el bucle.

    inc ebx ; Si '0' <= al <= '9', incrementa ebx (contador total de dígitos encontrados en s).
    jmp count_start ; Continúa recorriendo hasta encontrar el terminador nulo.

; Bloque de cálculo de omisiones: determina cuántos dígitos iniciales deben descartarse para dejar solo los últimos n.
prepare_copy: ; Etiqueta ejecutada tras contar todos los dígitos de s.
    mov esi, [ebp + 8] ; Reinicia esi al comienzo de la cadena s para el segundo recorrido.
    cmp ebx, ecx ; Compara el total de dígitos encontrados (ebx) con n (ecx).
    jle copy_all_digits ; Si ebx <= n, todos los dígitos encontrados forman parte de los últimos n (no hay que saltar ninguno).

    sub ebx, ecx ; Calcula cuántos dígitos iniciales omitir: skip_digits = total_digits - n (ebx > 0).
    jmp copy_start ; Salta al bucle de copia con ebx indicando cuántos dígitos descartar primero.

copy_all_digits: ; Etiqueta cuando hay n o menos dígitos en total.
    xor ebx, ebx ; Pone ebx a 0 para no descartar ningún dígito durante la copia.

; Bloque de copia selectiva: recorre s nuevamente, descarta los primeros 'ebx' dígitos si ebx > 0 y copia los restantes.
copy_start: ; Etiqueta de inicio del segundo recorrido sobre s.
    mov al, [esi] ; Lee el carácter actual apuntado por esi hacia al.
    inc esi ; Avanza el puntero de lectura esi al siguiente byte.

    test al, al ; Comprueba si al == 0 (fin de cadena '\0') sin alterar al.
    jz write_null ; Si alcanzó '\0', salta a cerrar la cadena con el terminador nulo.

    cmp al, '0' ; Verifica si el carácter actual es menor que '0'.
    jb copy_start ; Si no es dígito, se ignora y se pasa al siguiente carácter.
    cmp al, '9' ; Verifica si el carácter actual es mayor que '9'.
    ja copy_start ; Si no es dígito, se ignora y se pasa al siguiente carácter.

    test ebx, ebx ; Comprueba si aún quedan dígitos iniciales por descartar (ebx > 0).
    jz keep_digit ; Si ebx == 0, este dígito pertenece a los últimos n y debe conservarse.

    dec ebx ; Si ebx > 0, descarta este dígito y decrementa en 1 el contador de dígitos a omitir.
    jmp copy_start ; Vuelve a leer el siguiente carácter sin copiar este dígito.

; Bloque de conservación de dígitos válidos: escribe en [edi] los últimos n dígitos en su orden original.
keep_digit: ; Etiqueta para dígitos que sí deben quedar en la cadena final.
    mov [edi], al ; Escribe el dígito válido en la posición actual de escritura edi.
    inc edi ; Avanza el puntero de escritura edi para el próximo dígito conservado.
    jmp copy_start ; Continúa con el siguiente carácter de la cadena.

; Bloque de cierre y epílogo: escribe '\0' en [edi], coloca s en eax, restaura registros y retorna a C.
write_null: ; Etiqueta de cierre de la cadena resultante.
    mov byte [edi], 0 ; Escribe el carácter nulo '\0' al final de la cadena compactada.
    mov eax, [ebp + 8] ; Coloca el puntero original s en eax como valor de retorno de la función.

    pop edi ; Restaura edi.
    pop esi ; Restaura esi.
    pop ebx ; Restaura ebx.
    mov esp, ebp ; Restaura esp al inicio del marco de pila.
    pop ebp ; Restaura ebp del llamador.
    ret ; Retorna al llamador en C.