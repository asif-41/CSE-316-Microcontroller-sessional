.MODEL SMALL                    ;CODE SIZE


.STACK 1H                       ;STACK SIZE


.DATA                           ;SAVED DATA
     
    LF EQU 0DH
    NL EQU 0AH
	
	NEWLINE DB NL, LF, '$'
            
     
.CODE                           ;CODE SEGMENT

MAIN PROC                       ;MAIN PROCEDURE
    
    MOV AX, @DATA               ;LOADING DATA SEGMENT
    MOV DS, AX      
     
    
    MOV AH, 4CH                 ;RETURN OF PROCEDURE
    INT 21H 
    
ENDP                            ;END OF PROCEDURE
    END MAIN                    ;END OF CODE