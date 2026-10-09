import urllib.request
import re

for addr, name in [(47104, "The Menagerie"), (48128, "Abandoned Uranium Workings")]:
    url = f"https://skoolkit.ca/disassemblies/manic_miner/asm/{addr}.html"
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    html = urllib.request.urlopen(req).read().decode('utf-8')
    print(f"=== {name} ({addr}) ===")
    target = addr + 623
    # Find all table rows
    for row in re.findall(r'<tr>\s*<td class="address-1">.*?</tr>', html, re.DOTALL):
        m = re.search(r'id="(\d+)"', row)
        if m:
            a = int(m.group(1))
            if target - 10 <= a <= target + 30:
                # clean tags
                text = re.sub(r'<[^>]+>', ' ', row)
                text = ' '.join(text.split())
                print(f"  {text}")
