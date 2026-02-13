# DAY 6: Trash Compactor
#
# Simple Arithmetic formated awkwardly e.g.
# 123 328  51 64 
#  45 64  387 23 
#   6 98  215 314
#   *   +   *   +  
# Requires the grand total of all calculations
#
# ==== PART 1 ================================================
# Interpret in columns e.g. 123 * 45 *6
# 
# ==== FUNCTIONS =============================================
# Read as strings by line
Read = ⊜∘ ⊸(¬ ∊ "\n\r") &fras 
# Parse the numbers
Parse = ⍉ ≡(⊜⋕ ⊸≠@ )  ↘₋₁
# Determine if it is an addition +=1 *=0
IsAdd = =@+ ▽ ⊸≠@  °□ ⊣
# 
# ==== SOLUTION ==============================================
# split into addition set and multiplication set & calculate
/+ ⊂≡/+ ⊙≡/× ⊃(▽|▽ ¬) ⊃(IsAdd |Parse) Read "data/day6.txt"
#
# ==== PART 2 ================================================
# Read the number vertically e.g. 1 * 24 * 356
#
# ==== FUNCTIONS =============================================
# range from two limits (inclusive)
Range ← + ⇡ ⤚(+₁ -) °⊟
# use +* to determine the column ranges for each problem
Columns ← ↘₋₁ ⍉ ⊟ ⟜(↻₁ -₂) ⊂ ⊙(+₁ ⧻) ⊸(⊚ ≠@ )
# split the columns between + & * tasks
SplitTasks ← ⊃(▽|▽ ¬) ⊃(|=@+ ▽ ⊸≠@ |Columns)
# Extract a given column range and parse the numbers
Extract ← ≡(⋕ ▽ ⊸≠@ ) ⊏ Range
#
# ==== SOLUTION ==============================================
# Read as string, split + and *, parse in cols, calculate & sum
⊃(SplitTasks ⊣|¤ ⍉ ↘₋₁) Read "data/day6.txt"
/+ ⊂ ⊃(≡(/+ Extract) ⊙◌|≡(/× Extract) ◌)