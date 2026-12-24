# SplitLargeCaches

**The kernel knows this name on Windows 11 25H2. I did not find it on Windows 10 22H2.**

<a href="https://youtu.be/S2Q_OtkiD-Q"><img src="https://img.youtube.com/vi/S2Q_OtkiD-Q/mqdefault.jpg" width="320" alt="'Split Large Caches' reduced dxgkrnl.sys latency - Performance Analysis - Kernel Tweaks #7"></a>

Video: ['Split Large Caches' reduced dxgkrnl.sys latency - Performance Analysis - Kernel Tweaks #7](https://youtu.be/S2Q_OtkiD-Q)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | Kernel name, Windows 11 25H2 | Recommended |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel`

| Value | Data |
|---|---|
| `SplitLargeCaches` | `1` |

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

The name is in the kernel settings table of Windows 11 25H2 and missing from the one of Windows 10 22H2. Microsoft does not document what it does.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply SplitLargeCaches.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo SplitLargeCaches.reg`. Double-click it, then restart.

## Risk

Restart needed.

---

[Back to the list](../../README.md)
