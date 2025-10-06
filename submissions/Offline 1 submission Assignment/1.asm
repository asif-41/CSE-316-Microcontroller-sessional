.MODEL SMALL                    ;CODE SIZE


.STACK 1H                       ;STACK SIZE


.DATA                           ;SAVED DATA
     
    LF EQU 0DH
    NL EQU 0AH  
    
    MSGI1 DB 'ENTER X: $'
    MSGI2 DB NL, LF, 'ENTER Y: $'
                                
    MSGO1 DB NL, LF, 'X - 2Y: $'
    MSGO2 DB NL, LF, '25 - (X+Y): $'
    MSGO3 DB NL, LF, '2X - 3Y: $'
    MSGO4 DB NL, LF, 'Y - X + 1: $'  
                       
    NEWLINE DB NL,LF, '$'
    PRX DB NL, LF, 'X: $'
    PRY DB NL, LF, 'Y: $'
            
            
    X DB ?
    Y DB ?
    Z DB ?
            
     
.CODE                           ;CODE SEGMENT

MAIN PROC                       ;MAIN PROCEDURE
    
    MOV AX, @DATA               ;LOADING DATA SEGMENT
    MOV DS, AX      
            
            
    ;INPUT OF X
    LEA DX, MSGI1
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV X, AL
    SUB X, 48    
           
           
    ;INPUT OF Y
    LEA DX, MSGI2
    MOV AH, 9
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV Y, AL
    SUB Y, 48
    
             
    ;PRINTING NEWLINE                
    LEA DX, NEWLINE
    MOV AH, 9
    INT 21H
                    
    
    ;PRINTING X       
    LEA DX, PRX
    MOV AH, 9
    INT 21H
    
    MOV CL, X
    ADD CL, 48
    MOV DL, CL
    MOV AH, 2
    INT 21H  
    
    
    ;PRINTING Y
    LEA DX, PRY
    MOV AH, 9
    INT 21H
               
    MOV CL, Y
    ADD CL, 48
    MOV DL, CL
    MOV AH, 2
    INT 21H        
                        
            
    ;PRINTING NEWLINE                
    LEA DX, NEWLINE
    MOV AH, 9
    INT 21H
                 
                        
    ;PRINTING X-2Y                   
    MOV AL, X
    SUB AL, Y
    SUB AL, Y
    ADD AL, 48  
    MOV Z, AL
    
    LEA DX, MSGO1
    MOV AH, 9
    INT 21H
    
    MOV AH, 2
    MOV DL, Z
    INT 21H     
                 
                        
    ;PRINTING 25-(X+Y)              
    MOV AL, 25
    SUB AL, X
    SUB AL, Y
    ADD AL, 48  
    MOV Z, AL
    
    LEA DX, MSGO2
    MOV AH, 9
    INT 21H
    
    MOV AH, 2
    MOV DL, Z
    INT 21H    
                 
                        
    ;PRINTING 2X-3Y              
    MOV AL, X 
    ADD AL, X
    SUB AL, Y 
    SUB AL, Y
    SUB AL, Y
    ADD AL, 48  
    MOV Z, AL
    
    LEA DX, MSGO3
    MOV AH, 9
    INT 21H
    
    MOV AH, 2
    MOV DL, Z
    INT 21H     
                 
                        
    ;PRINTING Y-X+1                  
    MOV AL, Y
    SUB AL, X
    ADD AL, 1
    ADD AL, 48  
    MOV Z, AL
    
    LEA DX, MSGO4
    MOV AH, 9
    INT 21H
    
    MOV AH, 2
    MOV DL, Z
    INT 21H
    
           
           
    MOV AH, 4CH                 ;RETURN OF PROCEDURE
    INT 21H 
    
ENDP                            ;END OF PROCEDURE
    END MAIN                    ;END OF CODE