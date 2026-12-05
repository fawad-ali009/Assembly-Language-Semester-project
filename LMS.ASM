.model small
.stack 100h

.data
sub_title   db 13,10,"****** LIBRARY MANAGEMENT SYSTEM ******$"

menu    db 13,10,"1. Show Books"
        db 13,10,"2. Borrow Book"
        db 13,10,"3. Return Book"
        db 13,10,"4. Exit"
        db 13,10,"Choose Option: $"

; Old static books string – no longer used, kept for reference
; books   db 13,10,"Available Books:"
;         db 13,10,"1. Java Programming"
;         db 13,10,"2. Database Systems"
;         db 13,10,"3. Data Structures$"

askbook db 13,10,"Enter Book Number (1-3): $"

borrowmsg db 13,10,"Book Borrowed Successfully$"
returnmsg db 13,10,"Book Returned Successfully$"
notavail db 13,10,"Book Already Borrowed$"
already  db 13,10,"Book Already Available$"
invalid_book_msg db 13,10,"Invalid book number! Please enter 1, 2 or 3.$"

bye db 13,10,"Thank You!$"

; Book status: 1 = available, 0 = borrowed
book1 db 1
book2 db 1
book3 db 1

; New strings for dynamic book listing
booklist_header db 13,10,"Current Book List:",13,10,"$"
newline         db 13,10,"$"
book1_title     db "1. Java Programming$"
book2_title     db "2. Database Systems$"
book3_title     db "3. Data Structures$"
availMsg        db " - Available$"
borrowedMsg     db " - Borrowed$"

.code
main proc
mov ax,@data
mov ds,ax

start:
lea dx,sub_title
mov ah,09h
int 21h

menu1:
lea dx,menu
mov ah,09h
int 21h

mov ah,01h
int 21h

cmp al,'1'
jne n1
jmp showbooks
n1:

cmp al,'2'
jne n2
jmp borrow
n2:

cmp al,'3'
jne n3
jmp return1
n3:

cmp al,'4'
jne menu1
jmp exitprog

jmp menu1

; -------------------- SHOW BOOKS (dynamic with status)
showbooks:
    lea dx, booklist_header
    mov ah, 09h
    int 21h

    ; Book 1
    lea dx, book1_title
    int 21h
    cmp book1, 1
    je b1_avail
    lea dx, borrowedMsg
    jmp b1_print
b1_avail:
    lea dx, availMsg
b1_print:
    int 21h
    lea dx, newline
    int 21h

    ; Book 2
    lea dx, book2_title
    int 21h
    cmp book2, 1
    je b2_avail
    lea dx, borrowedMsg
    jmp b2_print
b2_avail:
    lea dx, availMsg
b2_print:
    int 21h
    lea dx, newline
    int 21h

    ; Book 3
    lea dx, book3_title
    int 21h
    cmp book3, 1
    je b3_avail
    lea dx, borrowedMsg
    jmp b3_print
b3_avail:
    lea dx, availMsg
b3_print:
    int 21h
    lea dx, newline
    int 21h

    jmp menu1

; -------------------- BORROW BOOK
borrow:
lea dx,askbook
mov ah,09h
int 21h

mov ah,01h
int 21h

; Validate input (1-3)
cmp al,'1'
jb invalid_borrow
cmp al,'3'
ja invalid_borrow

cmp al,'1'
je b1

cmp al,'2'
je b2

cmp al,'3'
je b3

invalid_borrow:
    lea dx, invalid_book_msg
    mov ah,09h
    int 21h
    jmp menu1

b1:
cmp book1,1
jne no1
mov book1,0
lea dx,borrowmsg
mov ah,09h
int 21h
jmp menu1

no1:
lea dx,notavail
mov ah,09h
int 21h
jmp menu1

b2:
cmp book2,1
jne no2
mov book2,0
lea dx,borrowmsg
mov ah,09h
int 21h
jmp menu1

no2:
lea dx,notavail
mov ah,09h
int 21h
jmp menu1

b3:
cmp book3,1
jne no3
mov book3,0
lea dx,borrowmsg
mov ah,09h
int 21h
jmp menu1

no3:
lea dx,notavail
mov ah,09h
int 21h
jmp menu1

; -------------------- RETURN BOOK
return1:
lea dx,askbook
mov ah,09h
int 21h

mov ah,01h
int 21h

; Validate input (1-3)
cmp al,'1'
jb invalid_return
cmp al,'3'
ja invalid_return

cmp al,'1'
je r1

cmp al,'2'
je r2

cmp al,'3'
je r3

invalid_return:
    lea dx, invalid_book_msg
    mov ah,09h
    int 21h
    jmp menu1

r1:
cmp book1,0
jne yes1
mov book1,1
lea dx,returnmsg
mov ah,09h
int 21h
jmp menu1

yes1:
lea dx,already
mov ah,09h
int 21h
jmp menu1

r2:
cmp book2,0
jne yes2
mov book2,1
lea dx,returnmsg
mov ah,09h
int 21h
jmp menu1

yes2:
lea dx,already
mov ah,09h
int 21h
jmp menu1

r3:
cmp book3,0
jne yes3
mov book3,1
lea dx,returnmsg
mov ah,09h
int 21h
jmp menu1

yes3:
lea dx,already
mov ah,09h
int 21h
jmp menu1

; -------------------- EXIT
exitprog:
lea dx,bye
mov ah,09h
int 21h

mov ah,4Ch
int 21h

main endp
end main