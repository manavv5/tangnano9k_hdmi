# 01 Solid colour

Fills a 640x480 HDMI screen with one colour. Brings up the PLL, video timing and TMDS output.

I tested red, green and blue first, then orange and purple out of curiosity. Any 24-bit hex colour can be used.

## Run

1. In Gowin IDE, create a project for GW1NR-LV9QN88PC6/I5 (device version C).
2. Add `common/vga_timing.v`, `common/tmds.v`, `common/hdmi_tx.v`, `top.v` and `tn9k.cst`.
3. Set `top` as the top module.
4. Synthesize, place and route, then program.

Change the value of `pixel` in `top.v` to try other colours.

## Output on TV

| Red | Green | Blue |
|---|---|---|
| ![Red](photos/red_solid_color.jpeg) | ![Green](photos/green_solid_color.jpeg) | ![Blue](photos/blue_solid_color.jpeg) |

| Orange | Purple |
|---|---|
| ![Orange](photos/orange_solid_color.jpeg) | ![Purple](photos/purple_solid_color.jpeg) |
