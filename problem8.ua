# DAY 8: Playground
#
# Given the (x,y,z) coordinates on junction boxes e.g.
# 162,817,812
# 57,618,57
# 906,360,560
# 592,479,940
# Connect the closest pair to start a cluster
# ==== PART 1 ================================================
# Join the 1000 closest, to form into clusters
# calculate the product of the sizes of the 3 largest clusters
#
# ==== FUNCTIONS =============================================
# Read Coordinates into 3 column array
Read      ← ↯ ∞_3 ⊜⋕ ⊸(¬ ∊ ",\n\r") &fras
# Squared Distance between a pair of coordinates
Distance  ← /+ ˙× /-
# do two clusters have a common element
Intersect ← ≠ ⧻ ◴ ⟜⧻ ⊂
# Merge two intersecting clusters
Merge     ← (
  # extract & unbox first two arrays and extract the rest
  ⊃(∩°□ ⊃⊢⊣ ↙2|↘2)
  # if intersect join and deduplicate 
  ⨬(⊂ ⊙˜⊂ ∩□|⊂ □ ◴ ⊂) ◡Intersect
)
# Combine the first item with each of the others then rotate
# to move the first item to the end
Combine ← ↻₁ ⍥Merge ⊸⧻
#
# ==== SOLUTION ==============================================
# Find distance for every combination of 2 junction boxes
⍉ ˜⊂ ⍉ ⟜≡(Distance⊏) ⊙¤ ⧅< 2 ⇡ ⊸⧻ Read "data/day8.txt"
# sort and pick 1000 closest then save the ordered indexes
≡□ ⍜⍉ ↘₁ ↙ 1000 ⍆
# Combine then multiply the three largest set sizes
/× ↙₃ ⇌ ⍆ ≡(⧻ °□) ⍥Combine ⊸⧻
#
# ==== PART 2 ================================================
# Continue connecting the closest junction boxes until all in 1 cluster
# Find product of x coordinate of last two boxes to be joined
#
# ==== SOLUTION ==============================================
Read "data/day8.txt"
# pairs of junctions in order of distance as Part 1
⍜⍉ ↘₁ ⍆ ⍉ ˜⊂ ⍉ ⟜≡(Distance⊏) ⊙¤ ⧅< 2 ⇡ ⊸⧻
# join until the single set has size 1000 (total number of junction boxes)
⍢(⊙(◴ ⊂) ⊃↘₁⊡₁) (< 1000 ⧻ ◌) ⊃↘₁⊡₁
# find the numbers of the last two to join, multiply x-coordinates
/× ⊡ 0 ⍉ ˜⊏ Read "data/day8.txt" ♭ ↙ 1 ⊙◌
