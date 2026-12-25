# Print design
- `make_print_figures.py` draws the figures in black ink at print width.
- `build_interior.py` typesets the interior, 6 x 9 in, from `manuscript-accessible`.
- `build_cover.py [spine in inches]` draws the cover wrap. The spine defaults to 232 pages of cream book paper at 0.0025 in a page.
- `build_cover.py` draws the cover, cream on black. For the earlier green use GROUND cmyk(82%, 36%, 62%, 59%) here and in `wing_ink.py`, with DEEP cmyk(84%, 45%, 66%, 74%). `wing_ink.py` draws its wing, stroke by stroke. `build_cover_orange.py` draws the orange cover, which is kept but not used.
- `jet_model.py` models and lights the falling jet in Blender (`pip install bpy scikit-image scipy`) and writes `figures/jet.json`, which `build_cover_orange.py` places. Set `JET_RES=2800`. Run it only to change the drawing.
- The second design, one broken wing: `JET_SCENE=wing JET_RES=2400 python3 design/jet_model.py` writes `figures/wing.json`, and `COVER_ART=wing python3 design/build_cover_orange.py` draws the whole wrap with it as `cover-orange-wing-raw.pdf`.
- `isbn.py` holds the ISBN for the copyright page and the barcode. **It is a placeholder of zeros.** Put the real number there and rebuild before printing.
- `finish.py` writes the three files in `../print`. It reads the spine from the same argument, for example `python3 design/finish.py 0.45`.

Needs `pip install typst pikepdf shapely matplotlib fonttools`. The typefaces in `fonts/` are open licence.
- `mockup.py` makes the studio picture of the standing book in Blender from an image of the front cover.
- `../figures/photos.py <folder of originals>` crops, greys and resizes the photographs into `../figures/photos`. In the manuscript a photograph is written `![caption](figures/photos/name.jpg "credit")`. To add one, put the picture there, write that line after the paragraph it belongs to, add its owner to Appendix D, rebuild, and set `PAGES` in `build_cover.py` if the page count changes.
