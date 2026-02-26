
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV AX, 1000H
MOV DS, AX

MOV AX, 5
MOV BX, 3
ADD AX, BX

MOV CX, 2
LOOP_LABEL:
DEC CX
JNZ LOOP_LABEL

MOV SI, 2000H
MOV DI, 3000H
MOV AL, [SI]
MOV [DI], AL

PUSH AX
POP DX

CMP AX, DX
JE EQUAL

JMP END

EQUAL:
MOV BP, SP

END:
HLT

ret




