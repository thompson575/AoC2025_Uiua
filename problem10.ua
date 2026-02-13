# DAY 10: Factory
# Experimental!
# 
# Buttons switch a combination of lights on and off
# [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
# required pattern [.##.] means off-on-on-off
# (2,3) mean that button switches lights 2 & 3 (on to off or off to on) 
# Select buttons to achieve the required pattern starting from [....]
# 
# ==== PART 1 ================================================
# Find minimum presses for the required problem
# Set of distinct states after 1 press, 2 presses etc until hit the required state
# 
# ==== FUNCTIONS =============================================
# read problems into a boxed array
Read ← ⊜□ ⊸(¬ ∊ "\n\r") &fras
# Extract the target and the possible button presses
Extract ← (
  ⊜□ ⊸(¬ ∊ " [](){}")
  ⊃(∊ @# °□ ⊢
  | ↘ 1 ↘ ¯1
    ≡(□ ⊜⋕ ⊸(≠ @,) °□))
  ⊙(˜≡(↘ ¯1 °⊚ ⊂ °□)) ⟜⧻
)
# Not yet found a combinations of buttons
NoSuccess ← ¬ /↥ ˜≡≍ ◌
# Update the set of all combinations
StateUpDate ← ◴ ⊸(♭₂ ⊞(◿ 2 +))
# Search for a combination of buttons
FindMatch ← ⍢(+1 ⊙⊙StateUpDate) NoSuccess
# How many presses are needed for a given problem
Presses ← ⊙(◌◌◌) FindMatch 1 ⊙⊸∘ ¤ Extract
# 
# ==== SOLUTION ==============================================
# Find required number of presses and sum over the problems 
/+ ≡(Presses°□) Read "data/day10.txt"
# 
# ==== PART 2 ================================================
# Instead of on/off, pressing adds one to a counter at the appropriate position 
# all counters start all zero
# Find minimum presses to obtain the totals given in { }
# 
# This a linear algebra problem x1, x2 etc are #presses for each button
# x's all non-negative integers
# x's that alter a given counter must sum to desired total
# minimise the sum of all x's 
# requires (integer) linear programming
# tough/unfair if you do not have a library for integer linear programming
# 
# Omnikar https://github.com/Omnikar/uiua-math gives a function for
# Gauss-Jordan elimination (solving sets of linear equations)
# However most problems have 1 2 or 3 free variables that must be chosen
# before the full solution is defined
# make a brute force search over the free variables - selecting free x's that
# minimise the sum of all x's 
# 
# ==== FUNCTIONS =============================================
# Perform Gauss-Jordan elimination
Mgje ← ⊏⍏˜⨂1>1e¯12⊸⌵ ⍥(
  ↻₁⍣(⍜⊙⊢÷⟜(-⊞×⊙⊸⊢⊂0÷)°⊂⊸≡⊏⊢)◌⊚>1e¯12⌵⊸⊢
)⊸⧻
# 
# Matrix Multiplication
MM ← ⊞(/+ ×) ⊙⍉
# 
# Linear equations in a matrix
SetMatrix     ← (
  # Split using brackets
  ⊜□ ⊸(¬ ∊ " [](){}")
  # Target and buttons
  ⊃(⊜⋕ ⊸(≠ @,) °□ ⊣|≡(□ ⊜⋕ ⊸(≠ @,) °□) ↘ 1 ↘ ¯1)
  # Buttons as a matrix
  ⊙(˜≡(↘ ¯1 °⊚ ⊂ °□)) ⟜⧻
  ⍉ ˜⊂
)
# Identify the variables fixed after Gaussian Elimination
Solved     ← =+⊃(=1/+=1|/+=0|⧻)
# Prepare solution ready for BFS over the free variables
Prepare    ← (
  # Gauss-Jordan Elimination on the set of linear equations
  ⁅₃ Mgje SetMatrix°□
  # Move Solved Variables to the left, free variables to the right
  ⍉ ⊂ ⊃(▽|▽ ¬) ⊸≡Solved⍉
  # drop row if all zero
  ▽ ⊸(≡(>0 /+ ≠ 0 ⌵))
  # Select the free variables & RHS of the linear equations
  ↘ ⊙⍉ ⊸⧻
)
# Brute force search over free variables
Search    ← (
  ≡(⊂ ⟜(♭ ⁅₁ - /+ ≡× ⊙⊃(↘ ¯1|♭ ↙ ¯1))) ⊙¤
  /↧ ≡/+  ▽ ⊸≡(=0 /+ ≠ ⊸⌊)   ▽ ⊸≡(≥ 0/↧)
)
# 1 + Number of free variables ... 0 indicates an error
Free      ← × ⊸<5 × ⊸>0 ⧻
# Search when 1 free variable
OneFree   ← Search ⇡ ⊸(/↥ ⌈ /÷ ⍉ ▽ ⊙⍉ ⊸(≠0 ⊡ 0))
# Search when 2 free variables
TwoFree   ← Search ♭₂ ˙⊞⊂ ⇡ 200
# Search when 3 free variables
ThreeFree ← Search ♭₂ ⊞⊂ ⊸(♭₂ ˙⊞⊂) ⇡ 150
# ==== SOLUTION ==============================================
# Read problems
Read "data/day10.txt"
# Solve according to the number of free variables
≡(⨬(¯1|/+ ♭|OneFree|TwoFree|ThreeFree) ⊸Free Prepare)
