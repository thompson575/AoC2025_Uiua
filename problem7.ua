# DAY 7: Laboratories
#
# Beam leaves S travelling downward and splits when it hits ^ e.g.
# .......S.......
# .......|.......
# ......|^|......
# ......|.|......
#
# ==== PART 1 ================================================
# How many splits before reaching the bottom?
#
# Grid Size R rows, C columns
C ← 141
R ← 142
# ==== FUNCTIONS =============================================
# Read Grid and add a bottom row of ^s and flatten
Read ← ♭ ˜⊂ ▽ C @^ ⊜∘ ⊸(¬ ∊ "\n\r") &fras
# index cell [r c] into the flat array
Index ← ≡(+ ×C °⊟ ♭)
# Add a | at given position in the flat array
MarkCell ← ⍜↻ (⊂ @| ↘₁)
# Add a beam ... a series of | stopping when hits a ^
AddBeam ← ◌ ⍢(+C ⟜MarkCell) (≠ @^ ⊡)
# Find Index where a new beam starts to the right of ^
FindRight ← ⊸(+₁ Index +₁ ⊚ ⧈(≍ "|^." ⊏[1 4 5] ♭) 2_3 ↯ R_C)
# Find Index where a new beam starts to the left of ^
FindLeft ← ⊸(-₁ Index +₁ ⊚ ⧈(≍ "|^." ⊏[1 4 3] ♭) 2_3 ↯ R_C)
# Extend paths to the left and right
ExtendBeam ← ◌ ⍥(⊙AddBeam ⊃↘₁⊢) ⊸⧻ ⊂ ⊙FindLeft FindRight
#
# ==== SOLUTION ==============================================
# Read the initial grid, flatten, start beam below S
AddBeam +C ⊸(⊚ =@S) Read "data/day7.txt"
# Extend the beam paths (R+1)/2 times
⍥ExtendBeam ⌈ ÷₂ +₁ R
# Discard added row then Count places where beam | hits a splitter ^
# Print the number of splits & keep the completed grid for part 2
⊸(&p /+ ♭ ⧈(≍ "|^"♭) 2_1) ↯ R_C
#
# ==== PART 2 ================================================
# Count number of paths taken by beam
# Easiest way is to work up from the botton row
#
# ==== FUNCTIONS =============================================
# lowest row containing a zero count
ZeroRow ← /↥ ⊡₀ ⍉ ▽ =₀ ⊡₂ ⊸⍉
# calculate paths into a given location
NPaths  ← ⊢ ⊡₂ ⍉ ▽ = ⊙⊸(⊡₁ ⍉)
# Update the count
UpDate  ← ⊂ ⊃(↙ 2|+ ⊃(NPaths -₁|NPaths +₁) ⊡₁)
# Split array into  current row, rows below and rows above
Split   ← ∩₃(°□) ⊃(⊡₁|⊣|⊢) ⊜□ +₁ +⊃(=|×₂ >) ⊙(⊡₀ ⊸⍉)
# Update Paths into the zero row
Paths   ← ⍆ ⊂₃ ⊸(≡UpDate ⊙¤) Split ⊸ZeroRow
#
# ==== SOLUTION ==============================================
# locations where | hits ^ in the Part 1 grid
≡(˜⊂ 0) ⊚ ⧈(≍ "|^" ♭) 2_1
# Append bottom row with counts of 1 & dummy top row
⊂ [¯1 ¯1 0] ˜⊂ ≡(˜⊂ 1 ⊂ R) ⇡ C
# Work upward combining path counts when they merge
/↥ ⊡₂ ⍉ ⍥Paths 70
