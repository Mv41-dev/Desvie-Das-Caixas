Dungeon Tileset 16x16 and 32x32 with Autotile
=============================================

Stone dungeon walls, floors and 16 props, at 16x16 and 32x32, with a 16-tile autotile wall set.

Contents:
- sheets/dungeon_16x16.png and sheets/dungeon_32x32.png (8 x 6 grid, no spacing, no margin)
- 16 wall autotiles (4-bit mask), 4 floors, 4 floor details (crack, moss, grate, puddle)
- solid wall, stairs down, stairs up, void
- 16 props: doors, chests, torch, barrel, crate, skull, bones, key, coins, potion, lever, spikes, banner, pot
- single/ holds every tile as its own PNG, manifest.json lists every name and position

All PNGs are RGBA with hard edges (no anti-aliasing, alpha only 0 or 255).
Scale by whole numbers with nearest-neighbour filtering to keep pixels sharp.

Autotile rules (4-bit, cardinal)
Each autotile is named *_auto_NN where NN is a mask made by adding:
  1 if the tile above is the same kind, 2 if the tile to the right is, 4 if the tile below is, 8 if the tile to the left is.
Example: a piece with neighbours above and to the right uses mask 1 + 2 = 3, so *_auto_03.
On the sheet the 16 pieces sit in mask order, 0 to 15, in the top two rows (row 1: 0 to 7, row 2: 8 to 15).
Any two pieces whose shared sides agree (both connected or both open) line up pixel for pixel: this is tested
for every pair by the generator's self-check.
This is a 16-piece pipe-style set: it draws corridors, wall lines and rivers one tile wide. It is not a
blob set and has no pieces for the edges of wide filled rooms or lakes. The solid tile (wall_solid or
water_full) is only for solid blocks with no visible edge. scene.png shows an example map built from these tiles.

Licence: see LICENSE.txt (use in any project, commercial included; do not resell the assets).

How it was made: Made by code, not by an AI image model. Every pixel is drawn by a deterministic procedural generator with fixed palettes and a fixed seed. The generator code was written with AI assistance. No AI-generated images, no audio.
