# DAY 5: Cafeteria
# 
# Given ranges of fresh ingredients and values of actual ingredients e.g.
# 3-5
# 10-14
# 
# 1
# 5
# 8
# 
# ==== PART 1 ================================================
# How many actual ingredients are fresh?
# 
# ==== FUNCTIONS =============================================
# Read data and split into 2 boxed string arrays, ranges and ids
Read     ← ⊜□ +1 ⊸≡(/+ ∊ @- °□) ⊜□ ⊸(¬ ∊ "\n\r") &fras
# parse the ranges into a 2 column array and the ids into a rank 1 array
Parse    ← ⊃(≡(⋕ °□) °□ ⊣|≡(⊜⋕ ⊸(¬ ∊ @-) °□ ⊢) °□ ⊢)
# Test whether x is in range [a b]
InRange  ← ↧ ⊃(≤⊙⊢|≥⊙⊣)
# 
# ==== SOLUTION ==============================================
# count if each ingredient in any of the ranges
/+ ≡(>0 /+ ≡InRange) ⊙¤ Parse Read "data/day5.txt"
# 
# ==== PART 2 ================================================
# How many different ingredients are in the fresh ranges?
# 
# ==== FUNCTIONS =============================================
# Do two ranges have no overlap
NoOverlap ← not ↧ ⊃(/≤ ⊏ [3 0]|/≤ ⊏ [1 2]) ♭
# 
# ==== SOLUTION ==============================================
# Read, Parse and sort the ranges
⍆ ◌ Parse Read "data/day5.txt"
# Use Sliding Window (stencil) to determine when neighbours overlap
⊙↘₁ ⊸(\+ ⧈NoOverlap 2) ⊂ [0 0]
# Within an overlapping block find max and min, sum (max-min+1)
/+ +₁ /- ⍉ ⊜(⊂ /↧ ⊙/↥ °⊟ ⍉)
