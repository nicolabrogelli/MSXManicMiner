from PIL import Image

im = Image.open('assets/img/mm1.jpg')
w, h = im.size

# Let's inspect mm1.jpg by saving crops or searching for saturated pixels
# Where is the playfield located in mm1.jpg?
# Let's find Willy in mm1.jpg: Willy is white/magenta
# Let's print out what mm1 looks like around known coordinates
print(f"Image is {w}x{h}")
