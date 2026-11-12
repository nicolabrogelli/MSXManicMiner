with open('scratch/Manic Miner 2.tzx', 'rb') as f:
    tzx = f.read()

name_pos = tzx.find(b'Hilfe!  Der Kong aus dem Wald   ')
room11_start = name_pos - 512
base_room0 = room11_start - 11 * 1024
r_start = base_room0 + 12 * 1024
room12 = tzx[r_start : r_start + 1024]
gg = room12[768:1024]

def mirror_byte(b):
    return int('{:08b}'.format(b)[::-1], 2)

def mirror_frame(fb):
    res = bytearray(32)
    for y in range(16):
        res[y*2] = mirror_byte(fb[y*2+1])
        res[y*2+1] = mirror_byte(fb[y*2])
    return bytes(res)

car_right_0 = gg[4*32 : 5*32]
car_right_1 = gg[5*32 : 6*32]
car_right_2 = gg[6*32 : 7*32]
car_right_3 = gg[7*32 : 8*32]

car_left_0 = mirror_frame(car_right_0)
car_left_1 = mirror_frame(car_right_1)
car_left_2 = mirror_frame(car_right_2)
car_left_3 = mirror_frame(car_right_3)

# If we arrange the 8 frames as:
# Frame 0: car_right_0
# Frame 1: car_right_1
# Frame 2: car_right_2
# Frame 3: car_right_3
# Frame 4: car_left_3
# Frame 5: car_left_2
# Frame 6: car_left_1
# Frame 7: car_left_0

print("=== Right 0 (Frame 0) ===")
for y in range(16):
    b1, b2 = car_right_0[y*2], car_right_0[y*2+1]
    print(f'{b1:08b}{b2:08b}'.replace('0', '.').replace('1', '#'))

print("\n=== Left 0 (Frame 7 - mirror of Right 0) ===")
for y in range(16):
    b1, b2 = car_left_0[y*2], car_left_0[y*2+1]
    print(f'{b1:08b}{b2:08b}'.replace('0', '.').replace('1', '#'))
