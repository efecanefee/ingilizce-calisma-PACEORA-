"""PaceEmoji.ttf'yi yeniden üretir: lib/ altındaki bütün emojileri bulup
Noto Color Emoji'den yalnızca onları içeren küçük bir yazı tipi çıkarır.

Kullanım (yeni emoji eklendiğinde):
  pip install fonttools
  python tool/emoji_font.py yol/NotoColorEmoji.ttf
Kaynak: https://github.com/googlefonts/noto-emoji (2D/fonts/NotoColorEmoji.ttf)
"""
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def emoji_codepoints():
    cps = {0x200D, 0xFE0F}
    for f in (ROOT / 'lib').rglob('*.dart'):
        for ch in f.read_text(encoding='utf-8'):
            o = ord(ch)
            if (o >= 0x1F000 or 0x2600 <= o <= 0x27BF or 0x2B00 <= o <= 0x2BFF
                    or 0x2190 <= o <= 0x21FF
                    or o in (0x2122, 0x2139, 0x231A, 0x231B, 0x23F0, 0x23F3)):
                cps.add(o)
    return sorted(cps)


def main():
    src = sys.argv[1]
    cps = ','.join(f'U+{c:04X}' for c in emoji_codepoints())
    subprocess.run([
        'pyftsubset', src, f'--unicodes={cps}', '--layout-features=*',
        f'--output-file={ROOT / "assets/fonts/PaceEmoji.ttf"}',
    ], check=True)


if __name__ == '__main__':
    main()
