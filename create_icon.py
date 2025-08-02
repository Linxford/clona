#!/usr/bin/env python3
from PIL import Image, ImageDraw, ImageFont
import os

# Create a 1024x1024 image with gradient background
img = Image.new('RGBA', (1024, 1024), (0, 0, 0, 0))
draw = ImageDraw.Draw(img)

# Draw gradient background
for y in range(1024):
    # Gradient from purple to blue
    r = int(118 + (102 - 118) * y / 1024)  # #764ba2 to #667eea
    g = int(75 + (126 - 75) * y / 1024)
    b = int(162 + (234 - 162) * y / 1024)
    draw.rectangle([(0, y), (1024, y+1)], fill=(r, g, b, 255))

# Draw rounded rectangle background
draw.rounded_rectangle([(64, 64), (960, 960)], radius=180, fill=(255, 255, 255, 30))

# Draw download arrow
arrow_color = (255, 255, 255, 240)
# Arrow shaft
draw.rectangle([(412, 300), (612, 550)], fill=arrow_color)
# Arrow head
draw.polygon([(312, 450), (512, 650), (712, 450)], fill=arrow_color)

# Draw base line
draw.rounded_rectangle([(312, 700), (712, 760)], radius=30, fill=arrow_color)

# Save the icon
os.makedirs('assets/icons', exist_ok=True)
img.save('assets/icons/app_icon.png', 'PNG')

# Create adaptive icon foreground (Android)
img_adaptive = Image.new('RGBA', (1024, 1024), (0, 0, 0, 0))
draw_adaptive = ImageDraw.Draw(img_adaptive)

# Draw download icon only
draw_adaptive.rectangle([(412, 300), (612, 550)], fill=(118, 75, 162, 255))
draw_adaptive.polygon([(312, 450), (512, 650), (712, 450)], fill=(118, 75, 162, 255))
draw_adaptive.rounded_rectangle([(312, 700), (712, 760)], radius=30, fill=(118, 75, 162, 255))

img_adaptive.save('assets/icons/app_icon_adaptive.png', 'PNG')

print("Icons created successfully!")