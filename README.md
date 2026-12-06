# Assembly Pong (Bong)
A two-player Pong clone for DOS, written from scratch in 16-bit x86 assembly, with VGA graphics and a PC-speaker soundtrack.

![Two bats rally the ball across the navy court, then the right player misses and the round restarts](docs/media/gameplay.gif)

▶ [Watch a full game with sound (gameplay.mp4)](docs/media/gameplay.mp4) · [Original YouTube video](https://www.youtube.com/watch?v=FpWZ37Gi2rI)

## Table of Contents
- [Introduction](#intro)
  - [About the project](#about)
  - [What the game does](#what)
- [How to play](#play)
  - [Screens](#screens)
  - [Controls](#controls)
  - [Rules](#rules)
- [Features](#features)
  - [Pixel graphics in VGA mode 13h](#vga)
  - [A ball with four directions](#ball)
  - [Bats that keep moving](#bats)
  - [Scoring and rounds](#scoring)
  - [Music on the PC speaker](#music)
  - [Full-screen BMP screens](#bmp)
- [How it works](#how)
  - [The main loop](#loop)
  - [One `move` procedure for two bats](#move)
  - [Bouncing with plus and minus](#bounce)
  - [Playing a note](#note)
  - [Drawing a BMP](#draw-bmp)
- [Running it](#running)
- [Project structure](#structure)
- [Known issues](#issues)
- [Links](#links)

## <a name="intro"></a>Introduction
### <a name="about"></a>About the project
The game is called **Bong**. The header comment in the source puts it like this:

```asm
;   	#This Game was made #
;   	#By Eyal Angel(2020)#
;   	@, it's Called Bong @
;   	@And It's My First  @
;   	#Project            #
```

It is a single file, [`base.asm`](base.asm), of about 900 lines of 16-bit real-mode x86 assembly. It is written in Turbo Assembler's IDEAL syntax and runs as a DOS `.EXE` (in practice, inside DOSBox). There is no game engine and no library: every pixel, every key press and every note goes through BIOS interrupts or straight to the hardware ports.

In the code the ball is called "the bong", so you'll see names like `update_bong` and `bong_wid` below.

### <a name="what"></a>What the game does
Two players share one keyboard. Each controls a bat on one side of a 320×200 screen, and a small square ball flies diagonally between them, bouncing off the bats and off the top and bottom of the screen. Miss the ball and the other player scores. The first to **5** wins. A melody plays on the PC speaker the whole time.

## <a name="play"></a>How to play
### <a name="screens"></a>Screens
The game moves between four full-screen images and the court itself:

| Screen | Image file | What happens there |
|---|---|---|
| Title | `start.bmp` | Both bats bounce up and down by themselves as a demo. `P` starts a game, `I` opens the instructions. |
| Instructions | `ins.bmp` | The bats switch to manual, so both players can try their keys before playing. `Space` starts the game. |
| Court | (drawn by code) | The match. Scores are shown on the left and right edges. |
| Left won / Right won | `lwon.bmp` / `rwon.bmp` | Shown when a player reaches 5. Scores reset, and `Space` starts a rematch. |

### <a name="controls"></a>Controls
| Action | Left player | Right player |
|---|---|---|
| Move up | `W` | `I` |
| Move down | `S` | `K` |
| Stop | `Q` | `P` |
| Quit to DOS | `Esc` | `Esc` |

`Esc` works in a match and on the instructions and win screens, but not on the title screen.

You don't hold the keys. A tap sets the bat's direction, and the bat keeps moving that way until you tap another key or it reaches the edge of the screen.

### <a name="rules"></a>Rules
- Each round starts with both bats and the ball in the middle of the court, the ball heading up and to the left.
- When the ball leaves the screen on the right, the left player scores, and vice versa. Then the court is cleared and a new round begins.
- The first player to 5 points wins the match.

## <a name="features"></a>Features
> The screenshots and the video were captured by running the game in DOSBox at its default speed of 3000 cycles.

### <a name="vga"></a>Pixel graphics in VGA mode 13h
The game switches the screen to VGA mode 13h, 320×200 with 256 colours, and draws everything as filled rectangles, one pixel at a time through BIOS `int 10h`. The bats are 4×33 pixels and the ball is 4×4. To avoid flicker, nothing is redrawn that doesn't need to be: a moving bat only erases the thin strip it just left and draws the strip it moved into.

![A rally in progress: the ball in mid-court, both bats, and the score 0 to 1](docs/media/rally.png)

### <a name="ball"></a>A ball with four directions
The ball always moves diagonally, 2 pixels on each axis per frame, so it has exactly four possible directions, stored as one number in `dir_3`. Bouncing is just adding or subtracting from that number (see [Bouncing with plus and minus](#bounce)).

![The ball about to hit the right bat](docs/media/bounce.png)

### <a name="bats"></a>Bats that keep moving
Bats have a direction rather than a position target: up, down or stopped. On the title screen the same logic runs on autopilot, and when a bat hits the top or bottom of the screen its direction flips, which is what makes the bats bounce in the demo.

### <a name="scoring"></a>Scoring and rounds
Every frame, the game checks whether the ball has passed the left or right edge of the screen. If it has, the other player's score goes up, and the court resets for the next round. At 5 points the matching victory screen is loaded.

![The ball slipping past the right bat, a moment before the left player scores](docs/media/point.png)

### <a name="music"></a>Music on the PC speaker
A 285-note melody loops throughout the match. It is stored as data: a table of 39 chromatic notes from C2 (65 Hz) to D5 (587 Hz), a list of which note to play, and a list of how long to hold each one, counted in game frames. Every note starts with a 5-frame gap of silence, so repeated notes are heard as separate notes.

![Piano roll of the 285-note melody, generated from the note tables in base.asm](docs/media/melody.png)

The chart above is drawn straight from the `note_order` and `time_cycle` tables in `base.asm`.

### <a name="bmp"></a>Full-screen BMP screens
The title, instructions and win screens are 320×200 256-colour BMP files, read from disk with DOS file calls and copied into video memory, palette and all. The palette loaded with the last image also sets the colours of the court. In the standard Windows 256-colour palette, colour 4 is navy and colour 7 is silver, which matches the code's `;###Makes Screen Blue###` comment. The captures on this page use that palette.

## <a name="how"></a>How it works
### <a name="loop"></a>The main loop
Each pass of `main` is one frame:

1. `delay`: a busy-wait loop that counts to 16,500 (meant to be about 1/30 of a second).
2. Advance the music: count frames for the current note, and switch to the next note when its time is up.
3. Move the left bat, then the right bat.
4. `update_bong`: erase the ball, work out bounces, move it, draw it again.
5. Print both scores with BIOS teletype output.
6. Check whether the ball has left the screen, and score the round if it has.
7. Read the keyboard without blocking (`int 16h`, function 1) and update the bats' directions.

```asm
main:
    call delay;delay 1/30s
    ...
    call move;call draw Proc for the left bat
    ...
    call move;call draw Proc for the right bat
    ...
    call update_bong;updates the bong
```

Because the frame timing is a counting loop, the game's speed depends on how fast the CPU is. In DOSBox at the default 3000 cycles, the game runs at roughly 55 frames per second.

### <a name="move"></a>One `move` procedure for two bats
There is only one `move` procedure, and it works on the left bat's variables (`x`, `y`, `dir`). To move the right bat, the main loop pushes the left bat's values onto the stack, copies the right bat's values into those variables, calls `move` again, then copies the result back and pops the left bat's values:

```asm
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
```

The same trick is used for the ball: `draw_square` always draws at `[x],[y]`, so `update_bong` temporarily puts the ball's coordinates there.

### <a name="bounce"></a>Bouncing with plus and minus
The four directions are numbered so that a bounce is a single add or subtract:

| `dir_3` | Direction |
|---|---|
| 1 | right and up |
| 2 | left and up |
| 3 | right and down |
| 4 | left and down |

Odd numbers go right and even numbers go left, so hitting a bat flips the horizontal direction with `±1`. The numbers 1 and 2 go up and 3 and 4 go down, so hitting the top or bottom flips the vertical direction with `±2`:

```asm
top:;checks if bong is gitting the top of the screen
    mov ax,[y_3]
    cmp ax,[vel]
    jnl finaly
    add [dir_3],2
    jmp finaly
```

In `check_hit`, a hit on the right bat ends with `add [dir_3],1` (right becomes left), and a hit on the left bat with `sub [dir_3],1` (left becomes right).

### <a name="note"></a>Playing a note
The PC speaker is driven by channel 2 of the 8253 timer chip. The tone is set by sending the timer a divisor of its 1.19 MHz clock (that is what the `notes` table holds), and the speaker is switched on and off through bits 0 and 1 of port `61h`:

```asm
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
```

`change_freq` sets the new tone but leaves the speaker off and sets `stoped` to 5. The main loop counts that down and turns the speaker back on five frames later, which makes the gap between notes.

### <a name="draw-bmp"></a>Drawing a BMP
`draw_pic` opens the file and reads it in four steps: the 54-byte header, the 1,024-byte palette, then 200 rows of 320 pixels. BMP palettes are stored as blue-green-red with 8 bits per channel, while the VGA palette takes red-green-blue with 6 bits, so `CopyPal` reorders the bytes and shifts each one right by 2 before sending it to ports `3C8h`/`3C9h`. BMP rows are stored bottom to top, so `CopyBitmap` writes them into video memory at `A000h` starting from the last line.

## <a name="running"></a>Running it
You need [DOSBox](https://www.dosbox.com/) and Turbo Assembler (TASM) with its linker, TLINK.

1. Put `base.asm`, `TASM.EXE` and `TLINK.EXE` in one folder, together with the four screen images: `start.bmp`, `ins.bmp`, `lwon.bmp` and `rwon.bmp` (320×200, 256 colours).
2. In DOSBox, mount that folder and build:

   ```
   mount c path\to\folder
   c:
   tasm /zi base.asm
   tlink /v base.obj
   ```

3. Run `base`. Press `P` to play or `I` for the instructions.

If the game feels too fast or too slow, change DOSBox's speed with `Ctrl+F11` and `Ctrl+F12`, or set `cycles` in the DOSBox config.

## <a name="structure"></a>Project structure
| Path | What it is |
|---|---|
| [`base.asm`](base.asm) | The whole game: data, procedures and main loop |
| [`docs/media/`](docs/media) | Screenshots, the gameplay GIF and video, and the melody chart used in this README |

## <a name="issues"></a>Known issues
1. **The screen images aren't in the repository.** `start.bmp`, `ins.bmp`, `lwon.bmp` and `rwon.bmp` are needed to run the game but were never uploaded.
2. **A missing image isn't handled.** If a BMP can't be opened, `OpenFile` prints `Error` but `draw_pic` keeps reading from an invalid file handle.
3. **Speed depends on the CPU.** `delay` counts to a fixed number instead of reading the clock, so the game runs faster on faster machines (or higher DOSBox cycles).
4. **Image files are never closed.** `draw_pic` opens a new file handle every time a screen is shown and never closes it, so a long session keeps using up DOS file handles.
5. **The stack grows between matches.** The victory screens are entered with `call intro` and `call victory_l`/`call victory_r`, which never return, so each finished match leaves return addresses on the stack.

## <a name="links"></a>Links
[YouTube video](https://www.youtube.com/watch?v=FpWZ37Gi2rI)

[Gameplay video with sound](docs/media/gameplay.mp4)

[LinkedIn](https://www.linkedin.com/in/eyal-angel-480220227)
