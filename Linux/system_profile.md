# Workstation System Profile

The following specifications were collected from Ubuntu 26.04.1 LTS running under WSL 2 on 3 December 2026.

| Component | Specification |
|---|---|
| CPU Model | 11th Gen Intel(R) Core(TM) i5-1135G7 @ 2.40 GHz |
| CPU Cores | 8 logical processors exposed to WSL (`lscpu`) |
| Memory | 3.7 GiB total; approximately 3.2 GiB available at capture time (`free -h`) |
| Primary Storage | 512 GB Samsung NVMe SSD on the host; WSL exposes a 1 TB virtual root disk |
| Operating System | Ubuntu 26.04.1 LTS (Resolute Raccoon) under WSL 2 |
| Kernel | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to Binary

Divide repeatedly by 2 and read the remainders from bottom to top:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders upward gives **75₁₀ = 1001011₂**.

### Binary 110101 to Decimal

Using positional weights:

```text
110101₂ = (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
         = 32 + 16 + 0 + 4 + 0 + 1
         = 53₁₀
```

Computers use binary internally because electronic circuits can represent two stable states reliably as on/off or 1/0.

