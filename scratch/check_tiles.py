import urllib.request
import re

for addr, name, fname in [(47104, "The Menagerie", "rooms/TheMenagerie.asm"), 
                          (48128, "Abandoned Uranium Workings", "rooms/AbandonedUraniumWorkings.asm")]:
    url = f"https://skoolkit.ca/disassemblies/manic_miner/asm/{addr}.html"
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    html = urllib.request.urlopen(req).read().decode('utf-8')
    print(f"=== {name} ({addr}) Tile check ===")
    
    # Extract tiles (addr + 544 to addr + 616)
    skool_bytes = []
    for m in re.finditer(r'<span id="(\d+)".*?<td class="instruction">DEFB\s+([0-9,]+)', html, re.DOTALL):
        a = int(m.group(1))
        if addr + 544 <= a < addr + 616:
            nums = [int(x) for x in m.group(2).split(',')]
            skool_bytes.extend(nums)
    print(f"Skool tiles bytes length: {len(skool_bytes)}")
    
    # Check conveyor tile specifically: offset 544 + 4*9 = 580
    print(f"Skool Conveyor tile (addr={addr+580}): {skool_bytes[36:45]}")
    
    # Check local Conveyor tile
    with open(fname, 'r') as f:
        content = f.read()
    m_local = re.search(r'Conveyor:\s*DEFB\s+([0-9,]+)', content)
    if m_local:
        local_nums = [int(x.strip()) for x in m_local.group(1).split(',')]
        print(f"Local Conveyor tile: {local_nums}")
