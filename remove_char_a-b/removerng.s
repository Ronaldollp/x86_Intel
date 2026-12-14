section .text

global removerng
removerng: 
    push ebp   
    mov ebp, esp 

    push ebx
    push esi
    push edi

    mov esi, [ebp + 8]
    mov edi, esi
    
    mov bl, [ebp + 12]
    mov bh, [ebp + 16]

.loop: 
    mov al, [esi]
    cmp al, 0
    jz .done

    inc esi
    
    cmp al, bl
    jb .keep

    cmp al, bh
    ja. keep

    jmp .loop

.keep:
    mov [edi], al
    inc edi
    jmp .loop

.done:
    mov byte [edi], 0
    mov eax, [ebp + 8]

    pop edi
    pop esi
    pop ebx

    mov esp, ebp
    pop ebp
    ret