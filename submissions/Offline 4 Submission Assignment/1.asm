.MODEL SMALL


.STACK 100H


.DATA
    
    LF EQU 0DH
    NL EQU 0AH          
    SPACE DB ' $'
    NEWLINE DB LF, NL, '$'
    DEBUG DB 'EKHANE ASHE $'
    
    INP_MSG1 DB 'ENTER FIRST MATRIX: $'
    INP_MSG2 DB 'ENTER SECOND MATRIX: $'
                                  
    MAT_MSG11 DB 'ENTER (1,1): $'
    MAT_MSG12 DB 'ENTER (1,2): $'
    MAT_MSG21 DB 'ENTER (2,1): $'
    MAT_MSG22 DB 'ENTER (2,2): $' 
    PLUS DB ' + $' 
    EQUAL DB ' = $'
                             
    MAT1 DW 2 DUP ?
         DW 2 DUP ?
    MAT2 DW 2 DUP ?
         DW 2 DUP ?   

    ANSMAT DW 2 DUP ?
           DW 2 DUP ?     

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    CALL INPUT
    CALL PRINT_NEWLINE 
    
    CALL CALCULATE
    CALL PRINT   
    
    MOV AH, 4CH
    INT 21H
ENDP MAIN

       
       
       
       
;ADDS THE VALUES

CALCULATE PROC 
    
    MOV SI, OFFSET MAT1
    MOV BX, OFFSET MAT2
    MOV DI, OFFSET ANSMAT
    
    MOV CX, 02H
    
    CALCULATE_LOOP: 
        
        MOV AX, [SI]
        ADD AX, [BX]
        MOV [DI], AX
        
        MOV AX, [SI+1]
        ADD AX, [BX+1]
        MOV [DI+1], AX
        
        ADD SI, 2
        ADD BX, 2
        ADD DI, 2
        
        LOOP CALCULATE_LOOP
    
    
    RET
ENDP CALCULATE

     
     
     
     

PRINT PROC
    
    MOV SI, OFFSET MAT1
    CALL PRINT_MAT
    CALL PRINT_NEWLINE 
    
    MOV AH, 9  
    LEA DX, PLUS
    INT 21H
    
    CALL PRINT_NEWLINE
    CALL PRINT_NEWLINE
    
    
    MOV SI, OFFSET MAT2
    CALL PRINT_MAT
    CALL PRINT_NEWLINE 
    
    MOV AH, 9  
    LEA DX, EQUAL
    INT 21H
    
    CALL PRINT_NEWLINE
    CALL PRINT_NEWLINE 
    
    
    MOV SI, OFFSET ANSMAT
    CALL PRINT_MAT
    CALL PRINT_NEWLINE 
    
    
    RET
ENDP PRINT

                       
        
        
        
                       
INPUT PROC
    
    MOV BX, OFFSET MAT1
    CALL TAKE_INPUT    
    CALL PRINT_NEWLINE
    
    MOV BX, OFFSET MAT2
    CALL TAKE_INPUT
    CALL PRINT_NEWLINE
                
    RET
ENDP INPUT   
             
             
             
             


;PRINTS MATRIX AT SI
PRINT_MAT PROC 
    
    MOV CX, 02H
    
    PRINTING_LOOP:
                   
        MOV BX, [SI]
        MOV BH, 0H
        
        CALL PRINT_NUMBER
        CALL PRINT_SPACE
                      
        MOV BX, [SI+1]
        MOV BH, 0H
         
        CALL PRINT_NUMBER
        CALL PRINT_NEWLINE 
                               
        ADD SI, 2 
        LOOP PRINTING_LOOP
            
    
    RET
ENDP PRINT_MAT

            
            
            



;TAKES MATRIX INPUT IN BX
TAKE_INPUT PROC    
          
    LEA DX, MAT_MSG11
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    
    MOV AH, 0H 
    SUB AX, 30H         
    MOV [BX], AX
    
    INC BX  
    CALL PRINT_NEWLINE
          
    LEA DX, MAT_MSG12
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    
    MOV AH, 0H 
    SUB AX, 30H         
    MOV [BX], AX
    
    INC BX  
    CALL PRINT_NEWLINE
          
    LEA DX, MAT_MSG21
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    
    MOV AH, 0H  
    SUB AX, 30H        
    MOV [BX], AX
    
    INC BX  
    CALL PRINT_NEWLINE
          
    LEA DX, MAT_MSG22
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    
    MOV AH, 0H 
    SUB AX, 30H         
    MOV [BX], AX
    
    INC BX  
    CALL PRINT_NEWLINE
    
    RET
ENDP TAKE_INPUT











                       
                       


;PRINTS NUMBER IN BX
PRINT_NUMBER PROC
          
    PUSH DX
    PUSH AX    
    PUSH CX 
    PUSH BX     
           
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


END

    
