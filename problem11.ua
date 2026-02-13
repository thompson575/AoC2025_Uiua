# DAY 11: Reactor
# Experimental!
# 
# Input shows connections 'you' connects to both 'bbb' and 'ccc'
# you: bbb ccc
# aaa: you hhh
# bbb: ddd eee hhh
#
# ==== PART 1 ================================================
# How many paths are there from 'you' to 'out'
# 
# ==== FUNCTIONS =============================================
# Read the input as boxed lines of strings
Read      ← ⊜□ ⊸(¬ ∊ "\n\r") &fras
# Select the label that preceeds the : on a line
Labels    ← ▽ \↧ ⊸(≠ @:) °□
# Select the outputs to the right of the a line
Outputs   ← ⊜∘ ⊸(≠ @ ) ▽ ↧ ⊸(¬ \↧) ⊸(≠ @:) °□
# Matrix Multiplication
MM ← ⊞(/+ ×) ⊙⍉
# Turn numeric outputs to a Connection mask  1=connection 0=no connection
Connected ← ˜∊ ⇡ 644
# ==== SOLUTION ==============================================
# Read the input and add an out to out loop
# out is a sink i.e. cannot leave that state
# 
˜⊂ □ "out: out" Read "data/day11.txt"
Lines ←
# Extract the labels
≡Labels Lines
LB ←
# Create a matrix of connections
≡(/+ ⍉ ⊞(≍) LB Outputs) Lines
C ←
# Connection path of length 10
⍥₁₀˜MM C C
# Number of routes from you (42) to out (643)
&p ⊡ 643 ⊡ 42
#
# ==== PART 2 ================================================
# How many paths are there from 'svr' to 'out' that visit both 'dac' and 'fft'
# svr is 435 dac is 18 and fft is 591 and out is 643
# Find paths from 'svr' to 'dac' to 'fft' to 'out'
# and             'svr' to 'fft' to 'dac' to 'out' 
# 
# ==== FUNCTIONS =============================================
# Add a sink to a row of the Lines matrix
AddSink ← ⊂ ⊂ ⊃(↙|= ⇡ 644|↘ +1)
# ==== SOLUTION ==============================================
# 
# -------------------------------------------------
# Paths from svr (435) to dac(18) and fft(591)
AddSink 591 AddSink 18 C
CE ←
&p ⊏ [18 591] ⊡ 435 ⍥₂₀˜MM CE CE
# 
# -------------------------------------------------
# Paths from dac(18) to fft(591) and out(643)
AddSink 591 C
CE ←
&p ⊏ [591 643] ⊡ 18 ⍥₂₀˜MM CE CE
# 
# -------------------------------------------------
# Paths from dac(591) to fft(18) and out(643)
AddSink 18 C
CE ←
&p ⊏ [18 643] ⊡ 591 ⍥₂₀˜MM CE CE
# 
# -------------------------------------------------
# No paths from fft to dac
# The only possible route is svr to dac (17396)  dac to fft (3890598)   dac to out (17396)
×× 17396 3890598 4530
