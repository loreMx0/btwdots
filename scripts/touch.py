from PIL import Image

img = Image.open("my_drawing_256.png").convert("RGBA")
img = img.resize((512, 512), Image.NEAREST)   # NEAREST keeps hard pixel edges
img.save("my_drawing_512.png")
