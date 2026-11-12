import os, glob, re

os.makedirs('rooms_bw', exist_ok=True)

files = sorted(glob.glob('rooms/*.asm'))
print(f'Found {len(files)} files in rooms/')

for fpath in files:
    fname = os.path.basename(fpath)
    with open(fpath, 'r', encoding='utf-8', errors='ignore') as fp:
        lines = fp.readlines()
    
    out_lines = []
    for line in lines:
        # Check if line contains a label definition at start of line
        # e.g. "CentralCavernLayout:" or "CentralCavernTile:"
        # Avoid lines that start with comment or whitespace followed by DEFB/DEFW/DEFM
        m = re.match(r'^([a-zA-Z_][a-zA-Z0-9_]*):(.*)$', line)
        if m:
            lbl = m.group(1)
            rest = m.group(2)
            # Prefix label with BW_
            line = f'BW_{lbl}:{rest}\n'
        
        # In BorderColor line, set to 0
        if 'BorderColor' in line and 'DEFB' in line:
            line = re.sub(r'DEFB\s+\d+', 'DEFB 0', line)
        
        out_lines.append(line)
    
    out_path = os.path.join('rooms_bw', fname)
    with open(out_path, 'w', encoding='utf-8') as fp:
        fp.writelines(out_lines)
    print(f'Wrote {out_path}')
