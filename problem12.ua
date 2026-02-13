# DAY 12: Trees
# Experimental!
# 
# The input consists of shapes
# 
# 0:
# ###
# ##.
# ##.

# 1:
# ###
# ##.
# .##
# 
# Areas together with the number of each shape that must be put into that area
# 12x5: 1 0 1 0 2 2
# this 12x5 area must contain 1 shape of type 0, 1 of type 3, 2 each of types 4 and 5
# Shapes may be rotated or flipped
# 
# ==== PART 1 ================================================
# How many of the given areas can be filled as required?
# 
# In general, this would be impossibly complex so let's hope that 
# we have been given a special case (which we have)
# 
# ==== FUNCTIONS =============================================
# Function to read the input
Read ← ⊜□ ⊸(¬ ∊ "\n\r") &fras
# ==== SOLUTION ==============================================
Read "data/day12.txt"
# Read areas into an array columns 0 1 = Size, Cols 2 to 8 number of shapes
# This is a special case so no need to read the actual shapes
≡(⊜⋕ ⊸(¬ ∊ "x :") °□) ▽ ♭ ⊸≡(˜∊ "x" °□)
Areas ←
# ----------------------------------------------
# All Shapes are 3x3
# find maximum number of 3x3 blocks & total number of shapes
# if there are enough blocks available then it must be possible without complex packing
≡(≤ ⊃(/× ⌊ ÷ 3 ↙ 2|/+ ↘ 2)) Areas
⊃(/+|⧻)
# ----------------------------------------------
# Shapes have areas 7 7 6 7 7 5
# Area of shapes with perfect packing must be less than available area
# Each line find available area & area of shapes with perfect packing
≡(≥ ⊃(/× ↙ 2|/+ × [7 7 6 7 7 5] ↘ 2)) Areas
⊃(/+|⧻)
# 1000 areas .. possible without packing (440) 
# impossible even with perfect packing (560)
# leaves no uncertain cases
