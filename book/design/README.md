# Print design
- `make_print_figures.py` draws the figures in black ink at print width.
- `build_interior.py` typesets the interior, 6 x 9 in, from `manuscript-accessible`.
- `build_cover.py [spine in inches]` draws the cover wrap. The spine defaults to 224 pages of cream book paper at 0.0025 in a page.
- `build_cover_two.py` draws the second front cover, for comparison. It has no spine or back yet.
- `finish.py` writes the three files in `../print`. It reads the spine from the same argument, for example `python3 design/finish.py 0.45`.

Needs `pip install typst pikepdf shapely matplotlib fonttools`. The typefaces in `fonts/` are open licence.
