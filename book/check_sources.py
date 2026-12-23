"""Check citations and punctuation in the accessible edition."""
import re, glob, os
B = os.path.join(os.path.dirname(os.path.abspath(__file__)), "manuscript-accessible")
defs, bad = {}, 0
for f in sorted(glob.glob(B + "/sources/*.md")):
    for n, l in enumerate(open(f, encoding="utf-8"), 1):
        if not l.strip() or l.startswith("#"): continue
        m = re.match(r"\[\^([\w-]+)\]: (.+)", l)
        if not m or "http" not in l: print("BAD SOURCE LINE", os.path.basename(f), n); bad += 1; continue
        if m[1] in defs: print("DUPLICATE KEY", m[1]); bad += 1
        defs[m[1]] = l
used = set()
for f in sorted(glob.glob(B + "/*.md") + glob.glob(B + "/part-*/*.md")):
    t = open(f, encoding="utf-8").read(); name = os.path.relpath(f, B)
    keys = re.findall(r"\[\^([\w-]+)\]", t); used |= set(keys)
    for k in set(keys) - set(defs): print("UNDEFINED", name, k); bad += 1
    body = re.sub(r"\[\^[\w-]+\]", "", t)
    for n, l in enumerate(body.split("\n"), 1):
        if l.startswith(("![", "|", "---")): continue
        if re.search(r"[\u2013\u2014;:'\u2019\u2018]", l) or " - " in l: print("PUNCT", name, n, l[:90]); bad += 1
    for p in re.split(r"\n\s*\n", t):
        if p.startswith(("#", "!", "|", "---", ">")): continue
        if re.search(r"\d{2,}|percent|million|billion", re.sub(r"\[\^[\w-]+\]|Chapter \d+", "", p)) and "[^" not in p:
            print("UNSOURCED?", name, p[:90].replace("\n", " ")); bad += 1
    print(f"-- {name}: {len(body.split())} words, {len(keys)} citations")
for k in sorted(set(defs) - used): print("UNUSED", k)
print("problems:", bad)
