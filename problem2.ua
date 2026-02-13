# DAY2: Gift Shop
#
# Given many ranges of numbers e.g. 567-899 sum numbers within the
# ranges that are invalid?
#
# ==== PART 1 ================================================
# Invalid = number is a single repeat e.g. 123123
# 
# ==== FUNCTIONS =============================================
# Function to read input file & save range limits in a 2 column array
Read      ← ↯ ∞_2 ⊜⋕ ⊸(¬ ∊ ",-\n\r") &fras
# All values between two limits inclusive
Range     ← +⇡ ⤚(+₁ -) °⊟
# test if invalid (1) otherwise (0)
IsInvalid ← ≍ ⊃↙↘ ⌊ ÷₂ ⊸⧻ °⋕
#
# ==== SOLUTION ==============================================
# sum of all invalid 
/+ ≡(/+ ▽ ⊸≡IsInvalid Range) Read "data/day2.txt"
#
# ==== PART 2 ================================================
# Invalid = number is any repeated pattern e.g. 121212
#
# Possible numbers of parts for a given string (length > 1)
Parts     ← ▽ ⤚= ⊸⌊ ÷ ⊸(+₁ ⇡ ⌊ ÷₂) ⧻
# Split String into a given number of parts
Split     ← ⊜∘ ˜▽ ⊙÷ ⊃(+₁ ⇡)(⊙⊸⧻)
# Check if all parts are the same
AreEqual  ← /↧ ≡≍ ⊃↙₁ ↘₁
# Try all splits to see whether invalid
IsInValid ← /↥ ≡(AreEqual Split) ⊙¤ ⊸Parts °⋕
#
# ==== SOLUTION ==============================================
# Remove single digit numbers and then sum if invalid
/+ ≡(/+ ▽ ⊸≡IsInValid ▽ ⊸(>₉) Range) Read "data/day2.txt"
#
# ==== COMMENTS ==============================================
# In part 2, possible number of Parts depends only on string length
# could calculate once and look up rather than calculate each time
#