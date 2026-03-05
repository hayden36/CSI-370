extern ExitProcess : PROC
extern askForSquareNumber : PROC
extern displayBoard : PROC
extern displayMessage : PROC
extern clearScreen : PROC
extern displayPlayerWinMessage : PROC

.DATA
boardState BYTE 9 dup(0)
currentPlayer BYTE "X"
playerInput BYTE 0
squareOccupiedMessage BYTE "Square already occupied.",0
tieGameMessage BYTE "Tie game!",0

.CODE
asmMain PROC

mainLoop:
	lea rcx, boardState
	call displayBoard

	lea rcx, currentPlayer
	call askForSquareNumber
	mov playerInput, al

checkOccupiedSquare:
	lea rsi, boardState
	movzx rcx, playerInput
	mov al, [rsi + rcx]

	; if we did `test 0, al`, bitwise AND
	; would return a 0 even if the square is taken
	test al, al

	; if not zero, square is taken
	jnz handleOccupiedSquareError

updateBoardWithNewMove:
	; update the boardState array
	call clearScreen
	movzx rax, [playerInput]	; move input into al (zero-extend to rax)
	mov bl, [currentPlayer]		; move the current team to bl
	mov [rsi + rax], bl			; update the array based on playerInput index

checkWinConditions:
	lea rsi, boardState
	mov rbx, [rsi + rax]
	mov bl, currentPlayer

	; Win logic modifed from https://alxmjo.com/tic-tac-toe-assembly
	checkRowOne:
	cmp bl, boardState[0]	; Compare bl with  first square on the board
	jne checkRowTwo			; The two squares are not the same, check the second row
	cmp bl, boardState[1]	; The first square matches the current player, check the second square
	jne checkRowTwo			; Second square and player do not match, start checking the second row
	cmp bl, boardState[2]	; First and second square are the same, check the third one
	jne checkRowTwo			; The squares do not match
	jmp playerHasWon		; The squares all match. Jump to the label to print the win message.

	checkRowTwo:
	cmp bl, boardState[3]
	jne checkRowThree
	cmp bl, boardState[4]
	jne checkRowThree
	cmp bl, boardState[5]
	jne checkRowThree
	jmp playerHasWon

	checkRowThree:
	cmp bl, boardState[6]
	jne checkCol1
	cmp bl, boardState[7]
	jne checkCol1
	cmp bl, boardState[8]
	jne checkCol1
	jmp playerHasWon

	checkCol1:
	cmp bl, boardState[0]
	jne checkCol2
	cmp bl, boardState[3]
	jne checkCol2
	cmp bl, boardState[6]
	jne checkCol2
	jmp playerHasWon

	checkCol2:
	cmp bl, boardState[1]
	jne checkCol3
	cmp bl, boardState[4]
	jne checkCol3
	cmp bl, boardState[7]
	jne checkCol3
	jmp playerHasWon

	checkCol3:
	cmp bl, boardState[2]
	jne checkDiag1
	cmp bl, boardState[5]
	jne checkDiag1
	cmp bl, boardState[8]
	jne checkDiag1
	jmp playerHasWon

	checkDiag1:
	cmp bl, boardState[0]
	jne checkDiag2
	cmp bl, boardState[4]
	jne checkDiag2
	cmp bl, boardState[8]
	jne checkDiag2
	jmp playerHasWon

	checkDiag2:
	cmp bl, boardState[2]
	jne checkEmpty
	cmp bl, boardState[4]
	jne checkEmpty
	cmp bl, boardState[6]
	jne checkEmpty
	jmp playerHasWon

	checkEmpty:
	cmp boardState[0], 0
	je swapCurrentPlayer
	cmp boardState[1], 0
	je swapCurrentPlayer
	cmp boardState[2], 0
	je swapCurrentPlayer
	cmp boardState[3], 0
	je swapCurrentPlayer
	cmp boardState[4], 0
	je swapCurrentPlayer
	cmp boardState[5], 0
	je swapCurrentPlayer
	cmp boardState[6], 0
	je swapCurrentPlayer
	cmp boardState[7], 0
	je swapCurrentPlayer
	cmp boardState[8], 0
	je swapCurrentPlayer
	jmp tieGame

swapCurrentPlayer:
	; swap the current player
	; could maybe use https://en.wikipedia.org/wiki/XOR_swap_algorithm?
	mov bl, currentPlayer		; moved already from above
	cmp bl, "X"					; Test if current player is X to swap player
	je switchToPlayerO
	jne switchToPlayerX
	jmp endGame
playerHasWon:
	lea rcx, boardState
	call displayBoard
	lea rcx, currentPlayer
	call displayPlayerWinMessage
	jmp endGame
tieGame:
	lea rcx, boardState
	call displayBoard
	lea rcx, tieGameMessage
	call displayMessage
	jmp endGame

switchToPlayerO:
	mov currentPlayer, "O"
	jmp mainLoop
switchToPlayerX:
	mov currentPlayer, "X"
	jmp mainLoop

handleOccupiedSquareError:
	call clearScreen
	lea rcx, squareOccupiedMessage
	call displayMessage

	jmp mainLoop

endGame:

call ExitProcess
asmMain ENDP
END