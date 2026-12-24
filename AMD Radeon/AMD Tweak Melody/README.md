# AMD Tweak Melody

**Thirty driver values that turn off power saving and lower the latency limits.**

<a href="https://youtu.be/nuUV2RoPOWc"><img src="https://img.youtube.com/vi/nuUV2RoPOWc/mqdefault.jpg" width="320" alt="Improving AMD Radeon GPU's performance via registry & control panel"></a>

Video: [Improving AMD Radeon GPU's performance via registry & control panel](https://youtu.be/nuUV2RoPOWc)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | No public documentation | Recommended |

## What it changes

<details>
<summary><b>Apply AMD Tweak Melody.reg</b>, 30 values</summary>

`HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\0000`

| Value | Data |
|---|---|
| `AllowSnapshot` | `0` |
| `AllowSubscription` | `0` |
| `AllowRSOverlay` | `false` |
| `AllowSkins` | `false` |
| `AutoColorDepthReduction_NA` | `0` |
| `DisableUVDPowerGatingDynamic` | `1` |
| `DisableVCEPowerGating` | `1` |
| `DisablePowerGating` | `1` |
| `DisableDrmdmaPowerGating` | `1` |
| `DisableDMACopy` | `1` |
| `DisableBlockWrite` | `0` |
| `StutterMode` | `0` |
| `PP_GPUPowerDownEnabled` | `0` |
| `LTRSnoopL1Latency` | `1` |
| `LTRSnoopL0Latency` | `1` |
| `LTRNoSnoopL1Latency` | `1` |
| `LTRMaxNoSnoopLatency` | `1` |
| `KMD_RpmComputeLatency` | `1` |
| `DalUrgentLatencyNs` | `1` |
| `memClockSwitchLatency` | `1` |
| `PP_RTPMComputeF1Latency` | `1` |
| `PP_DGBMMMaxTransitionLatencyUvd` | `1` |
| `PP_DGBPMMaxTransitionLatencyGfx` | `1` |
| `DalNBLatencyForUnderFlow` | `1` |
| `BGM_LTRSnoopL1Latency` | `1` |
| `BGM_LTRSnoopL0Latency` | `1` |
| `BGM_LTRNoSnoopL1Latency` | `1` |
| `BGM_LTRNoSnoopL0Latency` | `1` |
| `BGM_LTRMaxSnoopLatencyValue` | `1` |
| `BGM_LTRMaxNoSnoopLatencyValue` | `1` |

</details>

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

AMD does not publish documentation for these names.

## Apply, check, undo

> [!NOTE]
> The file writes to adapter `0000`. If your PC also has integrated graphics, your card can be `0001` or higher. Open `regedit`, go to `HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}` and open 0000, 0001 and so on until `DriverDesc` shows your card. Then change the number in the apply file **and** in the undo file with Notepad.

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply AMD Tweak Melody.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo AMD Tweak Melody.reg`. Double-click it, then restart.

## Risk

The card can use more power and run warmer when idle. After a driver update, check whether the values are still there. Restart needed.

---

[Back to the list](../../README.md)
