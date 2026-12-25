"""Prepare the photographs for black ink. python3 figures/photos.py <folder of originals>
Only cropping, conversion to grey and resizing. Nothing in a picture is altered."""
import sys, os
from PIL import Image, ImageOps
SRC, OUT = sys.argv[1], os.path.join(os.path.dirname(os.path.abspath(__file__)), "photos"); os.makedirs(OUT, exist_ok=True)
# output name: (original, crop as fractions left top right bottom)
P = {"kano-1930-emir": ("emir0727.jpg", (0, .03, 1, 1)), "kano-1930-emirs": ("emir0732.jpg", (0, .08, 1, 1)),
     "calabar-1955-wing": ("calabar4.jpg", (.008, .035, .985, .86)), "argonaut-1954": ("argonaut.jpg", None),
     "cabin-crew-1962": ("stew.jpg", (0, .1, 1, .97)), "alia-707": ("jyado.jpg", (0, .15, 1, .97)), "calabar-1981": ("calabar737.jpg", None),
     "a310-auh": ("a310.jpg", (0, .1, 1, .97)), "dublin-1993": ("dub707.jpg", (0, .06, 1, .8)), "nationair-dc8": ("gmxq.jpg", (0, .14, 1, .82)),
     "c130": ("c130b.jpg", (0, .04, 1, .96)), "bellview-lagos": ("bellview.jpg", None), "lisa-crater": ("crater.png", None), "dc9-1997": ("yuajh.jpg", (0, .08, 1, .92)),
     "abuja-tail": ("adcsite.png", None), "dana-tail": ("dana2.png", None), "dana-recorders": ("danarec.png", None),
     "iju-memorial": ("ishaga.jpg", None), "atr-naf931": ("naf931.jpg", (0, .12, 1, .92))}
ALT = SRC + "/../t500/"      # smaller copies, used until the full size is there
for k, (f, c) in P.items():
    src = f"{SRC}/{f}" if os.path.exists(f"{SRC}/{f}") else ALT + f
    im = ImageOps.exif_transpose(Image.open(src)).convert("RGB")
    if c: w, h = im.size; im = im.crop((round(c[0] * w), round(c[1] * h), round(c[2] * w), round(c[3] * h)))
    im = ImageOps.autocontrast(im.convert("L"), cutoff=(.2, .2))
    if im.width > 1400: im = im.resize((1400, round(im.height * 1400 / im.width)), Image.LANCZOS)
    im.save(f"{OUT}/{k}.jpg", quality=93, dpi=(300, 300)); print(k, im.size)
