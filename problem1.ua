# DAY1: Secret Entrance
# 
# Clockface numbered 0 to 99 ... Start at 50
# Input: series of movements such as R35 L22 etc.
# 
# ==== PART 1 ================================================
# How many times do movements end at zero?
# 
# ==== FUNCTIONS =============================================
# Read input file & convert L32 to -32 R132 to +132 etc.
Read      ← ♭ ≡(×⊃(-1 ×2 = @R ↙₁|⋕ ↘₁) °□) ⊜□ ⊸(¬ ∊ "\n\r") &fras

# ==== SOLUTION ==============================================
# Add start (50) and TotalZeros exact zeros 
/+ =0 \(◿₁₀₀ +) ⊂ 50 Read "data/day1.txt"

# ==== PART 2 ================================================
# How many times do movements pass through zero?
# 
# ==== FUNCTIONS =============================================
# For each movement form the pair [start movement]
Moves      ← ⍉ ⊟ ⊸(↘₋₁\(◿₁₀₀ +) ⊂ 50)
# Does a movement (between L99 and R99) pass through zero?
IsZero     ← +⊃(≤⨬(¯|¯100) ⊸=0|≥˜- 100) °⊟
# Total number of times through zero for any sized movement
# complete rotations plus remaining movement (between L99 and R99)
TotalZeros ← + IsZero ⊂ ⊙(×⊃±(⊃◿₁₀₀(⌊÷₁₀₀)⌵)) °⊟

# ==== SOLUTION ==============================================
# Sum TotalZeros for all movements 
/+ ≡TotalZeros Moves Read "data/day1.txt"
