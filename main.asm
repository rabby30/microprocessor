
.MODEL SMALL
.STACK 100h
.DATA
    msgInput    db "Input Two Value: $"
    msgResult   db 13,10,"First Number = $"
    num1Label   db ",Second Number = $"
    msgSum      db ", Sum = $"
    msgGreater  db 13,10,"Sum is greater than 17$"
    msgNotGreat db 13,10,"Sum is NOT greater than 17$"

    num1 db ?
    num2 db ?
    sum  db ?

    
   .CODE
MAIN PROC
    mov ax, @data
    mov ds, ax

    
    mov ah, 09h
    mov dx, offset msgInput
    int 21h

  
    mov ah, 01h         
    int 21h
    sub al, 30h         
    mov num1, al

   
    mov ah, 01h
    int 21h
    sub al, 30h
    mov num2, al

   
    mov al, num1
    add al, num2
    mov sum, al

    
    mov ah, 09h
    mov dx, offset msgResult
    int 21h

 mov al, num1
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

   
    mov ah, 09h
    mov dx, offset num1Label
    int 21h

    
    mov al, num2
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

    
    mov ah, 09h
    mov dx, offset msgSum
    int 21h

   
    mov al, sum
    cmp al, 10
    jb print_single

    
    mov dl, '1'
    mov ah, 02h
    int 21h

   
    sub al, 10
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    jmp check_sum

print_single:
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

check_sum:
   
    mov al, sum
    cmp al, 17
    jg greater_msg

    
    mov ah, 09h
    mov dx, offset msgNotGreat
    int 21h
    jmp exit_prog

greater_msg:
    mov ah, 09h
    mov dx, offset msgGreater
    int 21h

exit_prog:
    mov ah, 4Ch
    int 21h

MAIN ENDP
END MAIN