# Kernel values

**Average FPS moved by 0.7% and the lows were higher. Only 2 of the 14 names are settings that the kernel is known to read.**

<a href="https://youtu.be/YaIVoqRo5-g"><img src="https://img.youtube.com/vi/YaIVoqRo5-g/mqdefault.jpg" width="320" alt="Testing in-depth 'Windows Kernel Tweaks' Latency & FPS - (Kernel Tweaks #6)"></a>

Video: [Testing in-depth 'Windows Kernel Tweaks' Latency & FPS - (Kernel Tweaks #6)](https://youtu.be/YaIVoqRo5-g)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | 2 of 14 names | Recommended |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel`

| Value | Data | Known name in Windows 10 22H2? |
|---|---|---|
| `MaxDynamicTickDuration` | 10 (`0xa`) | Yes, kernel setting |
| `MaximumSharedReadyQueueSize` | 128 (`0x80`) | Yes, kernel setting |
| `BufferSize` | 32 (`0x20`) | Only as another name in a system file |
| `IoQueueWorkItem` | 32 (`0x20`) | Only as another name in a system file |
| `IoQueueWorkItemToNode` | 32 (`0x20`) | Only as another name in a system file |
| `IoQueueWorkItemEx` | 32 (`0x20`) | Only as another name in a system file |
| `IoQueueThreadIrp` | 32 (`0x20`) | Only as another name in a system file |
| `ExTryQueueWorkItem` | 32 (`0x20`) | Only as another name in a system file |
| `ExQueueWorkItem` | 32 (`0x20`) | Only as another name in a system file |
| `IoEnqueueIrp` | 32 (`0x20`) | Only as another name in a system file |
| `XMMIZeroingEnable` | `0` | No |
| `UseNormalStack` | `1` | No |
| `UseNewEaBuffering` | `1` | No |
| `StackSubSystemStackSize` | 65536 (`0x10000`) | No |

## What I measured

PC B (i5-10400F, RX 5700 XT, 16 GB, Windows 10 22H2), Fortnite capped at 360 FPS.

| | Before | After |
|---|---|---|
| Average FPS | 326.7 | 328.9 |
| 1% low | 188.5 | 199.0 |
| 0.1% low | 105.2 | 120.2 |
| `ntoskrnl.exe` DPC average (us) | 1.160 | 1.153 |

The lows look better. With a frame cap and a single test session, I would want this repeated before calling it a gain.

## What is known about it

`MaxDynamicTickDuration` and `MaximumSharedReadyQueueSize` are kernel settings. `IoQueueWorkItem`, `ExQueueWorkItem` and similar names are functions inside the kernel. A function name in a Windows file is not a sign that a registry value with that name is read.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply Kernel Tweaks.bat`.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Revert Kernel Tweaks.bat`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Restart needed.

---

[Back to the list](../../README.md)
