SECTION "Memory routines", ROM0
; copy bc bytes from de to hl (does nothing if bc is 0)
; changes: a, bc, de, hl
CopyBytes:
    ld a, b
    or c
    ret z
.loop
    ld a, [de]
    ld [hl+], a
    inc de
    dec bc
    ld a, b
    or c
    jr nz, .loop
    ret
