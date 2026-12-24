# AMD pre-rendered frames

**0, 1, 2 and 3 frames gave the same FPS and the same latency in my test.**

<a href="https://youtu.be/D6sk4pPMewc"><img src="https://img.youtube.com/vi/D6sk4pPMewc/mqdefault.jpg" width="320" alt="Performance Analysis of Pre-Rendered Frames (RADEON)"></a>

Video: [Performance Analysis of Pre-Rendered Frames (RADEON)](https://youtu.be/D6sk4pPMewc)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | No public documentation | Suggested 1 |

## What it changes

Each file writes `Main3D_DEF`, `Main3D` and `FlipQueueSize` in the `UMD` key of your graphics card. The driver default is 3.

## What I measured

PC B (i5-10400F, RX 5700 XT, 16 GB, Windows 10 22H2).

| Setting | Fortnite FPS | Fortnite latency (ms) | CS:GO FPS | CS:GO latency (ms) |
|---|---|---|---|---|
| Default (3) | 509.0 | 2.5 to 2.6 | 268.9 | 16.0 to 16.1 |
| 0 | 513.7 | 2.5 to 2.6 | 272.8 | 16.0 to 16.1 |
| 1 | 506.5 | 2.5 to 2.6 | 267.8 | 16.0 to 16.1 |
| 2 | 509.9 | 2.5 to 2.6 | 272.5 | 16.0 to 16.1 |

## What is known about it

AMD does not document these values for users. The equal results can also mean that the game sets its own queue and ignores the driver.

## Apply, check, undo

> [!NOTE]
> The file writes to adapter `0000`. If your PC also has integrated graphics, your card can be `0001` or higher. Open `regedit`, go to `HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}` and open 0000, 0001 and so on until `DriverDesc` shows your card. Then change the number in the apply file **and** in the undo file with Notepad.

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** the file for the value you want.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `3 pre rendered frames (default).reg`. Double-click it, then restart.

## Risk

Restart needed.

---

[Back to the list](../../README.md)
