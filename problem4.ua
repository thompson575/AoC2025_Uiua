# DAY4: Printing Department
# 
# Given a grid of positions of rolls of paper (@) e.g.
# ..@@
# @@@.
# @@@@
# @.@@
# Forklift can access a roll provided it has <4 neighbours
#
# ==== PART 1 ================================================
# How many rolls can be accessed?
# 
# ==== FUNCTIONS =============================================
# Function to read grid as array coded @=1 else=0
Read      ← ≡(♭ ⊜(=@@) +₁ ⇡ ⊸⧻) ⊜∘ ⊸(¬ ∊ "\n\r") &fras
# Place a border of zeros around the grid
Border    ← ≡(˜⊂ 0 ⊂ 0) ˜⊂ ⟜⊂ ˜▽ 0 ⊸⧻
# Sliding window (stencil). Is roll & neighbours < 4
CanAccess ← ⧈(↧ ⊃(⊢|<₄ /+ ↘₁) ↻₄ ♭) 3_3 Border
# 
# ==== SOLUTION ==============================================
# Count how many can be accessed? 
/+ ♭ CanAccess Read  "data/day4.txt"
#
# ==== PART 2 ================================================
# Continue removing rolls until no more removals are possible.
# How many will be left?
# 
# ==== FUNCTIONS =============================================
# continue removals until cannot access any more
AllRemovals ← ◌ ⍢(⊸CanAccess -) (>₀ /+♭) ⊸CanAccess
# 
# ==== SOLUTION ==============================================
# Subtract all that can be accessed and count 
/+ ♭ - ⊸AllRemovals Read "data/day4.txt"
