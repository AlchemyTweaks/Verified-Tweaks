# Win32PrioritySeparation

**I tested 12 values. Values that mean the same thing to Windows still differed by 2.6%, so most of this table is noise.**

<a href="https://youtu.be/bqDMG1ZS-Yw"><img src="https://img.youtube.com/vi/bqDMG1ZS-Yw/mqdefault.jpg" width="320" alt="Win32PrioritySeparation: What, Why and How? + (Performance tests of all values)"></a>

Video: [Win32PrioritySeparation: What, Why and How? + (Performance tests of all values)](https://youtu.be/bqDMG1ZS-Yw)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | Microsoft blog | Recommended 0x24 |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl`

| Value | Data | Default |
|---|---|---|
| `Win32PrioritySeparation` | 36 (`0x24`) | `0x2` |

## What I measured

PC B (i5-10400F, RX 5700 XT, 16 GB, Windows 10 22H2), Fortnite, average FPS and lows per value.

| Value | Average FPS | 1% low | 0.1% low |
|---|---|---|---|
| 0x2A | 326.6 | 189.6 | 109.8 |
| 0x29 | 324.3 | 198.0 | 123.8 |
| 0x26 (same as the default) | 319.2 | 191.2 | 108.5 |
| 0x28 | 318.4 | 189.9 | 108.6 |
| 0x25 | 316.4 | 186.3 | 99.3 |
| **0x24 (this file)** | 315.5 | 194.7 | **125.4** |
| 0x1A | 314.7 | 183.7 | 96.6 |
| 0x19 | 313.9 | 183.9 | 98.6 |
| 0x16 | 311.8 | 184.4 | 100.5 |
| 0x15 | 309.6 | 177.9 | 89.8 |
| 0x18 | 308.8 | 180.7 | 93.6 |
| 0x14 | 304.3 | 176.3 | 91.0 |

0x28, 0x29 and 0x2A give programs the same time slices, and they still ended up between 318 and 327 FPS. A gap smaller than that says nothing about the setting. I picked 0x24 for the lows and because it had the lowest average latency (1.095 us, against 1.149 for 0x26).

## What is known about it

Microsoft: [Master your quantum](https://learn.microsoft.com/en-us/archive/blogs/embedded/master-your-quantum). It is an old post about Windows XP, but it is the clearest explanation of the bits. The value sets how long a program runs before Windows switches, and whether the window in front gets more time. With 0x24 every program gets the same short slice, so the game in front loses its extra time.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply Win32PrioritySeparation 0x24.bat`.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line.
4. Capture the same scene you captured before.
5. **Undo:** `Undo Win32PrioritySeparation 0x24.bat`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Works at once, no restart. If a game feels worse with programs open in the background, go back to the default.

---

[Back to the list](../README.md)
