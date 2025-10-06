.MODEL SMALL


.STACK 100H


.DATA
    
    LF EQU 0DH
    NL EQU 0AH          
    SPACE DB ' $'        
    COMMA DB ', $'
    NEWLINE DB LF, NL, '$'
    DEBUG DB 'EKHANE ASHE $'
    
    INP_MSG DB 'ENTER A TWO DIGIT NUMBER: $'
    
    
    CNT DW ?
    INP_NUMBER DW ?  
    INP_DIGIT DW ? 
    OUT_NUMBER DW ?   
    TEMP_FIB DW ?
    

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
        
        
        
    ;TAKING INPUT
    
    MOV BX, 2H
    MOV INP_DIGIT, BX
                     
    CALL TAKE_INPUT  
     
    MOV BX, INP_NUMBER
    MOV CNT, BX
    
    ;INPUT TAKE DONE   
                
                
    CALL PRINT_NEWLINE
    CALL PRINT_NEWLINE
                   
    
    ;PRINTING ALL FBONACCI TILL CNT               
    CALL PRINT_FIB 
    
    
    MOV AH, 4CH
    INT 21H
ENDP MAIN

                      


;   FUNCTIONS DESCRIPTION:
;
;   PRINT_NEWLINE:  PRINTS A NEWLINE 
;   PRINT_DEBUG:    PRINTS DEBUG MESSAGE
;   PRINT_SPACE:    PRINTS A SPACE
;   PRINT_NUMBER:   PRINTS A NUMBER THAT IS STORED IN OUT_NUMBER    
;   TAKE_INPUT:     TAKES NUMBER INPUT IN INP_NUMBER, DIGIT STORED IN INP_DIGIT



            
;PRINTS ALL FIBONACCI TILL CNT
PRINT_FIB PROC                
    
    
    
    MOV CX, CNT  
    MOV BX, 0H      
    
    PRINT_FIBONACCI:
        
        CMP BX, CX
        JE PRINTING_FIBONACCI_DONE    
               
        
        CMP BX, 0H
        JE PRINTING_NUMBER
               
        CALL PRINT_COMMA
                       
            PRINTING_NUMBER: 
            
                MOV DX, BX    
                CALL FIB_REC
                
                MOV BP, SP
                MOV AX, [BP - 4]
                                            
                MOV OUT_NUMBER, AX
                CALL PRINT_NUMBER
                                  
        INC BX
        JMP PRINT_FIBONACCI
                            
                            
    PRINTING_FIBONACCI_DONE:
            
    
    RET
ENDP PRINT_FIB
       
    
    
    

;PRINTS FIBONACCI OF DX 
;LOADS FIBONACI OF DX IN BX
                      
FIB_REC PROC
    
    ;   STACK STRUCTURE:  
    ;
    ;   VALUE LOCATION  
    ;
    ;   RETURN POINTER
    ;
    ;   VALUE LOCATION 
    ;
    ;   RETURN POINTER 
    ;
    ;   VALUE LOCATION
    ;
    ;   RETURN POINTER  
    
    
    PUSH 0H 
    MOV BP, SP         
    
    CMP DX, 1H
    JE LOAD_ONE
    
    CMP DX, 0H
    JE LOAD_ZERO
    
    JMP LOAD_OTHERS
              
              
    LOAD_ONE:      
        MOV AX, 1H  
        MOV [BP], AX
        JMP SHESH
    
    LOAD_ZERO:      
        MOV AX, 0H
        MOV [BP], AX
        JMP SHESH
        
    LOAD_OTHERS: 
    
        SUB DX, 1H
        CALL FIB_REC
        
        SUB SP, 4H
        
        SUB DX, 1H
        CALL FIB_REC
        
        ADD SP, 4H   
        ADD DX, 2H
        
        MOV BP, SP
        MOV AX, [BP - 4]
        ADD AX, [BP - 8]  
        MOV [BP], AX
        
                   
        JMP SHESH
        
        
    SHESH:
        ADD SP, 2H          
    
    RET
ENDP FIB_REC                       

                       
                       
      
      
                       
                       
                       
                      
                      

;PRINTS NUMBER IN OUT_NUMBER
PRINT_NUMBER PROC
          
    PUSH DX
    PUSH AX    
    PUSH CX 
    PUSH BX
    
    MOV BX, OUT_NUMBER
           
    MOV AX, BX
    MOV DX, 0H  ;NUMBER IN DX:AX
    MOV CX, 0H  ;COUNTER
    MOV BX, 0AH ;/10
    
    PRINT_NUMBER_LOOP:
        DIV BX ;QUOTIENT AX, REMAINDER DX
        
        PUSH DX           
        INC CX
        
        CMP AX, 0H
        JE PRINT_NUMBER_LOOP2
        
        MOV DX, 0H 
        JMP PRINT_NUMBER_LOOP
    
    PRINT_NUMBER_LOOP2:
        POP DX
        MOV AH, 2
        ADD DL, 30H
        INT 21H
        
        LOOP PRINT_NUMBER_LOOP2    
                
    POP BX
    POP CX
    POP AX
    POP DX
    
    RET
ENDP PRINT_NUMBER
                       
                   
;LOADS INPUT IN INP_NUMBER                      
TAKE_INPUT PROC
    
    PUSH CX
    PUSH BX
    PUSH AX
    PUSH DX
    
    LEA DX, INP_MSG
    MOV AH, 9
    INT 21H
    
    MOV CX, INP_DIGIT ;COUNT
    MOV BX, 0H ;NUMBER
    
    TAKE_INPUT_LOOP:
        MOV AX, BX
        MOV BX, 0AH 
        MUL BX
        MOV BX, AX
        
        MOV AH, 1
        INT 21H
        SUB AL, 30H
        MOV AH, 0H
        
        ADD BX, AX
        
        LOOP TAKE_INPUT_LOOP
    
    MOV INP_NUMBER, BX
    
    POP DX
    POP AX
    POP BX
    POP CX
    
    RET
ENDP TAKE_INPUT           
                       
                       
PRINT_DEBUG PROC
    CALL PRINT_NEWLINE
           
    PUSH AX
    PUSH DX
           
    MOV AH, 9
    LEA DX, DEBUG
    INT 21H
    
    POP DX
    POP AX
    
    CALL PRINT_NEWLINE

    RET
ENDP PRINT_DEBUG 


PRINT_NEWLINE PROC 
    PUSH AX
    PUSH DX
    
    MOV AH, 9
    LEA DX, NEWLINE
    INT 21H
    
    POP DX
    POP AX 
    
    RET   
    
ENDP PRINT_NEWLINE  
                                            

PRINT_SPACE PROC 
    PUSH AX
    PUSH DX
    
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    
    POP DX
    POP AX 
    
    RET   
    
ENDP PRINT_SPACE 
                                            

PRINT_COMMA PROC 
    PUSH AX
    PUSH DX
    
    MOV AH, 9
    LEA DX, COMMA
    INT 21H
    
    POP DX
    POP AX 
    
    RET   
    
ENDP PRINT_SPACE    


END

    
