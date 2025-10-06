.MODEL SMALL

.STACK 1H

.DATA

    NL EQU 0AH
    LF EQU 0DH
    
    NEWLINE DB LF, NL, '$'           
    MSG1 DB 'ENTER THE 1ST NUMBER: $'
    MSG2 DB 'ENTER THE 2ND NUMBER: $'
    MSG3 DB 'ENTER THE 3RD NUMBER: $'                
                                  
    MSGO1 DB 'THE FIRST NUMBER: $'
    MSGO2 DB 'THE SECOND NUMBER: $'
    MSGO3 DB 'THE THIRD NUMBER: $'
    
                                          
    ANS1 DB 'ALL THE NUMBERS ARE SAME. $' 
    ANS2 DB 'THE LARGEST OF THE THREE NUMBER IS: $'  
    
    A DB ?
    B DB ?
    C DB ?



.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX
                        
              
              
    ;TAKING FIRST NUMBER
    LEA DX, MSG1
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV A, AL 
    
    ;PRINTING NEWLINE
    LEA DX, NEWLINE 
    MOV AH, 9
    INT 21H   
    
              
              
    ;TAKING SECOND NUMBER
    LEA DX, MSG2
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV B, AL 
    
    ;PRINTING NEWLINE
    LEA DX, NEWLINE 
    MOV AH, 9
    INT 21H   
    
    
              
              
    ;TAKING THIRD NUMBER
    LEA DX, MSG3
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV C, AL    
    
    ;PRINTING NEWLINE
    LEA DX, NEWLINE 
    MOV AH, 9
    INT 21H   
    
    
    
      
    
    ;PRINTING NEWLINE
    LEA DX, NEWLINE 
    MOV AH, 9
    INT 21H  
    
            
            
    
    ;PRINTING THE FIRST NUMBER 
    LEA DX, MSGO1
    MOV AH, 9
    INT 21H 
    
    MOV DL, A
    MOV AH, 2
    INT 21H
      
    
    ;PRINTING NEWLINE
    LEA DX, NEWLINE 
    MOV AH, 9
    INT 21H  
    
            
            
    
    ;PRINTING THE SECOND NUMBER 
    LEA DX, MSGO2
    MOV AH, 9
    INT 21H  
    
    MOV DL, B
    MOV AH, 2
    INT 21H
      
    
    ;PRINTING NEWLINE
    LEA DX, NEWLINE 
    MOV AH, 9
    INT 21H  
    
            
            
    
    ;PRINTING THE THIRD NUMBER 
    LEA DX, MSGO3
    MOV AH, 9
    INT 21H  
    
    MOV DL, C
    MOV AH, 2
    INT 21H
      
    
    ;PRINTING NEWLINE
    LEA DX, NEWLINE 
    MOV AH, 9
    INT 21H  
    
    
    
    ;COMPARISON
    
    CASE:
        MOV AL, A
        MOV BL, B
        MOV CL, C
        
        CMP AL, BL
        
        
        JE AEB
        JG AGB
        JL ALB
    
        AEB:  
            CMP AL, CL
            JE ALL_EQUAL       
            JG ANSWER  
            
            MOV AL, CL ;ELSE EXCHANGE AL, CL 
            JMP ANSWER
            
        AGB: 
            CMP AL,CL
            JE ANSWER
            JG ANSWER  
                      
            MOV AL, CL ;ELSE EXCHANGE AL, CL 
            JMP ANSWER
            
        
        ALB:         
            MOV AL, BL
            CMP AL, CL
            JE ANSWER
            JG ANSWER   
            
            MOV AL, CL ;ELSE EXCHANGE AL, CL 
            JMP ANSWER
        
         
        ALL_EQUAL:    
            LEA DX, NEWLINE
            MOV AH, 9
            INT 21H      
                   
                   
            LEA DX, ANS1
            MOV AH, 9
            INT 21H  
            
            JMP EXIT
        
        
        ANSWER:
            MOV CL, AL
            
                   
            LEA DX, NEWLINE
            MOV AH, 9
            INT 21H      
                     
            LEA DX, ANS2
            MOV AH, 9
            INT 21H
            
            MOV DL, CL
            MOV AH, 2
            INT 21H
                      
                   
                   
        
        EXIT:
            MOV AH, 4CH
            INT 21H
    
ENDP
    END MAIN