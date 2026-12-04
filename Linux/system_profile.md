# System Profile

| Component | Specification |
| :--- | :--- |
| **CPU Model Name and Cores** | AMD Ryzen 7 7735U with Radeon Graphics (8 Physical Cores / 16 Logical Processors) |
| **Total RAM and Available RAM** | 16 GB Total (~15.2 GB Usable) / ~6.3 GB Available |
| **Primary Storage Size and Type** | 512 GB NVMe SSD (C: 183 GB + D: 293 GB partitions) |
| **Operating System and Kernel Version** | Windows 11 (Git Bash MINGW64_NT-10.0-26300, Kernel 3.6.10 x86_64) |

---

## Binary Number Representation

### 1. Decimal 75 to Binary (Division-by-2 Method)
- 75 ÷ 2 = 37, remainder **1** (LSB)
- 37 ÷ 2 = 18, remainder **1**
- 18 ÷ 2 = 9, remainder **0**
- 9 ÷ 2 = 4, remainder **1**
- 4 ÷ 2 = 2, remainder **0**
- 2 ÷ 2 = 1, remainder **0**
- 1 ÷ 2 = 0, remainder **1** (MSB)

Reading the remainders from bottom to top: **(75)₁₀ = (1001011)₂**

### 2. Binary 110101 to Decimal (Positional Weight Method)
- (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
- = (1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (1 × 1)
- = 32 + 16 + 0 + 4 + 0 + 1
- = **53**

Therefore, **(110101)₂ = (53)₁₀**

### Why Computers Use Binary Internally
Computers use binary internally because their electronic circuits are made of billions of transistors that reliably represent data using only two voltage states: ON (1) and OFF (0).
