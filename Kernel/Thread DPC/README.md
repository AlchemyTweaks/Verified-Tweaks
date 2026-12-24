# Threaded DPCs off

**A documented setting. The average DPC time dropped by 1 to 3% on one PC.**

<a href="https://youtu.be/-z7iBgm1hec"><img src="https://img.youtube.com/vi/-z7iBgm1hec/mqdefault.jpg" width="320" alt="Testing Thread DPC Registry (Kernel Tweaks #2)"></a>

Video: [Testing Thread DPC Registry (Kernel Tweaks #2)](https://youtu.be/-z7iBgm1hec)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | Microsoft docs | Recommended |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel`

| Value | Data | Default |
|---|---|---|
| `ThreadDpcEnable` | `0` | `1`, on |

## What I measured

PC A (i3-4130, GTX 1050 Ti, 8 GB, Windows 10 22H2), about 10 runs per state, 5 minutes of waiting after each start, 30 second captures. `ntoskrnl.exe` DPC time in microseconds.

| Scene | Threaded DPCs on | Off |
|---|---|---|
| Desktop, average | 3.230 | 3.141 |
| Fortnite, average | 4.858 | 4.806 |
| Fortnite, average of the highest DPCs | 86.3 | 68.1 |

## What is known about it

Microsoft: [Introduction to threaded DPCs](https://learn.microsoft.com/windows-hardware/drivers/kernel/introduction-to-threaded-dpcs). They are on by default, and `ThreadDpcEnable` set to 0 makes them run as ordinary DPCs. The same page says threaded DPCs exist to reduce latency, because other DPCs can interrupt them. So turning them off can also make latency worse, depending on your drivers.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply Threaded DPCs off.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo Threaded DPCs off.bat`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Restart needed.

---

If your PC stutters and you do not know why, measuring comes before any registry file. That is what my [System Check](https://alchemytweaks.com/services) covers: I measure and explain, and I do not change settings.

---

[Back to the list](../../README.md)
