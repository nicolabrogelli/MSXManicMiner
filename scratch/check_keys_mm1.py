from PIL import Image

im = Image.open('assets/img/mm1.jpg')
w, h = im.size
print(f"Image size: {w}x{h}")

# In mm1.jpg, let's find the black background area:
# Let's inspect brightness across x at middle y, and across y at middle x
for y in range(0, h, 20):
    row_pixels = [im.getpixel((x, y)) for x in range(0, w, 20)]
    # count very dark pixels
    dark = sum(1 for p in row_pixels if sum(p) < 60)
    # print(f"Y={y}: dark={dark}/{len(row_pixels)}")

# In mm1.jpg, let's resize to 256x192 assuming standard aspect ratio, or find the playfield
im_small = im.resize((256, 192), Image.BILINEAR)

# Check colors in im_small at candidate positions:
# Check Row 2, Col 24..30
for r in [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]:
    for c in range(32):
        cell_pixels = [im_small.getpixel((c*8 + dx, r*8 + dy)) for dy in range(8) for dx in range(8)]
        # Brightness / saturation
        bright_pixels = [p for p in cell_pixels if max(p) > 150 and min(p) < 100]
        # If there's something bright on a dark background
        if len(bright_pixels) > 5:
            # check if it's not a known floor/wall/nasty tile
            pass
