; Name: Jody Sherif Ali
; Student ID: 2025000311
; Section: 1
; Question: Q3 - Count Even and Odd Numbers

        LDA 2500H       ; Load array length N
        MOV D, A        ; D is the loop counter
        LXI H, 2501H    ; HL points to the first array element
        MVI B, 00H      ; B stores the even count
        MVI C, 00H      ; C stores the odd count

CHECK_NUMBER: MOV A, M        ; Read current array element
        ANI 01H         ; Check its least significant bit
        JNZ ODD_NUMBER  ; If bit 0 is 1, the number is odd
        INR B           ; Otherwise increment even count
        JMP NEXT_NUMBER

ODD_NUMBER: INR C           ; Increment odd count

NEXT_NUMBER: INX H           ; Point to the next array element
        DCR D           ; Decrease remaining element count
        JNZ CHECK_NUMBER
        MOV A, B        ; Get even count
        STA 2600H       ; Store even count
        MOV A, C        ; Get odd count
        STA 2601H       ; Store odd count
        HLT
