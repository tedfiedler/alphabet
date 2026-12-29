; alphabet.asm - 
INCLUDE "hardware.inc"          ; names for the hardware addresses

SECTION "Header", ROM0[$100]    ; the Game Boy starts running here
    jp Start
    ds $150 - @, 0              ; leave room for the cartridge header

SECTION "Tilemap", ROM0
MyRow:
    db 8, 5, 12, 12, 15, 0, 23, 15, 18, 12, 4   ; tile numbers, left to right
MyRowEnd:

SECTION "Main", ROM0
Start:
.waitVBlank
    ld a, [rLY]                 ; which screen line is being drawn?
    cp 144                      ; lines 0-143 are visible
    jr c, .waitVBlank           ; below 144: keep waiting
    xor a                       ; a = 0
    ld [rLCDC], a               ; screen off, so video memory is safe to write

    ld hl, $9800                ; clear the background map (1024 bytes)
    ld bc, 1024
.clear
    xor a                       ; Sets a = 0 
    ld [hl+], a                 ; write 0, then move hl along by one
    dec bc
    ld a, b
    or c                        ; is bc zero yet?
    jr nz, .clear

    ; copy all the letters to video memory
    ld de, LetterA              ; first byte of the first letter
    ld hl, $8010                ; tile number 1
    ld bc, LettersEnd - LetterA ; total bytes: 26 letters * 16 = 416
.copyLetters			; copy Letters A-<END> in order
    ld a, [de]
    ld [hl+], a
    inc de
    dec bc
    ld a, b
    or c                        ; is bc zero yet?
    jr nz, .copyLetters

    ; display a single tile, in this case a letter
    ; ld a, 1
    ; ld [$9800 + 1 * 32 + 3], a  ; put tile 1 (A) at row 1, column 3

    ; display a whole row of tiles
    ld de, MyRow
    ld hl, $9925 ; top left of map is $9800
    ld bc, MyRowEnd - MyRow
    call CopyBytes

    ld a, %11100100
    ld [rBGP], a                ; normal four-shade palette
    ld a, LCDC_ON | LCDC_BLOCK01 | LCDC_BG_ON
    ld [rLCDC], a               ; screen back on

.forever
    halt                        ; nothing left to do
    nop
    jr .forever

; copy bc bytes from de to hl
CopyBytes:
    ld a, [de]
    ld [hl+], a
    inc de
    dec bc
    ld a, b
    or c
    jr nz, CopyBytes
    ret

INCLUDE "letters.inc"
