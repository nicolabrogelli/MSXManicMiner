import urllib.request
import re

for addr, name, fname in [(47104, "The Menagerie", "rooms/TheMenagerie.asm"), 
                          (48128, "Abandoned Uranium Workings", "rooms/AbandonedUraniumWorkings.asm")]:
    url = f"https://skoolkit.ca/disassemblies/manic_miner/asm/{addr}.html"
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    html = urllib.request.urlopen(req).read().decode('utf-8')
    print(f"=== {name} ({addr}) Layout check ===")
    
    # Extract all 512 bytes of layout from skoolkit
    skool_bytes = []
    for m in re.finditer(r'<span id="(\d+)".*?<td class="instruction">DEFB\s+([0-9,]+)', html, re.DOTALL):
        a = int(m.group(1))
        if addr <= a < addr + 512:
            nums = [int(x) for x in m.group(2).split(',')]
            skool_bytes.extend(nums)
    print(f"Skool bytes length: {len(skool_bytes)}")
    
    # Read local layout
    with open(fname, 'r') as f:
        content = f.read()
    layout_match = re.search(r'Layout:\s*(.*?)(?:The\w+Tile:|\bDEFM\b)', content, re.DOTALL)
    if layout_match:
        local_lines = layout_match.group(1)
        local_bytes = []
        for line in local_lines.split('\n'):
            line = line.split(';')[0].strip()
            if line.startswith('DEFB'):
                nums = [int(x.strip()) for x in line[4:].split(',') if x.strip()]
                local_bytes.extend(nums)
        print(f"Local bytes length: {len(local_bytes)}")
        
        diffs = []
        for i in range(min(len(skool_bytes), len(local_bytes))):
            if skool_bytes[i] != local_bytes[i]:
                row = i // 32
                col = i % 32
                diffs.append((i, row, col, skool_bytes[i], local_bytes[i]))
        if diffs:
            print(f"Found {len(diffs)} differences:")
            for d in diffs:
                print(f"  idx={d[0]} (Row {d[1]}, Col {d[2]}): Skool={d[3]} vs Local={d[4]}")
        else:
            print("Layout is 100% IDENTICAL to original Spectrum!")
