import os, glob, re

files = sorted(glob.glob('rooms_bw/*.asm'))

for fpath in files:
    with open(fpath, 'r', encoding='utf-8', errors='ignore') as fp:
        lines = fp.readlines()
    
    new_lines = []
    found_border = False
    for line in lines:
        if 'BorderColor:' in line:
            found_border = True
            new_lines.append(line)
            continue
        if found_border and 'DEFB' in line:
            # Replace DEFB number with DEFB 0
            line = re.sub(r'DEFB\s+\d+', 'DEFB 0', line)
            found_border = False
        new_lines.append(line)
    
    with open(fpath, 'w', encoding='utf-8') as fp:
        fp.writelines(new_lines)

print("Updated BorderColor in all rooms_bw/*.asm")
