# DAY 9: Movie Theatre
# Experimental!
#
# Grid pattern of tiles, given the coordinates of the red tiles e.g.
# 7,1
# 11,1
# 11,7
# 9,7
# ==== PART 1 ================================================
# Choose two red tiles as the opposite corners of a rectangle
# find area of the largest possible rectangle
#
# ==== FUNCTIONS =============================================
# Read cordinates into a 2 column array
Read  ← ↯ ∞_2 ⊜⋕ ⊸(¬ ∊ ",\n\r") &fras
# Area from two coordinates
Area ← /× +1 ⌵ /-
#
# ==== SOLUTION ==============================================
# find area for all possible combinations & pick largest
/↥ ≡(Area⊏) ⊙¤ ⧅< 2 ⇡ ⊸⧻ Read "data/day9.txt"
#
# ==== PART 2 ================================================
# Outermost red tiles define a shape within which all red tiles lie
# Find the largest rectangle with red corners that in entirely with the shape
#
# ==== FUNCTIONS AND NAMED ARRAYS ============================
# Test if grid cell is within the shape
Inside ← ≍ [0 1 0 1] > 0 + [1 0 1 0] - ▽ 2
#
# read red coordinates and save
Read "data/day9.txt"
Reds ←
# Copy first to the end and find mid-points between all pairs. Save
⧈(÷₂ /+) 2 ⊂ ⊸⊣ Reds
Mids ←
# Test if selected red tiles go outside the shape
Test ← /↥ ≡Inside Mids¤ ♭ ⍉ ⊟ ⊃/↧/↥  ˜⊏ Reds
#
# ==== SOLUTION ==============================================
# Conside the 50000 largest rectangles
↙₅₀₀₀₀ ⊏ ⍖ ⤚≡(Area⊏) ⊙¤ ⧅< 2 ⇡ ⊸⧻ Reds
# keep those inside the shape, pick the first in the list
⊢ ▽ ⊃(¬ ≡Test|≡(Area˜⊏ Reds))

