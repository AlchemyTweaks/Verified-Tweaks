# Interrupt steering off

**Going by its name, it stops Windows from moving interrupts between CPU cores by itself.**

<a href="https://youtu.be/Gazv0q3njYU"><img src="https://img.youtube.com/vi/Gazv0q3njYU/mqdefault.jpg" width="320" alt="Changing Interrupts behavior for lower latency - Perf Analysis - Kernel Tweaks #9"></a>

Video: [Changing Interrupts behavior for lower latency - Perf Analysis - Kernel Tweaks #9](https://youtu.be/Gazv0q3njYU)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | Kernel name | Recommended |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel`

| Value | Data |
|---|---|
| `InterruptSteeringDisabled` | `1` |

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

`InterruptSteeringDisabled` is in the kernel settings table of Windows 10 22H2. Microsoft does not document it.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply Interrupt steering off.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo Interrupt steering off.reg`. Double-click it, then restart.

## Risk

Restart needed. On laptops it can raise power use.

---

[Back to the list](../README.md)
