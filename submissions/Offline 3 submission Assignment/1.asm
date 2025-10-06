    .MODEL SMALL
    
    .STACK 100H
    
    .DATA
        
        LF EQU 0DH
        NL EQU 0AH
        NEWLINE DB LF, NL, '$'
       
        ASK_NUMBER DB 'ENTER AN INTEGER: $'
        ASK_OPERATOR DB 'ENTER AN OPERATOR: $' 
        DEBUG DB 'EKHANE ASHE $'
        VALID_OPERATOR DB 'WRONG OPERATOR $'
        
        NUMBER_A DW ?
        NUMBER_B DW ?
        OPERATOR DW ?
        OPERATOR_EQUAL DW ? 
        IS_NEGATIVE_A DB ?
        IS_NEGATIVE_B DB ?
        IS_NEGATIVE_ANSWER DB ?
        
        ANSWER DW ? 
        CNT DW ? 
        UNDEFINED_FLAG DW 0H
        UNDEFINED_MESSAGE DB '[ UNDEFINED ] $'
    
        
        
        
    .CODE
    
    MAIN PROC
    
        MOV AX, @DATA
        MOV DS, AX
        
        
        CALL INPUT   
        CALL CALCULATE            
        
        CALL PRINT_NEWLINE
        CALL PRINT_NEWLINE
        
        CALL PRINT          
        
        
        MOV AH, 4CH
        INT 21H
        
    ENDP MAIN  
         
         
                          
    
    ADD_NUMBERS PROC
    
        PUSH AX
        
        
        MOV AX, NUMBER_A
        ADD AX, NUMBER_B
        MOV ANSWER, AX
               
    
        POP AX
        
        RET
    ENDP ADD_NUMBERS  
    
    
                          
    
    MINUS_NUMBERS PROC
    
        PUSH AX
        PUSH BX
            
        MOV AX, NUMBER_A
        MOV BX, NUMBER_B 
        
        CMP AX, BX
        JG DO_SUBTRACT
        
        ;SWAP
            MOV AX, NUMBER_B
            MOV BX, NUMBER_A
        
        DO_SUBTRACT:
            
            SUB AX, BX
            MOV ANSWER, AX
        
        POP BX       
        POP AX
        
        RET
    ENDP MINUS_NUMBERS
                       
                       
                       
    
    CALCULATE PROC
        
        MOV AX, OPERATOR
        
        CMP AX, 2BH
        JE ADDITION
        
        CMP AX, 2DH
        JE SUBTRACTION
        
        CMP AX, 2AH
        JE MULTIPLICATION
        
        CMP AX, 2FH
        JE DIVISION
        
        
        ADDITION: 
            
            MOV AL, IS_NEGATIVE_A
            MOV BL, IS_NEGATIVE_B
            
            CMP AL, BL
            JE CALL_ADD
        
            JMP CALL_SUB
        
        SUBTRACTION: 
            MOV AL, IS_NEGATIVE_A
            MOV BL, IS_NEGATIVE_B
            
            CMP AL, BL
            JE CALL_SUB
            
            JMP CALL_ADD
        
        CALL_ADD:
            CALL ADD_NUMBERS
            
            MOV AL, IS_NEGATIVE_A
            MOV IS_NEGATIVE_ANSWER, AL
             
            JMP SHESH
        
        CALL_SUB: 
            CALL MINUS_NUMBERS  
            
            MOV AX, NUMBER_A
            MOV BX, NUMBER_B
            
            MOV CL, IS_NEGATIVE_A
            MOV IS_NEGATIVE_ANSWER, CL
            
            CMP AX, BX
            JG SHESH
                       
                       
            SUB CL, 30H
            MOV CH, 1H
            SUB CH, CL
            ADD CH, 30H
            MOV IS_NEGATIVE_ANSWER, CH
            
            JMP SHESH
                
        MULTIPLICATION:
            MOV AX, NUMBER_A
            MOV BX, NUMBER_B
            MUL BX
            MOV ANSWER, AX
                               
            MOV AL, IS_NEGATIVE_A
            MOV BL, IS_NEGATIVE_B
            
            MOV CL, 30H
            MOV IS_NEGATIVE_ANSWER, CL
            
            CMP AL, BL
            JE SHESH
            
            MOV CL, 31H
            MOV IS_NEGATIVE_ANSWER, CL
              
            JMP SHESH
        
        DIVISION: 
        
            MOV AX, NUMBER_A
            MOV DX, 0H
            
            MOV BX, NUMBER_B
            
            CMP BX, 0H
            JE UNDEFINED  
    
            DIV BX
            MOV ANSWER, AX
            
            
            MOV AL, IS_NEGATIVE_A
            MOV BL, IS_NEGATIVE_B
            
            MOV CL, 30H
            MOV IS_NEGATIVE_ANSWER, CL
            
            CMP AL, BL
            JE SHESH
            
            MOV CL, 31H
            MOV IS_NEGATIVE_ANSWER, CL
              
            JMP SHESH
        
        UNDEFINED:    
            MOV AX, 1H
            MOV UNDEFINED_FLAG, AX
            
        
        SHESH:                      
    
        
         
        RET
    ENDP CALCULATE
    
    
    
    
       
       
    
    PRINT PROC
    
        MOV BX, NUMBER_A
        MOV CL, IS_NEGATIVE_A
        CALL PRINT_NUMBER
        
        
        MOV CX, OPERATOR
        CALL PRINT_OPERATOR
                           
                           
        MOV BX, NUMBER_B     
        MOV CL, IS_NEGATIVE_B
        CALL PRINT_NUMBER
        
        
        MOV CX, OPERATOR_EQUAL
        CALL PRINT_OPERATOR
        
        
        CMP UNDEFINED_FLAG, 1H
        JE PRINT_UNDEFINED 
        
        MOV BX, ANSWER 
        MOV CL, IS_NEGATIVE_ANSWER
        CALL PRINT_NUMBER
        
        JMP DONE_PRINTING
        
        PRINT_UNDEFINED:
            LEA DX, UNDEFINED_MESSAGE
            MOV AH, 9
            INT 21H
            
            CALL PRINT_NEWLINE
        
        DONE_PRINTING:
        
        RET
    ENDP PRINT
    
                   
                   
                   
    
    
    ;NUMBER IN BX
    ;SIGN IN CL
    
    PRINT_NUMBER PROC 
        
        
        MOV AH, 2
        
        MOV DL, 05BH
        INT 21H
        
        MOV DL, 20H
        INT 21H
        
        
        ;PRINTING SIGN 
        CMP BX, 0H
        JE LOAD_DATA
        
        CMP CL, 31H
        JNE LOAD_DATA  
    
        MOV DL, 2DH
        INT 21H
        
            
        LOAD_DATA:
                                
            MOV DX, 0H
            MOV AX, BX
            MOV BX, 0AH 
            
            MOV CNT, DX             
                        
        ;PRINTING THE VALUE
        
        ; DX:AX E VALUE
        ; BX E DIVISOR
        ; DX E REMAINDER, AX E QUOIENT
        
        
        PRINTER_LOOP:
            DIV BX
            
            PUSH DX
            INC CNT
            
            CMP AX, 0H
            JE PRINT_NOW
            
            MOV DX, 0H
            JMP PRINTER_LOOP
        
        PRINT_NOW:  
        
            CMP CNT, 0H
            JE OUT_OF_PRINT_NOW
            
            POP DX
            
            MOV AH, 2 
            ADD DL, 30H
            INT 21H
            
            DEC CNT
            JMP PRINT_NOW
           
        OUT_OF_PRINT_NOW:
           
        MOV AH, 2
        
        MOV DL, 20H
        INT 21H
        
        MOV DL, 05DH
        INT 21H
        
        MOV DL, 20H
        INT 21H 
        
        
        RET
    ENDP PRINT_NUMBER
    
               
               
               
               
    
       
       
    ;OPERATOR LOADED IN CX
    PRINT_OPERATOR PROC
        
        MOV AH,2
        
        MOV DL, 05BH
        INT 21H
        
        MOV DL, 20H
        INT 21H
        
        MOV DL, CL
        INT 21H
        
        MOV DL, 20H
        INT 21H
        
        MOV DL, 05DH
        INT 21H
        
        MOV DL, 20H
        INT 21H 
        
        
        RET
    ENDP PRINT_OPERATOR
    
       
                          
                          
    
    INPUT PROC  
           
        CALL NUMBER_INPUT
        
        MOV NUMBER_A, BX
        MOV IS_NEGATIVE_A, CL
        
        CALL PRINT_NEWLINE  
          
          
          
        CALL OPERATOR_INPUT
        
        MOV CH, 0H
        MOV OPERATOR, CX  
        
        MOV CL, 0CDH
        MOV OPERATOR_EQUAL, CX
        
        CALL PRINT_NEWLINE
        
        
        
        CALL NUMBER_INPUT    
        
        MOV NUMBER_B, BX
        MOV IS_NEGATIVE_B, CL
        
        CALL PRINT_NEWLINE 
        
        
           
        RET
        ENDP INPUT
                          
    
    
    
    
    OPERATOR_INPUT PROC
                          
        LEA DX, ASK_OPERATOR
        MOV AH, 9
        INT 21H                  
                  
        MOV AH, 1 
        INT 21H      
                  
        TAKE_INPUT:   
            
            CMP AL, 2BH
            JE GET_OUT2 
            
            CMP AL, 2DH
            JE GET_OUT2 
            
            CMP AL, 2AH
            JE GET_OUT2 
        
            CMP AL, 2FH
            JE GET_OUT2  
            
            CALL PRINT_NEWLINE 
            
            CMP AL, 71H
            JE RETURN
            
            LEA DX, VALID_OPERATOR
            MOV AH, 9
            INT 21H
            
            RETURN:
                MOV AH, 4CH
                INT 21H          
        
        GET_OUT2: 
            MOV CL, AL
                          
        RET
    ENDP OPERATOR_INPUT
    
    
    
                          
                          
    
    NUMBER_INPUT PROC
                 
        
        LEA DX, ASK_NUMBER
        MOV AH, 9
        INT 21H         
                 
        ;BX HAS THE NUMBER
        ;CL HAS THE SIGN
        
        MOV BX, 0H
        MOV CL, 30H
        
        MOV AH, 1
        INT 21H
        
        CMP AL, 2DH
        JNE TAKE_NUMBER
        
        MOV CL, 31H
        INT 21H
        
        TAKE_NUMBER:
        
            CMP AL, 0DH
            JE GET_OUT
            
            CMP AL, 30H
            JL ANOTHER_INPUT
            
            CMP AL, 39H
            JG ANOTHER_INPUT
            
            SUB AL, 30H
            MOV CH, AL
            
            MOV AX, BX
            MOV BX, 0AH
            MUL BX
            
            MOV DH, 0
            MOV DL, CH
            
            ADD AX, DX 
            MOV BX, AX
            
            ANOTHER_INPUT:
                MOV AH, 1
                INT 21H
                
                JMP TAKE_NUMBER
                 
        GET_OUT:
        
        RET
    ENDP NUMBER_INPUT   
                        
                        
          
                        
       
    ; CHANGE DX, AH FIRST
    
    PRINT_DEBUG PROC
        
        CALL PRINT_NEWLINE
        
        PUSH DX 
        PUSH AX
        
        LEA DX, DEBUG
        MOV AH, 9
        INT 21H
        
        POP AX
        POP DX
        
        CALL PRINT_NEWLINE
        
        RET
    ENDP PRINT_DEBUG   
         
          
          
          
    
    ;CHANGE DX, AH FIRST      
          
    PRINT_NEWLINE PROC
        
        PUSH DX
        PUSH AX
        
        LEA DX, NEWLINE
        MOV AH, 9
        INT 21H
        
        POP AX
        POP DX
        
        RET
    ENDP PRINT_NEWLINE
       
       
       
       
       
    
    END
