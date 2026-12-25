#!/usr/bin/env python3
"""Shape of the prose: how paragraphs open, how long they run, how long chapters are."""
import re, glob, statistics as st, sys
show = len(sys.argv) > 1
tot = [0, 0]
for f in ["manuscript-accessible/00-front-matter.md"] + sorted(glob.glob("manuscript-accessible/part-*/*.md")) + ["manuscript-accessible/98-notes.md"]:
    ps = [p for p in re.split(r"\n\s*\n", open(f).read()) if p.strip() and p.strip()[0] not in "#|!-*"]
    L = []; hit = []
    for p in ps:
        t = re.sub(r"\[\^[\w-]+\]", "", " ".join(p.split()))
        s = re.split(r"(?<=[.!?])[\"']?\s+(?=[\"A-Z0-9])", t); w = [len(x.split()) for x in s]; L.append(sum(w))
        if len(w) >= 3 and w[0] <= 10 and st.mean(w[1:]) >= 1.3 * w[0]: hit.append(s[0])
    tot[0] += len(hit); tot[1] += len(ps)
    print(f"{f.split('/')[-1][:34]:36}{sum(L):6} words {len(ps):4} paras  mean {st.mean(L):4.0f} sd {st.pstdev(L):4.0f}  1-sentence-ish(<25w) {sum(x<25 for x in L):3}  over 110w {sum(x>110 for x in L):3}  short openers {len(hit):3}")
    if show:
        for h in hit: print("      ", h)
print("short openers", tot[0], "of", tot[1])
