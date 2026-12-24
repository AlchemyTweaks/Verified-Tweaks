# NVIDIA driver tweaks

**Applied together, average FPS fell from 211 to 197 on my GTX 1050 Ti. If you want to try them, test one at a time.**

<a href="https://youtu.be/ctzJWRNnbaw"><img src="https://img.youtube.com/vi/ctzJWRNnbaw/mqdefault.jpg" width="320" alt="Testing NVIDIA Tweaks #1"></a>

Video: [Testing NVIDIA Tweaks #1](https://youtu.be/ctzJWRNnbaw)

<a href="https://youtu.be/jhEnAu1U0hs"><img src="https://img.youtube.com/vi/jhEnAu1U0hs/mqdefault.jpg" width="320" alt="Removing Bloatware and Tweaking NVIDIA GPU Driver"></a>

Video: [Removing Bloatware and Tweaking NVIDIA GPU Driver](https://youtu.be/jhEnAu1U0hs)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| Worse as a set | No public documentation | Recommended all |

## What it changes

| Folder | What it writes | Undo |
|---|---|---|
| Disable Dynamic Pstate | `DisableDynamicPstate` = 1, keeps the card at high clocks | removes the value |
| Disable HDCP | `RMHdcpKeyglobZero` = 1, turns off copy protection | removes the value |
| Nvidia Telemetry | `OptInOrOutPreference` and `SendTelemetryData` = 0 | sets both to 1 |
| RmGpsPsEnablePerCpuCoreDpc | the same value in five keys | removes the value |
| [Nvidia Inspector Profiles](Nvidia%20Inspector%20Profiles) | 27 profiles with my results | |

The scripts find your NVIDIA card on their own.

## What I measured

PC A (i3-4130, GTX 1050 Ti, 8 GB, Windows 10 22H2), Valorant, 5 runs per state, all four tweaks together.

| | Before | After |
|---|---|---|
| Average FPS | 211 | 197 |
| 1% low | 152 | 142 |
| 0.1% low | 123 | 116 |
| `nvlddmkm.sys` DPC average in game (us) | 4.49 | 4.34 |
| `nvlddmkm.sys` highest DPC in game (us) | 259.9 | 346.8 |

The average DPC time was 3% lower while the game ran slower. A lower DPC number is not a faster game.

## What is known about it

I found no public documentation from NVIDIA for these registry values.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** one file at a time.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line. For a `.reg` file, drop it on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** the undo file in the same folder.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

With HDCP off, Netflix, Disney+ and similar apps can refuse to play or drop the quality. With dynamic P-states off, the card stays at high clocks and runs warmer when idle. Restart needed.

All NVIDIA videos: [playlist](https://www.youtube.com/playlist?list=PLoFF46PsQQrN5L9sp0l4-0IWWSRfceWiw)

---

[Back to the list](../README.md)
