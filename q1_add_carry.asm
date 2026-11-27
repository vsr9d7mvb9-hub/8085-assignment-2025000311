; Name: Jody Sherif Ali
; Student ID: 2025000311
; Section: 1
; Question: Q1 - 8-Bit Addition with Carry

        LDA 2500H       ; Load first 8-bit number
        MOV B, A        ; Save it in register B
        LDA 2501H       ; Load second 8-bit number
        ADD B           ; Add the first number
        STA 2502H       ; Store the 8-bit sum

        MVI A, 00H      ; Assume no carry
        JNC NO_CARRY    ; Skip if carry flag is not set
        INR A           ; Store 01H if carry occurred

NO_CARRY:
        STA 2503H       ; Store carry status
        HLT
