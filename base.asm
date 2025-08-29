IDEAL
MODEL small
STACK 100h
DATASEG






;	 $#$#$#$#$#$#$#$#$#$#$#$#$#$
;	 #WELCOME TO BONG- The Game#
;	 $#$#$#$#$#$#$#$#$#$#$#$#$#$
;   	#/\/\/\/\/\/\/\/\/\\#
;   	$This Game was made $                    
;   	#By Eyal Angel(2020)#
;   	@, it's Called Bong @
;   	@And It's My First  @ 
;   	#Project            #
;   	$/\/\/\/\/\/\/\/\/\\$
;   	#$#$#$#$#$#$#$#$#$#$#









;###Game Vars###
screen_width dw 319;the screen's width
screen_height dw 199;the screen's height
x dw 30;left bat's-x
y dw 120;left bat's-y
x_2 dw 274;right bat's x-cord
y_2 dw 30;right bat's y cord
x_3 dw ? ;bong's(The ball's) x-cord
y_3 dw ? ;bong's(The ball's) y-cord
wid dw ? ;The word that is used to save the progress of the width of the square drawn at "draw_square"
highet dw ? ;The word that is used to save the progress of the height of the square drawn at "draw_square"
box1_h dw 33 ;height of the bats
box1_w dw 4;width of the bats
bong_color db 7;bong's color
bg_color db 4; background's color
bat_color db 7;the color of the bats
dir db 1; the movmoent direction of the left bat
dir_2 db 2; the movmoent direction of the right bat
dir_3 db ?; the movmoent direction of the bong
vel dw 2; the velostiy of all
bong_wid dw 4; the width and the height of the bong 
bong_stuck dw 0;a var that indicates if the left bat has hit an edge if stuck =1 if not =0
bong_stuck2 dw 0;a var that indicates if the right bat has hit an edge if stuck =1 if not =0
auto db 1;a var that indicates if the bats should move automaticly if so auto =1 and if manual is so auto =0
score1 dw 0;The Score Of The Left Player
score2 dw 0;The Score Of The Right Player

;###Audio Vars###
;---Audio For star wars ---
;notes dw 8172, 6118, 4072, 4571, 4850, 5423, 3051
;time_cycle db 10, 10, 10, 50, 50, 10, 10, 10, 50, 30, 10, 10, 10, 50, 30, 10, 10, 10, 50
;note_order dw 0, 0, 0, 1, 2, 3, 4, 5, 6, 2, 3, 4, 5, 6, 2, 3, 4, 3, 5
notes dw 18356, 17292, 16344, 15495, 14550, 13714, 12969, 12300, 11584, 10847, 10286, 9700, 9178, 8646, 8172, 7697, 7275, 6857, 6484, 6118, 5764, 5423, 5120, 4850, 4571, 4307, 4072, 3836, 3626, 3418, 3233, 3051, 2875, 2711, 2560, 2420, 2281, 2153, 2032;do it according to hz #######strength####
time_cycle db 10, 10, 10, 20, 10, 10, 20, 10, 10, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30,    20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30,     10, 10, 10, 10, 10, 10, 10, 10, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 30, 10, 10, 10, 10, 10, 10, 10, 40,     15, 8, 20, 15, 8, 20, 15, 8, 20, 15, 8, 30, 20, 10, 10, 10, 20, 20, 10, 10, 10, 20, 20, 20, 10, 10, 10, 20, 10, 10, 30, 10, 40, 20, 10, 20, 20, 20, 10, 10, 20, 30, 20, 10, 20, 20, 30, 10, 20, 30, 20, 10, 20, 20, 20, 10, 10, 20, 30, 20, 10, 20, 10, 10, 20, 30, 40, 20, 10, 20, 20, 20, 10, 10, 20, 30, 20, 10, 20, 20, 30, 10, 20, 30, 20, 10, 20, 20, 20, 10, 10, 20, 20, 10, 20, 10, 20, 20, 10  ;1= 1/30 of a second that the sound is played
time_cycle_2 db 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30   ,20, 10, 20, 20, 20, 20, 20, 30,           20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30, 20, 10, 20, 20, 20, 20, 20, 30,       20, 10, 20, 10, 60, 120
note_order dw 25, 25, 28, 27, 23, 23, 25, 25, 28, 27, 23,     32, 28, 30, 27, 28, 25, 27, 23    ,32, 28, 30, 27, 28, 27, 25, 23,     35, 31, 33, 30, 31, 30, 28, 26     , 35, 31, 33, 30, 31, 30, 28, 27    , 4, 9, 14, 19, 15, 10, 5, 0,   15, 11, 13, 10, 11, 8, 10, 6,       15, 11, 13, 10, 11, 10, 8, 6    ,15, 11, 13, 10, 11, 8, 10, 6,       15, 11, 13, 10, 11, 10, 8, 6      ,15, 11, 13, 10, 11, 8, 10, 6,       15, 11, 13, 10, 11, 10, 8, 6     ,15, 11, 13, 10, 11, 8, 10, 6,       15, 11, 13, 10, 11, 10, 8, 7,    8, 8, 8, 8, 10, 11, 10, 8, 7,    3, 7, 8, 3, 8, 10, 6, 10, 11, 6, 11, 12,      13, 13, 13, 13, 8, 13, 11, 11, 11, 6, 11,    13, 13, 13, 13, 9, 13, 13, 13, 13, 12,     13, 16, 15, 11, 13, 13, 16, 15, 11,     13, 16, 15, 13, 13, 11, 8, 11,    13, 16, 15, 11, 13, 13, 16, 15, 11, 13, 16, 15, 16, 18, 11, 20, 18,    13, 16, 15, 11, 13, 13, 16, 15, 11, 13, 16, 15, 13, 13, 11, 8, 11, 13, 16, 15, 11, 13, 13, 16, 15, 11, 11, 13, 16, 15, 11, 13  
note_order_2 dw 32, 28, 30, 27 ,28, 25, 27, 23,     32, 28, 30, 27, 28, 27, 25, 23,    35, 31, 33, 30, 31, 28, 30, 26     ,35, 31, 33, 30, 31, 30, 28, 26      ,35, 31, 33, 30, 31, 28, 30, 26      , 35, 31, 33, 30, 31, 30, 28, 26,    38, 34, 36, 33, 34 , 31, 33, 29     ,38, 34, 36, 33, 34 , 31
cycle db 0;The Time Passed Since Note Has Been Played
note_i dw 0;The Index(in the note_order array) of The Note Playing At The Moment 
note_len dw 285;223;The Length Of The Melody (0-11)
stoped db 0 ;var that is how much time is left for the speaker to be shut down between notes

;###Screen Vars###
opening_screen db 'start.bmp',0;Opening Screen
inst_screen db 'ins.bmp',0;instructions screen
lwon_screen db 'lwon.bmp',0;left Player won screen
rwon_screen db 'rwon.bmp',0;left Player Left screen
filehandle dw ?;idk
Header db 54 dup (0);idk
Palette db 256*4 dup (0);idk
ScrLine db 320 dup (0);idk
ErrorMsg db 'Error', 13, 10 ,'$';idk


CODESEG



;###Image Opening Procs ###
proc OpenFile
	; Open file
	mov ah, 3Dh
	xor al, al
	int 21h
	jc openerror
	mov [filehandle], ax
	ret
	openerror :
		mov dx, offset ErrorMsg
		mov ah, 9h
		int 21h
		ret
endp OpenFile

proc ReadHeader
	; Read BMP file header, 54 bytes
	mov ah,3fh
	mov bx, [filehandle]
	mov cx,54
	mov dx,offset Header
	int 21h
	ret
endp ReadHeader

proc ReadPalette
	; Read BMP file color palette, 256 colors * 4 bytes (400h)
	mov ah,3fh
	mov cx,400h
	mov dx,offset Palette
	int 21h
	ret
endp ReadPalette

proc CopyPal
	; Copy the colors palette to the video memory
	; The number of the first color should be sent to port 3C8h
	; The palette is sent to port 3C9h
	mov si,offset Palette
	mov cx,256
	mov dx,3C8h
	mov al,0
	; Copy starting color to port 3C8h
	out dx,al
	; Copy palette itself to port 3C9h
	inc dx
	PalLoop:
		; Note: Colors in a BMP file are saved as BGR values rather than RGB .
		mov al,[si+2] ; Get red value .
		shr al,2 ; Max. is 255, but video palette maximal
		; value is 63. Therefore dividing by 4.
		out dx,al ; Send it .
		mov al,[si+1] ; Get green value .
		shr al,2
		out dx,al ; Send it .
		mov al,[si] ; Get blue value .
		shr al,2
		out dx,al ; Send it .
		add si,4 ; Point to next color .
		; (There is a null chr. after every color.)
		loop PalLoop
		ret
endp CopyPal

proc CopyBitmap
	; BMP graphics are saved upside-down .
	; Read the graphic line by line (200 lines in VGA format),
	; displaying the lines from bottom to top.
	mov ax, 0A000h
	mov es, ax
	mov cx,200
	PrintBMPLoop :
		push cx
		; di = cx*320, point to the correct screen line
		mov di,cx
		shl cx,6
		shl di,8
		add di,cx
		; Read one line
		mov ah,3fh
		mov cx,320
		mov dx,offset ScrLine
		int 21h
		; Copy one line into video memory
		cld ; Clear direction flag, for movsb
		mov cx,320
		mov si,offset ScrLine
		rep movsb ; Copy line to the screen
					 ;rep movsb is same as the following code :
					 ;mov es:di, ds:si
					 ;inc si
					 ;inc di
					 ;dec cx
					 ;loop until cx=0
		pop cx
		loop PrintBMPLoop
		ret
endp CopyBitmap

proc draw_pic;Draws A Picture
	call OpenFile
	call ReadHeader
	call ReadPalette
	call CopyPal
	call CopyBitmap
	ret
endp draw_pic






;###Normal Procs###




proc delay;makes delay of 1/30 seconds(if cpu speed is 1mhz)
	mov ax,0
	add_time:
		inc ax
		cmp ax,16500;1/30 of a sec
		jne add_time
	ret
endp delay
proc check_hit; checks is the y-cord of the bong is inbetween the bat's range
	cmp [dir_3],1
	je ru
	cmp [dir_3],3
	je rd
	cmp [dir_3],2
	je lu
	cmp [dir_3],4
	je ld
	ru:; checks if bong's y is under right bat's top when it's moving to top right
		mov ax,[y_3]
		add ax,[bong_wid]
		sub ax,[vel]
		cmp ax,[y_2]
		jnl checkb_right
		ret
	rd:; checks if bong's y is under right bat's top when it's moving to bottom right
		mov ax, [y_3]
		add ax,[bong_wid]
		add ax,[vel]
		cmp ax,[y_2]
		jnl checkb_right
		ret
	lu:; checks if bong's y is under left bat's top when it's moving to top left
		mov ax,[y_3]
		add ax,[bong_wid]
		sub ax, [vel]
		cmp ax, [y]
		jnl checkb_left
		ret
	ld:; checks if bong's y is under left bat's top when it's moving to bottom left
		mov ax,[y_3]
		add ax,[bong_wid]
		add ax, [vel]
		cmp ax, [y]
		jnl checkb_left
		ret
	checkb_left:; checks if bong's y is over left bat's bottom when it's moving to left
		mov bx, [y]
		add bx,[box1_h]
		sub ax,[bong_wid]
		cmp ax,bx 
		jnl return
		mov ax,[x_3]
		add ax,[vel]
		cmp ax,[x]
		jl return
		sub [dir_3],1
		ret
		
	checkb_right:; checks if bong's y is over right bat's bottom when it's moving to right
		mov bx,[y_2]
		sub ax,[bong_wid]
		add bx,[box1_h]
		cmp ax, bx
		jnl return
		mov ax,[x_3]
		add ax,[bong_wid]
		sub ax,[vel]
		cmp ax,[x_2]
		jnl return
		add [dir_3],1
		ret
	return:
		ret
endp check_hit
proc update_bong;manages the bong - decides its location and draws it with draw_square 
	push [y];start - erasing last bong
	push [x]
	mov ax, [y_3]
	mov [y],ax
	mov ax, [x_3]
	mov [x],ax
	
	mov ax,[bong_wid]
	mov bx,[bong_wid]
	mov cl,[bg_color]
	call draw_square
	pop [x]
	pop [y];end - erasing last bong  
	
	
	cmp [dir_3],1
	je right_up
	cmp [dir_3],3
	je right_down
	cmp [dir_3],2
	je left_up
	cmp [dir_3],4
	je left_down
	right_up:;checks if bong is past the right bat's x-cord when moving right and up
		mov ax, [vel]
		add ax,[bong_wid]
		add ax,[x_3]
		cmp ax,[x_2]
		jl continue
		call check_hit
		jmp continue
		
	right_down:;checks if bong is past the right bat's x-cord when moving right and down
		mov ax, [vel]
		add ax,[bong_wid]
		add ax,[x_3]
		cmp ax,[x_2]
		jl continue
		call check_hit
		jmp continue
		
	left_up: ;checks if bong is behind the left bat's x-cord when moving left and up
		mov ax,[x_3]
		sub ax,[x]
		sub ax,[box1_w]
		cmp ax,[vel]
		jnl continue
		call check_hit
		jmp continue
	left_down:;checks if bong is behind the left bat's (x-cord +  bat's width) when moving left and down
		mov ax,[x_3]
		sub ax,[x]
		sub ax,[box1_w]
		cmp ax,[vel]
		jnl continue
		call check_hit
		jmp continue
		
		
		
	continue:
		cmp [dir_3],1
		je top
		cmp [dir_3],2
		je top
		cmp [dir_3],3
		je bottom
		cmp [dir_3],4
		je bottom
		
		top:;checks if bong is gitting the top of the screen
			mov ax,[y_3]
			cmp ax,[vel]
			jnl finaly
			add [dir_3],2
			jmp finaly
			
		bottom:;checks if bong is gitting the bottom of the screen
			mov ax,[screen_height]
			sub ax,[y_3]
			sub ax,[bong_wid]
			cmp ax,[vel]
			jnl finaly
			sub [dir_3],2
			jmp finaly
			
			
		
	finaly:; decides what to add to the bong's x-cord and y-cord
		cmp [dir_3],1
		je mov_right_up
		cmp [dir_3],3
		je mov_right_down
		cmp [dir_3],2
		je mov_left_up
		cmp [dir_3],4
		je mov_left_down
			
		
		
	mov_right_up:;moves right and up
		mov ax,[vel]
		add [x_3],ax
		sub [y_3],ax
		jmp draw_bong
	mov_right_down:;moves right and down
		mov ax,[vel]
		add [x_3],ax
		add [y_3],ax
		jmp draw_bong
	mov_left_up:;moves left and up
		mov ax,[vel]
		sub [x_3],ax
		sub [y_3],ax
		jmp draw_bong
	mov_left_down:;moves left and down
		mov ax,[vel]
		sub [x_3],ax
		add [y_3],ax
		jmp draw_bong
	draw_bong:; draws bong after deciding where
		push [y]
		push [x]
		mov ax, [y_3]
		mov [y],ax
		mov ax, [x_3]
		mov [x],ax
		
		mov ax,[bong_wid]
		mov bx,[bong_wid]
		mov cl,[bong_color]
		call draw_square
		pop [x]
		pop [y]
		ret
endp update_bong
proc move;decides what would happen to the bat-which direction it will move 
	
	cmp [dir],1
	je check_down
	cmp [dir],2
	je check_up
	ret
	check_down:;checks if bat can go down

		mov ax,[y]
		add ax, [box1_h]
		mov bx,[screen_height]
		sub bx,ax
		cmp bx,[vel]
		jnl go_down
		mov [bong_stuck],1
		ret
	go_down:;moves bat down
		mov ax,[box1_w]
		mov bx,[vel]
		mov cl,[bg_color]
		call draw_square;erases the pixels that the bat was at
		
		mov ax,[vel]
		add [y],ax
		mov ax,[box1_w]
		mov bx,[box1_h]
		mov cl,[bat_color]
		call draw_square
		ret
	check_up:;checks if bat can go up
		mov ax,[y]
		cmp ax, [vel]
		jnl go_up
		mov [bong_stuck],1
		ret
	go_up:;moves bat up
		mov ax,[vel]
		sub [y],ax
		mov ax,[box1_h]
		add [y],ax
		mov ax,[box1_w]
		mov bx,[vel]
		mov cl,[bg_color]
		call draw_square;erases the pixels that the bat was at
		
		mov ax,[box1_h]
		sub [y], ax
		mov ax,[box1_w]
		mov bx,[box1_h]
		mov cl,[bat_color]
		call draw_square
		ret
endp move
proc draw_square;put in width, color and height of square = square drawen when top left point is ([x],[y])
	mov si,0
	mov di,0
	mov [wid],ax;ax = width
	mov [highet],bx; bx = height
	mov al,cl
	draw_pix:
		mov bh,0h
		mov cx, [x];x = x 
		mov dx,[y]; y = y
		mov ah,0ch
		int 10h
		inc si
		inc [x]
		cmp si,[wid];check if ended a line
		jl draw_pix
		sub [x],si
		mov si,0
		inc [y]
		inc di
		cmp di,[highet];check if done
		jl draw_pix
		sub [y],di
	ret
endp draw_square
proc check_if_stuck;checks if the bat is stuck
	cmp [bong_stuck],1
	je stuck_up
	ret
	stuck_up:;if bong is stuck check if bong if is stuck up 
		cmp [dir],1
		je stuck_down;check if stuck down
		mov[dir],1
		mov [bong_stuck],0
		ret
	stuck_down:;move up
		mov [dir],2
		mov [bong_stuck],0
		ret
endp check_if_stuck
proc show_bats; draws bongs to screen at the start of screens 
	mov ax,[box1_w]
	mov bx,[box1_h]
	mov cl,[bat_color]
	call draw_square;call draw Proc for the left bat-in start pos
	push [y]
	mov ax,[y_2]
	mov [y],ax
	push [x]
	mov ax,[x_2]
	mov [x],ax
	mov ax,[box1_w]
	mov bx,[box1_h]
	mov cl,[bat_color]
	call draw_square;call draw Proc for the right bat-in start pos
	pop [x]
	pop [y]
	ret
endp show_bats
proc change_freq; put in bx the note
	add di,di;array is dw so index must be multiplied
	mov bx,[word ptr notes +di]
	mov al, 0B6h; send control word to change frequency
	out 43h, al
	mov ax, bx
	out 42h, al ; Sending lower byte
	mov al, ah
	out 42h, al ; Sending upper byte
	in al, 61h;stop speaker
	and al, 11111100b
	out 61h, al
	mov [stoped],5
	ret
	
endp change_freq
proc play_sound
	in al, 61h;use speakers
	or al, 00000011b
	out 61h, al

	ret
endp play_sound
proc get_cycle
	mov di,[note_i]
	cmp [note_i], 223 ;checks if should use array 1 or not
	jnle other_array
	mov bl,[time_cycle + di];moves the index of the note cycle time that should play to bl
	ret
	other_array:
		sub di,223 
		mov bl, [time_cycle_2 + di];moves the index of the note cycle time that should play to bl
		mov di,[note_i]
		ret
endp get_cycle
proc get_note; get note index in di 
	cmp di, 223;checks if should use array 1 or not
	jnle other_array2
	add di, di
	mov di,[word ptr note_order +di];moves the index of the note that should play to di
	ret
	other_array2:
		sub di,223 
		add di,di 
		mov di,[word ptr note_order_2 +di];moves the index of the note that should play to di
		ret
endp get_note
start:
	;###startup -start###
	mov ax, @data
	mov ds, ax
	
	mov ax, 13h ;Graphic Mode
	int 10h
	
	
	
	mov dx, offset opening_screen;set the photo that will be drawen to the starting screen 
	call draw_pic; draw the starting screen
	intro:;The main loop Of The Starting And End AND Instruction Screens
		call delay
		cmp [auto],0;checks if bongs should be manual or auto
		je dont_check
		call check_if_stuck;checks if bongs are stuck
		dont_check:
			call move;call draw Proc for the left bat
		
		;### Moves Bats###
		mov ax,0
		mov al,[dir]
		push ax;save the dir of the left bat in the stack
		
		mov al,[dir_2]
		mov [dir],al;use the right bat's dir in the same move Proc by replacing the left bat's dir with it
		
		push [y]; save the left bat's y-cord in stack
		
		mov ax,[y_2]
		mov [y],ax;use the right bat's y in the same move Proc by replacing the left bat's y with it
		
		push [x]; save the left bat's x-cord in stack
		
		mov ax,[x_2]
		mov [x],ax;use the right bat's x in the same move Proc by replacing the left bat's x with it
		push [bong_stuck]
		mov ax,[bong_stuck2]
		mov [bong_stuck],ax
		cmp [auto],1
		jne dont_check2
		call check_if_stuck
		
		mov al,[dir]
		mov [dir_2],al
		dont_check2:
			call move;call draw Proc for the right bat
		mov ax,[bong_stuck]
		mov [bong_stuck2],ax
		pop [bong_stuck]
		mov ax,[y]
		mov [y_2],ax
		pop [x];return values
		pop [y];return values
		pop ax;return values
		mov [dir],al;return values
			
		;### Keyboard Input###
		mov ah, 1;start
		int 16h
		jz intro;if no key is pressed jump to main
		mov ah, 0 ; there is a key in the buffer, read it and clear the buffer
		int 16h;end of getting keyboard
		
		cmp [auto],1
		je maybe_play
		;instructions screen keyboard input:
		cmp al,32; if space is pressed
		je start_speakers
		cmp al,119;if W is clicked
		je dir_up_
		cmp al,115
		je dir_down_;if S is clicked
		cmp al,113
		je dir_stop_;if q is clicked
		second_check_:;check what key the right player is hitting
			;105,107
			cmp al,105 ;if i is clicked
			je dir_up2_
			cmp al,107
			je dir_down2_ ;if k is clicked
			cmp al,112
			je dir_stop2_;if p is clicked
			cmp al,27;if ESC is clicked
			je stop1
			jmp intro
			stop1:
				call stop
			dir_up2_:;change right bat direction to up
				mov [dir_2],2
				jmp intro
			dir_down2_:;change right bat direction to down
				mov [dir_2],1
				jmp intro
			dir_stop2_:;change right bat direction stay in place
				mov [dir_2],0
				jmp intro
		jmp intro
		dir_up_:;change left bat direction to up
			mov [dir],2
			jmp second_check_
		dir_down_:;change left bat direction to down
			mov [dir],1
			jmp second_check_
		dir_stop_:;change left bat direction stay in place
			mov [dir],0
			jmp intro
	
		maybe_play:;opening screen keyboard input:
			cmp al,112;check if pressing p
			je start_speakers
			cmp al,105;chekc if i is pressed
			je instructions
		jmp intro
		instructions:;
				mov dx, offset inst_screen;set the photo that will be drawen to the instructions screen 
				call draw_pic; draws The Pic
				;inits the bats' vars
				mov [dir],0
				mov [dir_2],0
				mov [auto],0
				call show_bats;draws bats
				jmp intro
	start_speakers:;Starts The Speakers
		mov [note_i],0;start song from first note
		mov [cycle],0; start song from first cycle of note
		in al, 61h;use speakers
		or al, 00000011b
		out 61h, al
		
		mov di,[word ptr note_order];get first note index in notes
		call change_freq; play note
	restart:;round loop of game, loops every round
		;###Makes Screen Blue###
		mov ax,320
		mov bx,200
		push [x]
		mov [x],0
		mov [y],0
		mov cl,[bg_color]
		call draw_square
		pop [x]
		
		;starts game by moving the Bats And The Bong to their original state
		mov [dir], 0
		mov [dir_2],0
		mov [dir_3], 2
		mov [y_2], 99
		mov [x_3],154 
		mov [y_3], 99
		mov [y],99
		call show_bats;draws bats
		jmp main;jumps to game's main loop

		;###startup - end###
		victory_l:;Left Player Has Won
			in al, 61h;stops speaker
			and al, 11111100b
			out 61h, al
			
			mov dx, offset lwon_screen;sets the photo that will be drawen to the left player won screen 
			call draw_pic; draws pic
			call show_bats;shows bats
			mov [score1],0;sets score to 0
			mov [score2],0;sets score to 0
			mov [auto],0;sets the bats to manual,(without this line of code the game had a bug at the end of a game idk y)
			call intro;jumps to end screen main loop
		victory_r:;Right Player Has Won
			in al, 61h;stops speaker
			and al, 11111100b
			out 61h, al
			
			mov dx, offset rwon_screen;sets the photo that will be drawen to the right player won screen 
			call draw_pic; draws pic
			call show_bats;shows bats
			mov [score1],0;sets score to 0
			mov [score2],0;sets score to 0
			mov [auto],0;sets the bats to manual,(without this line of code the game had a bug at the end of a game idk y)
			call intro;jumps to end screen main loop
			
			
		;###game main loop###
		
		
		main:    
			call delay;delay 1/30s
			cmp [stoped],0;checks if delay between notes is over
			je nope;continues
			dec [stoped]
			cmp [stoped],0;continues
			jne nope
			call play_sound;end of silence between notes
			nope:
				inc [cycle];goes ahead in the note's cycle
			mov al,[cycle]
			call get_cycle; gets cycle
			cmp al, bl;checks if note has been playing enough
			jne continue2; if not countinues
			mov [cycle],0;resets cycle
			inc di
			cmp [note_len],di; checks if the melody has ended
			je restart_notes ;restarts melody
			inc [note_i]
			call get_note;gets the note's index in the notes array from the order array
			call change_freq;changes freq
			jmp continue2
			restart_notes:;restarts notes
				mov [note_i],0
				mov di,[word ptr note_order]
				call change_freq
			continue2:
				call move;call draw Proc for the left bat
			mov ax,0
			mov al,[dir]
			push ax;save the dir of the left bat in the stack
			
			mov al,[dir_2]
			mov [dir],al;use the right bat's dir in the same move Proc by replacing the left bat's dir with it
			
			push [y]; save the left bat's y-cord in stack
			
			mov ax,[y_2]
			mov [y],ax;use the right bat's y in the same move Proc by replacing the left bat's y with it
			
			push [x]; save the left bat's x-cord in stack
			
			mov ax,[x_2]
			mov [x],ax;use the right bat's x in the same move Proc by replacing the left bat's x with it
			
			call move;call draw Proc for the right bat
			mov ax,[y]
			mov [y_2],ax
			pop [x];return values
			pop [y];return values
			pop ax;return values
			mov [dir],al;return values
			call update_bong;updates the bong
			
			;###Score###
			
			mov  dl, 1   ;Column
			mov  dh, 20   ;Row
			mov  bh, 0    ;Display page
			mov  ah, 02h  ;SetCursorPosition
			int  10h
			mov ax, [score1]
			add  ax, '00'
			mov  bl, 7  ;Color of the string - white
			mov  bh, 0    ;Display page
			mov  ah, 0Eh  ;Teletype
			int  10h
			
			mov  dl, 38   ;Column
			mov  dh, 20   ;Row
			mov  bh, 0    ;Display page
			mov  ah, 02h  ;SetCursorPosition
			int  10h
			mov ax, [score2]
			add  ax, '00'
			mov  bl, 7  ;Color of the string - white
			mov  bh, 0    ;Display page
			mov  ah, 0Eh  ;Teletype
			int  10h
			jmp forword;skips some labels that shouldnt run
			vl:;checkpoint to left player victory
				call victory_l
			vr:;checkpoint to right player victory
				call victory_r
			checkpoint:; A checkpoint to main
				jmp main
			left_won:;checks if left player won 5 rounds
				inc [score1]
				cmp [score1],5
				je vl
				jmp restart
			right_won:;checks if right player won 5 rounds
				inc [score2]
				cmp [score2],5
				je vr
				jmp restart
			
			forword:
				mov ax,[x_3];check if someone won
				add ax,[bong_wid]
				cmp ax,[screen_width]
				jnle left_won;restart the game if left won
				sub ax,[bong_wid]
				cmp ax, 0
				jle right_won ;restart the game if right won

			mov ah, 1;start of getting keyboard 
			int 16h
			jz checkpoint;if no key is pressed jump to main
			mov ah, 0 ; there is a key in the buffer, read it and clear the buffer
			int 16h;end of getting keyboard
			cmp al,119;if W is clicked
			je dir_up
			cmp al,115
			je dir_down;if S is clicked
			cmp al,113
			je dir_stop;if q is clicked
			cmp al,27;if ESC is clicked
			je stop
			second_check:;check what key the right player is hitting
				;105,107
				cmp al,105 ;if i is clicked
				je dir_up2
				cmp al,107
				je dir_down2 ;if k is clicked
				cmp al,112
				je dir_stop2;if p is clicked
				jmp checkpoint
				dir_up2:;change right bat direction to up
					mov [dir_2],2
					jmp checkpoint
				dir_down2:;change right bat direction to down
					mov [dir_2],1
					jmp checkpoint
				dir_stop2:;change right bat direction stay in place
					mov [dir_2],0
					jmp checkpoint
			jmp checkpoint
			dir_up:;change left bat direction to up
				mov [dir],2
				jmp second_check
			dir_down:;change left bat direction to down
				mov [dir],1
				jmp second_check
			dir_stop:;change left bat direction stay in place
				mov [dir],0
				jmp checkpoint
			stop:;end game
				mov ah, 0 ;return to text mode
				mov al, 2
				int 10h
			;###main loop-end###
		
		
exit:;exit program
	in al, 61h;stop speaker
	and al, 11111100b
	out 61h, al
	
	mov ax, 4c00h
	int 21h
END start
