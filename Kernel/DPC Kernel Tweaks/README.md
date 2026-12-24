# DPC kernel values

**Average DPC time moved by 1 to 4%. The lower maximum comes from one or two runs, so it is not proof.**

<a href="https://youtu.be/4OrEytGFdK4"><img src="https://img.youtube.com/vi/4OrEytGFdK4/mqdefault.jpg" width="320" alt="Testing DPC Tweaks to Resolve ntoskrnl.exe DPC Spikes & Reduce DPC Latency (Kernel Tweaks #1)"></a>

Video: [Testing DPC Tweaks to Resolve ntoskrnl.exe DPC Spikes & Reduce DPC Latency (Kernel Tweaks #1)](https://youtu.be/4OrEytGFdK4)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | Partly | Recommended |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel`

| Value | Data | Known name in Windows 10 22H2? |
|---|---|---|
| `DpcWatchdogProfileOffset` | `0` | Yes, kernel setting |
| `DpcTimeout` | `0` | Only as another name in a system file |
| `IdealDpcRate` | `1` | Yes, kernel setting |
| `MaximumDpcQueueDepth` | `1` | No |
| `MinimumDpcRate` | `1` | Yes, kernel setting |
| `DpcWatchdogPeriod` | `0` | Yes, kernel setting |

## What I measured

PC A (i3-4130, GTX 1050 Ti, 8 GB, Windows 10 22H2), 10 runs per state, `ntoskrnl.exe` DPC time in microseconds. Lower is better for latency, higher is better for FPS.

| Scene | Before | After |
|---|---|---|
| Desktop, average | 3.306 | 3.186 |
| Fortnite, average | 4.787 | 4.731 |
| Desktop, highest DPC | 66.4 | 14.85 |
| Fortnite, highest DPC | 108.4 | 40.1 |

## What is known about it

`IdealDpcRate`, `MinimumDpcRate`, `DpcWatchdogPeriod` and `DpcWatchdogProfileOffset` are names that the Windows kernel reads. Microsoft does not document what these numbers do for performance.

`DpcWatchdogPeriod` belongs to the watchdog behind stop code [0x133 DPC_WATCHDOG_VIOLATION](https://learn.microsoft.com/windows-hardware/drivers/debugger/bug-check-0x133-dpc-watchdog-violation). It exists to catch a driver that holds the CPU too long.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply DPC Kernel Tweaks.bat`.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Revert DPC Kernel Tweaks.bat`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Setting the watchdog values to 0 can hide a driver problem instead of fixing it. If you already get 0x133 crashes, do not use this.

---

If your PC stutters and you do not know why, measuring comes before any registry file. That is what my [System Check](https://alchemytweaks.com/services) covers: I measure and explain, and I do not change settings.

---

[Back to the list](../../README.md)
