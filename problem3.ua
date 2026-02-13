# DAY3: Lobby
# 
# Given a long string of digits e.g. 234234234234278 make the largest 
# possible number (joltage) by picking digits but keeping their order. 
# Sum the joltages
# 
# ==== PART 1 ================================================
# Pick 2 digit numbers
# Digit 1: Exclude the last digit. First occurrence of max of remainder.
# Digit 2: Maximum of all digits after digit 1
# 
# ==== FUNCTIONS =============================================
# Read inputs as arrays of single digits
Read ← ≡(⊜⋕ +₁ ⇡ ⊸⧻) ⊜∘ ⊸(¬ ∊ "\n\r") &fras
# Position of the first selected digit. 
First ← ⊢ ⊚ = ⊸(/↥ ↘₋₁)
# Value of the second digit. 
Second ← /↥ ▽ ⊸(> ⊙(⇡ ⧻))
# Joltage from combining the two digits
Joltage ← + ⊃(×₁₀ ⊡|Second) ⊸First
# 
# ==== SOLUTION ==============================================
# sum the joltage of each line of digits
/+ ≡Joltage Read "data/day3.txt"
# 
# ==== PART 2 ================================================
# Pick 12 digit numbers
# Digit 1: Exclude the last 11 digits. First occurrence of max of remainder.
# Digit 2: Digits after digit 1. Exclude the last 10 digits. First occurrence of max of remainder.
# etc.
# Accumulate positions of selected digits in an array seeded with  [-1] 
# 
# ==== FUNCTIONS =============================================
# All values between two limits inclusive
Range ← +⇡ ⤚(+₁ -) °⊟
# Range of positions from which to choose the next digit
Limits ← ⊂ ⊃(+₁ ⊣|-13 + ∩⧻)
# Digits that fall within the limits
Available ← ⊏Range⊸Limits
# Update positions array with position of the best of the available digits
UpDate ← ⊂ ⟜(+₁ + ⊣) ⊙(⊢ ⊚ = ⊸/↥)
# position of next digit selected from those available 
NextPosition ← ⊸(UpDate ⟜Available)
# Convert the 12 digits into an integer
ToInteger ← /+ × ⊸(˜ⁿ 10 ⇡ ⧻) ⇌
# 
# ==== SOLUTION ==============================================
# accumulate the positions and sum the joltages
/+ ≡(ToInteger ⊏ ↘₁ ⍥₁₂NextPosition [¯1]) Read "data/day3.txt"
