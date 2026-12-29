"""
sentence.py - Converts a sentence or list of words (spaces and a-z only) to a character mapping
suitable for importing to an assembly program. See alphabet.asm for more context
"""
import argparse

def convert_sentence(letter_map: dict[str, int], sentence: str) -> list[int]:
    normalized_upper = list(sentence.upper())
    char_list = [letter_map.get(char, 0) for char in normalized_upper]
    nchr = len(char_list)
    if nchr > 20:
        print(f"# Only 20 chars will fit a row on the GameBoy, you are currently at {nchr} #\n")
    return char_list

def main(sentence: str) -> list[int]:
    uc_letters = [chr(i) for i in range(65, 91)]
    uc_letter_map = {_: i + 1 for i, _ in enumerate(uc_letters)}
    uc_letter_map[' '] = 0
    return convert_sentence(uc_letter_map, sentence)


if __name__ == "__main__":
    args = argparse.ArgumentParser()
    args.add_argument("sentence")
    _input = args.parse_args()
    out = main(_input.sentence)
    print(out)
