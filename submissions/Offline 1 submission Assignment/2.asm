.MODEL SMALL                    ;CODE SIZE


.STACK 1H                       ;STACK SIZE


.DATA                           ;SAVED DATA
              
    LF EQU 0DH
    NL EQU 0AH
	
	NEWLINE DB NL, LF, '$' 
	PRINT DB NL, LF, 'THE UPPER CASE LETTER: $' 
	MSGI DB 'ENTER AN UPPER CASE LETTER: $'
	MSGO1 DB NL, LF, 'ITS PREVIOUS LETTER IN LOWER CASE: $' 
	MSGO2 DB NL, LF, '1S COMPLEMENT OF THE UPPER CASE LETTER: $'
	
	C DB ?     
     
.CODE                           ;CODE SEGMENT

MAIN PROC                       ;MAIN PROCEDURE
    
    MOV AX, @DATA               ;LOADING DATA SEGMENT
    MOV DS, AX      
              
              
              
    ;TAKING INPUT          
    LEA DX, MSGI
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV C, AL          
              
    
    ;PRINTING NEWLINE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
    LEA DX, NEWLINE
    MOV AH, 9
    INT 21H              
    
    
    ;PRINTING UPPER CASE CHARACTER
    LEA DX, PRINT
    MOV AH, 9
    INT 21H
    
    MOV DL, C
    MOV AH,2
    INT 21H    
    
               
    ;PRINTING PREVIOUS LOWER CASE CHARACTER
    LEA DX, MSGO1
    MOV AH, 9
    INT 21H
            
    MOV DL, C
    SUB DL, 1
    ADD DL, 20H
    MOV AH,2
    INT 21H    
    
    
    ;PRINTING ONE'S COMPLEMENT
    LEA DX, MSGO2
    MOV AH, 9
    INT 21H
    
    MOV DL, C
    NEG DL
    SUB DL, 1
    MOV AH,2
    INT 21H      
    
    
              
    
    MOV AH, 4CH                 ;RETURN OF PROCEDURE
    INT 21H 
    
ENDP                            ;END OF PROCEDURE
    END MAIN                    ;END OF CODE