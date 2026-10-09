import urllib.request
import re

for addr, name in [(47104, "The Menagerie"), (48128, "Abandoned Uranium Workings")]:
    url = f"https://skoolkit.ca/disassemblies/manic_miner/asm/{addr}.html"
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    html = urllib.request.urlopen(req).read().decode('utf-8')
    print(f"=== {name} ({addr}) Tiles ===")
    for m in re.finditer(r'<span id="(\d+)".*?<td class="instruction">DEFB\s+([0-9,]+).*?<td class="comment-1"[^>]*>(.*?)</td>', html, re.DOTALL):
        a = int(m.group(1))
        if addr + 540 <= a < addr + 625:
            comment = re.sub(r'<[^>]+>', ' ', m.group(3)).strip()
            print(f"  {a} (offset {a-addr}): DEFB {m.group(2)}  ; {comment}")
