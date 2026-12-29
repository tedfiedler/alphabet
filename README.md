# alphabet

A small Game Boy program, written in assembly, that loads the letters A-Z as
tiles and prints a line of text on the screen.

![HELLO WORLD on the Game Boy screen](hello_world.png)

## Files

| File | Purpose |
| --- | --- |
| `alphabet.asm` | Main program |
| `letters.inc` | Tile graphics for A-Z |
| `sentence.py` | Converts text into tile numbers |
| `build.sh` | Assembles, links and fixes the ROM |

## Requirements

- [RGBDS](https://rgbds.gbdev.io) (built with v1.0.4). On macOS: `brew install rgbds`
- [`hardware.inc`](https://github.com/gbdev/hardware.inc), the standard Game Boy
  hardware definitions. `build.sh` looks for it in `/opt/gb`, or you can put it
  in this directory:

  ```sh
  curl -fLO https://raw.githubusercontent.com/gbdev/hardware.inc/master/hardware.inc
  ```

- A Game Boy emulator, such as [SameBoy](https://sameboy.github.io)
- Python 3.9+, only if you want to use `sentence.py`

## Compile

```sh
sh build.sh
```

This produces `alphabet.gb` (the ROM), plus `alphabet.o` and `alphabet.sym`
(debug symbols).

## Run

Open `alphabet.gb` in your emulator. With SameBoy on macOS:

```sh
open -a SameBoy alphabet.gb
```

## Change the text

1. Convert your text to tile numbers (letters and spaces only; anything else
   becomes a space):

   ```sh
   python3 sentence.py "hello world"
   # [8, 5, 12, 12, 15, 0, 23, 15, 18, 12, 4]
   ```

2. In `alphabet.asm`, replace the numbers on the `db` line under `MyRow` with
   the output, without the brackets.
3. Rebuild.

A row is 20 tiles wide. The text starts at column 5 (`$9925`), so up to 15
characters fit as is. For longer text, start further left; `$9920` is column 0.
