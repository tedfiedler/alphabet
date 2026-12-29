rgbasm -I /opt/gb -o alphabet.o alphabet.asm
rgblink -n alphabet.sym -o alphabet.gb alphabet.o
rgbfix -v -p 0xFF alphabet.gb
