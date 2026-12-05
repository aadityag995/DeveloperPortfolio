# System Profile

| Component | Specification |
|---|---|
| CPU model and number of cores | 12th Gen Intel(R) Core(TM) i5-12450H; 2 virtual cores assigned to the Ubuntu VM |
| Total RAM and available RAM | 3.3 GiB total; 2.0 GiB available |
| Primary storage size and type | 100 GB VMware virtual disk mounted as `/dev/sda2`; the VM reports `ROTA=1`, but the host drive’s physical SSD/HDD type is not exposed |
| Operating system and kernel version | Ubuntu 26.04.1 LTS; kernel 7.0.0-44-generic |

## Binary Number Representation

### Decimal 75 to binary

Divide by 2 repeatedly and read the remainders from bottom to top:

75 ÷ 2 = 37 remainder 1  
37 ÷ 2 = 18 remainder 1  
18 ÷ 2 = 9 remainder 0  
9 ÷ 2 = 4 remainder 1  
4 ÷ 2 = 2 remainder 0  
2 ÷ 2 = 1 remainder 0  
1 ÷ 2 = 0 remainder 1  

Therefore, 75₁₀ = 1001011₂.

### Binary 110101 to decimal

1×2⁵ + 1×2⁴ + 0×2³ + 1×2² + 0×2¹ + 1×2⁰  
= 32 + 16 + 0 + 4 + 0 + 1  
= 53  

Therefore, 110101₂ = 53₁₀.

Computers use binary internally because electronic circuits can reliably represent two states, treated as 0 and 1.
