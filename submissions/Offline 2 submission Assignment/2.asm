.MODEL SMALL
           
           
.STACK 1H
           
           
.DATA      

    NL EQU 0AH
    LF EQU 0DH
    NEWLINE DB NL, LF, '$'
    
    MSG1 DB 'INPUT YOUR PASSWORD: $'  
    MSG2 DB 'YOUR PASSWORD: $'
    MSGO1 DB 'VALID PASSWORD. $'
    MSGO2 DB 'INVALID PASSWORD. $'
    
    PASSWORD DB 100 DUP('$') 
    
    UC DB 0
    LC DB 0
    NM DB 0


.CODE
MAIN PROC     
    
    MOV AX, @DATA
    MOV DS, AX
    
    
    LEA DX, MSG1
    MOV AH, 9
    INT 21H    
    
                
    ;TAKING INPUT
    MOV BX, OFFSET PASSWORD
    MOV CX, 100
    
    INPUT:
        MOV AH, 1
        INT 21H
        
        CMP AL, 0DH
        JE PRINT
        
        
        MOV [BX], AL
        INC BX
        
        LOOP INPUT
    
   
    PRINT:
        
        ;PRINTING NEWLINE
        LEA DX, NEWLINE
        MOV AH, 9
        INT 21H          
        
        
        ;PRINTING GIVEN PASSWORD
        LEA DX, MSG2
        MOV AH, 9
        INT 21H
        
        LEA DX, PASSWORD
        INT 21H
        
        LEA DX, NEWLINE
        INT 21H
    
    
    
    MOV BX, OFFSET PASSWORD
    
    CHECK:
        
        MOV AL, [BX]
        
        CMP AL, '$'
        JE EXIT_CHECK
        
                     
        LOWER_CASE:
            CMP AL, 'a'
            JL UPPER_CASE
            
            CMP AL, 'z'
            JG LOOP_CONTINUE
            
            MOV LC, 1
            JMP LOOP_CONTINUE
        
        UPPER_CASE:          
            CMP AL, 'A'
            JL NUMBER_CHECK
            
            CMP AL, 'Z'
            JG LOOP_CONTINUE
            
            MOV UC, 1
            JMP LOOP_CONTINUE
        
        NUMBER_CHECK:  
            CMP AL, '0'
            JL LOOP_CONTINUE
            
            CMP AL, '9'
            JG LOOP_CONTINUE
            
            MOV NM, 1
        
        LOOP_CONTINUE:
            INC BX
            JMP CHECK     
    
    
    EXIT_CHECK:
        MOV CL, 1
        
        CMP CL, LC
        JNE INVALID
        
        CMP CL, UC
        JNE INVALID
        
        CMP CL, NM
        JNE INVALID
        
        JMP VALID            
                

    VALID:
        LEA DX, MSGO1
        MOV AH, 9
        INT 21H
        JMP EXIT

    
    INVALID:
        LEA DX, MSGO2
        MOV AH, 9
        INT 21H
        JMP EXIT
         
         
    EXIT:    
        MOV AH, 4CH
        INT 21H
    
ENDP
    END MAIN