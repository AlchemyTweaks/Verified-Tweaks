# MMCSS: AlwaysOn, LazyMode and LazyModeTimeout

**Every combination landed between 12.4 and 13.0 us. I would leave MMCSS alone.**

<a href="https://youtu.be/FxpRL7wheGc"><img src="https://img.youtube.com/vi/FxpRL7wheGc/mqdefault.jpg" width="320" alt="Testing Latency in MMCSS (Μultimedia Class Scheduler Service) with Lazy Mode & Timeout Analysis"></a>

Video: [Testing Latency in MMCSS (Μultimedia Class Scheduler Service) with Lazy Mode & Timeout Analysis](https://youtu.be/FxpRL7wheGc)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | Service documented, values not | Best run: LazyModeTimeout 25000 |

## What it changes

| File | Value | Data |
|---|---|---|
| Always on Enabled / Disabled | `AlwaysOn` | 1 / 0 |
| LazyMode Enabled / Disabled | `LazyMode` | 1 / 0 |
| LazyModeTimeout(25000), (50000), (100000) | `LazyModeTimeout` | as named |
| LazyModeTimeout(Default) | `LazyModeTimeout` | removed |
| MMCSS DISABLE / ENABLE | service `Start` | 4 / 2 |

The first four are in `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile`.

## What I measured

3 runs per setting. Average `nvlddmkm.sys` DPC time stayed between 12.4 and 13.0 microseconds in every one of them. LazyModeTimeout 25000 had the lowest sum of maximums, on 3 runs, so I would not build a setup around it.

## What is known about it

Microsoft documents [the service](https://learn.microsoft.com/windows/win32/procthread/multimedia-class-scheduler-service) and what it is for: it gives audio and other time critical tasks a guaranteed share of the CPU. `AlwaysOn`, `LazyMode` and `LazyModeTimeout` are not on that page, and I found no public documentation for them.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** the file for the setting you want.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line. For a `.reg` file, drop it on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Revert all MMCSS values.bat`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Turning the service off can cause sound problems, because Windows audio uses it. Restart needed.

See also [SystemResponsiveness](SystemResponsiveness).

---

[Back to the list](../README.md)
