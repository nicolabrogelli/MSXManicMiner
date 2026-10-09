import urllib.request
import re

addr = 45056 + 12 * 1024
url = f"https://skoolkit.ca/disassemblies/manic_miner/asm/{addr}.html"
req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
html = urllib.request.urlopen(req).read().decode('utf-8')

skool_bytes = []
for m in re.finditer(r'<span id="(\d+)".*?<td class="instruction">DEFB\s+([0-9,]+)', html, re.DOTALL):
    a = int(m.group(1))
    if addr <= a < addr + 512:
        nums = [int(x) for x in m.group(2).split(',')]
        skool_bytes.extend(nums)

with open('rooms/OreRefinery.asm', 'r') as f:
    content = f.read()

layout_match = re.search(r'OreRefineryLayout:\s*(.*?)(?:DEFM\b)', content, re.DOTALL)
local_bytes = []
if layout_match:
    for line in layout_match.group(1).split('\n'):
        line = line.split(';')[0].strip()
        if line.startswith('DEFB'):
            nums = [int(x.strip()) for x in line[4:].split(',') if x.strip()]
            local_bytes.extend(nums)

diffs = []
for i in range(min(len(skool_bytes), len(local_bytes))):
    if skool_bytes[i] != local_bytes[i]:
        row = i // 32
        col = i % 32
        diffs.append((i, row, col, skool_bytes[i], local_bytes[i]))

if diffs:
    print(f"Found {len(diffs)} layout differences:")
    for d in diffs:
        print(f"  idx={d[0]} (Row {d[1]}, Col {d[2]}): Skool={d[3]} vs Local={d[4]}")
else:
    print(f"Layout matches completely ({len(local_bytes)} bytes)!")

# Also check tiles
print("\n=== Checking tiles ===")
skool_tiles = []
for m in re.finditer(r'<span id="(\d+)".*?<td class="instruction">DEFB\s+([0-9,]+).*?<td class="comment-1"[^>]*>(.*?)</td>', html, re.DOTALL):
    a = int(m.group(1))
    if addr + 540 <= a < addr + 625:
        comment = re.sub(r'<[^>]+>', ' ', m.group(3)).strip()
        print(f"  {a} (offset {a-addr}): DEFB {m.group(2)}  ; {comment}")
