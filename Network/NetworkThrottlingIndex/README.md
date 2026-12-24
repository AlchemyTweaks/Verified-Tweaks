# NetworkThrottlingIndex

**Disabling it almost doubled the DPC time of the network driver on my PC. Keep the default of 10.**

<a href="https://youtu.be/EmdosMT5TtA"><img src="https://img.youtube.com/vi/EmdosMT5TtA/mqdefault.jpg" width="320" alt="Can Network Throttling Index Enhance Network Performance?"></a>

Video: [Can Network Throttling Index Enhance Network Performance?](https://youtu.be/EmdosMT5TtA)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| Worse when disabled | Known, no current Microsoft page | Compared both |

## What it changes

`HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile`

| Value | Data | Default |
|---|---|---|
| `NetworkThrottlingIndex` | `ffffffff` | `0xa` (10) |

## What I measured

5 runs per value, `ndis.sys` DPC average in microseconds.

| Value | Range of the averages |
|---|---|
| 10 (default) | 5.11 to 5.25 |
| Disabled (ffffffff) | 9.31 to 9.97 |

## What is known about it

The setting limits how many network packets Windows handles while media is playing, so that sound and video stay smooth. I did not find a current page for it on Microsoft Learn.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply NetworkThrottlingIndex off.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo NetworkThrottlingIndex off.reg`. Double-click it, then restart.

## Risk

Restart needed.

---

[Back to the list](../../README.md)
