import glob, os, re

for f in sorted(glob.glob('rooms/*.asm')):
    with open(f, 'r', encoding='latin1') as fp:
        text = fp.read()
    
    idx = text.find('DEFM')
    if idx == -1:
        continue
    cname_line = text[idx:text.find('\n', idx)]
    m = re.search(r'[\'"]([^\'"]+)[\'"]', cname_line)
    cname = m.group(1).strip() if m else os.path.basename(f)
    
    after = text[idx:]
    tiles = re.findall(r'DEFB\s+([0-9]+)\s*,', after)
    if len(tiles) >= 8:
        attrs = [int(x) for x in tiles[:8]]
        bg_paper = (attrs[0] >> 3) & 7
        bg_ink = attrs[0] & 7
        cr_attr = attrs[2]
        cr_paper = (cr_attr >> 3) & 7
        cr_ink = cr_attr & 7
        
        layout_text = text[:idx]
        layout_defs = re.findall(r'DEFB\s+([0-9,\s]+)', layout_text)
        layout_bytes = []
        for d in layout_defs:
            layout_bytes.extend([int(x.strip()) for x in d.split(',') if x.strip().isdigit()])
        
        counts = [layout_bytes.count(a) for a in attrs]
        
        print(f"{cname:28} | BG attr={attrs[0]:2} (Paper={bg_paper}, Ink={bg_ink}) | Crumble attr={cr_attr:3} (Paper={cr_paper}, Ink={cr_ink}) count={counts[2]}")
