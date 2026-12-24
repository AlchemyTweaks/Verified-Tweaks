# SystemResponsiveness

**0 does not mean "no reserve". Windows turns anything below 10 back into 20, the default.**

<a href="https://youtu.be/5yWqzUBJd6Y"><img src="https://img.youtube.com/vi/5yWqzUBJd6Y/mqdefault.jpg" width="320" alt="Testing latency in different values of system responsiveness registry"></a>

Video: [Testing latency in different values of system responsiveness registry](https://youtu.be/5yWqzUBJd6Y)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | Microsoft docs | Compared four values |

## What it changes

| Value | What Windows does with it |
|---|---|
| 0 | Below 10, so it is treated as 20 |
| 10 | 10% of the CPU is kept for normal programs |
| 20 | Default |
| 100 | MMCSS is switched off |

`HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile`, value `SystemResponsiveness`.

## What I measured

PC A (i3-4130, GTX 1050 Ti, 8 GB, Windows 10 22H2), Valorant, 8 runs per value, microseconds.

| Value | `nvlddmkm.sys` average | `nvlddmkm.sys` highest | `HDAudBus.sys` highest |
|---|---|---|---|
| 0 | 6.946 | 384 | 68.0 |
| 10 | 8.548 | 386 | 74.6 |
| 20 (default) | 7.826 | 370 | 85.1 |
| 100 | 7.809 | 364 | 23.2 |

0 and 20 are the same setting to Windows, and they still differ by 11%. That is how much this test moves on its own.

## What is known about it

Microsoft: [Multimedia Class Scheduler Service](https://learn.microsoft.com/windows/win32/procthread/multimedia-class-scheduler-service).

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** the file for the value you want.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `System Responsiveness 20 decimal (Windows default).reg`. Double-click it, then restart.

## Risk

100 switches MMCSS off and can affect sound. Restart needed.

---

[Back to the list](../../README.md)
