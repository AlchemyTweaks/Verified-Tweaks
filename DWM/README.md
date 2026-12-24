# Desktop Window Manager values

**Three sets of values for the process that draws the desktop.**

<a href="https://youtu.be/sXmdkHAMtvw"><img src="https://img.youtube.com/vi/sXmdkHAMtvw/mqdefault.jpg" width="320" alt="Can Desktop Window Manager (DWM) Tweaking improve performance?"></a>

Video: [Can Desktop Window Manager (DWM) Tweaking improve performance?](https://youtu.be/sXmdkHAMtvw)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | No public documentation | Recommended |

## What it changes

<details>
<summary><b>Apply DWMFlipPresent.reg</b>, 3 values</summary>

`HKLM\SOFTWARE\Microsoft\Windows\DWM`

| Value | Data |
|---|---|
| `FrameLatency` | `2` |
| `ForceDirectDrawSync` | `0` |
| `MaxQueuedPresentBuffers` | `1` |

</details>

<details>
<summary><b>Apply DWMAdjustables (djdallmann).bat</b>, 18 values</summary>

`HKLM\SOFTWARE\Microsoft\WINDOWS\DWM`

| Value | Data |
|---|---|
| `SuperWetEnabled` | `1` |
| `SDRBoostPercentOverride` | `1` |
| `ResampleInLinearSpace` | `1` |
| `OneCoreNoDWMRawGameController` | `0` |
| `MPCInputRouterWaitForDebugger` | `0` |
| `InteractionOutputPredictionDisabled` | `1` |
| `InkGPUAccelOverrideVendorWhitelist` | `1` |
| `EnableRenderPathTestMode` | `0` |
| `FlattenVirtualSurfaceEffectInput` | `1` |
| `EnableCpuClipping` | `1` |
| `DisallowNonDrawListRendering` | `1` |
| `DisableProjectedShadowsRendering` | `1` |
| `DisableProjectedShadows` | `1` |
| `DisableLockingMemory` | `1` |
| `DisableHologramCompositor` | `1` |
| `DisableDeviceBitmaps` | `1` |
| `DebugFailFast` | `0` |
| `DDisplayTestMode` | `0` |

</details>

<details>
<summary><b>Apply DWMImmediateRender (Kizzimo).bat</b>, 23 values</summary>

`HKLM\SOFTWARE\Microsoft\WINDOWS\DWM`

| Value | Data |
|---|---|
| `UseHWDrawListEntriesOnWARP` | `1` |
| `ResampleModeOverride` | `1` |
| `RenderThreadWatchdogTimeoutMilliseconds` | `0` |
| `ParallelModePolicy` | `1` |
| `EnableResizeOptimization` | `1` |
| `EnableMegaRects` | `1` |
| `EnableFrontBufferRenderChecks` | `0` |
| `EnableEffectCaching` | `1` |
| `EnableDesktopOverlays` | `0` |
| `EnablePrimitiveReordering` | `0` |
| `MaxD3DFeatureLevel` | `0` |
| `OverlayQualifyCount` | `0` |
| `OverlayDisqualifyCount` | `0` |
| `ResizeTimeoutModern` | `0` |
| `ResizeTimeoutGdi` | `0` |
| `HighColor` | `0` |
| `DisableDeviceBitmaps` | `1` |
| `EnableCpuClipping` | `1` |
| `DisableDrawListCaching` | `1` |
| `AnimationsShiftKey` | `0` |
| `AnimationAttributionEnabled` | `0` |
| `EnableCommonSuperSets` | `1` |
| `DisableAdvancedDirectFlip` | `1` |

</details>

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

I found no public documentation from Microsoft for these names. Some of them sound like test switches, for example `EnableRenderPathTestMode`.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** one set at a time.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line. For a `.reg` file, drop it on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** the matching undo file.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

If the desktop flickers or turns black, start in Safe Mode and run the undo file. The files no longer close `dwm.exe`. A restart loads the values without a black screen.

## Credits

Sets collected by jdallmann and Kizzimo.

---

[Back to the list](../README.md)
