import os

with open('scratch/Manic Miner 2.tzx', 'rb') as f:
    tzx = f.read()

name_pos = tzx.find(b'Hilfe!  Der Kong aus dem Wald   ')
room11_start = name_pos - 512
print(f"Room 11 start: {room11_start}")

base_room0 = room11_start - 11 * 1024
print(f"Base Room 0 start: {base_room0}")

for r in range(20):
    r_start = base_room0 + r * 1024
    r_name = tzx[r_start+512 : r_start+544]
    name_str = r_name.decode('latin1', errors='replace')
    print(f"Room {r:2d} (offset {r_start:5d}): '{name_str}'")
