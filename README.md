# 01 Solid colour

Fills a 640x480 HDMI screen with one colour. Brings up the PLL, video timing and TMDS output.
Main experiment was for red , green , blue (RGB) , but i also added and tested orange and purple for my curiosity 
works for every color , standard hexadecimal codes are needed .

Gowin files: `common/vga_timing.v`, `common/tmds.v`, `common/hdmi_tx.v`, `top.v`, `tn9k.cst`

Change the value of `pixel` in `top.v` to try other colours.
