; Name: Jody Sherif Ali
; Student ID: 2025000311
; Section: 1
; Question: Q2 - 1's and 2's Complement

        LDA 2500H       ; Load the input number
        CMA             ; Calculate 1's complement
        STA 2501H       ; Store 1's complement

        INR A           ; Add 1 to get 2's complement
        STA 2502H       ; Store 2's complement
        HLT
