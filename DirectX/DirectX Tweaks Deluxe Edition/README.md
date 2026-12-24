# DirectX values, five sets

**Five separate sets, compared in one video. Set 2 was my pick.**

<a href="https://youtu.be/2uuBh--jxi4"><img src="https://img.youtube.com/vi/2uuBh--jxi4/mqdefault.jpg" width="320" alt="DirectX values, five sets"></a>

Video: [DWM priority test](https://youtu.be/2uuBh--jxi4)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | No public documentation | Recommended set 2 |

## What it changes

<details>
<summary><b>General DirectX Tweaks (1).bat</b>, 12 values</summary>

`HKLM\SOFTWARE\Microsoft\DirectX`

| Value | Data |
|---|---|
| `DXGI_PREEMPTION_MODE` | `3` |
| `DXGI_FRAME_LATENCY_WAITABLE_OBJECT` | `1` |
| `DXGI_SWAP_CHAIN_WAITABLE_OBJECT` | `1` |
| `DXGI_FORCE_FLIP_DISCARD` | `1` |
| `DXGI_SWAP_CHAIN_SCALE` | `1` |
| `DXGI_SWAP_CHAIN_ALLOW_MODE_SWITCH` | `1` |
| `DXGI_SWAP_CHAIN_FULLSCREEN_FLIP_MODE` | `1` |
| `DXGI_DISABLE_DWM_THROTTLING` | `1` |
| `DXGI_FORCE_FLIP_SEQUENTIAL` | `1` |
| `DXGI_FORCE_FULLSCREEN_FLIP_MODE` | `3` |
| `DXGI_MAX_FRAME_LATENCY` | `2` |
| `DXGI_USE_OPTIMIZED_SWAP_CHAIN` | `1` |

</details>

<details>
<summary><b>General DirectX Tweaks (2).bat</b>, 13 values</summary>

`HKLM\SYSTEM\CurrentControlSet\Services\DXGKrnl`

| Value | Data |
|---|---|
| `CreateGdiPrimaryOnSlaveGPU` | `1` |
| `DriverSupportsCddDwmInterop` | `1` |
| `DxgkCddSyncDxAccess` | `1` |
| `DxgkCddSyncGPUAccess` | `1` |
| `DxgkCddWaitForVerticalBlankEvent` | `1` |
| `DxgkCreateSwapChain` | `1` |
| `DxgkFreeGpuVirtualAddress` | `1` |
| `DxgkOpenSwapChain` | `1` |
| `DxgkShareSwapChainObject` | `1` |
| `DxgkWaitForVerticalBlankEvent` | `1` |
| `DxgkWaitForVerticalBlankEvent2` | `1` |
| `SwapChainBackBuffer` | `1` |
| `TdrResetFromTimeoutAsync` | `1` |

</details>

<details>
<summary><b>General DirectX Tweaks (3).bat</b>, 10 values</summary>

`HKLM\SOFTWARE\Microsoft\DirectDraw`

| Value | Data |
|---|---|
| `DisableAGPSupport` | `0` |
| `UseNonLocalVidMem` | `1` |
| `DisableDDSCAPSInDDSD` | `0` |
| `EmulatePointSprites` | `0` |
| `EmulateStateBlocks` | `0` |

`HKLM\SOFTWARE\Wow6432Node\Microsoft\DirectDraw`

| Value | Data |
|---|---|
| `DisableAGPSupport` | `0` |
| `UseNonLocalVidMem` | `1` |
| `DisableDDSCAPSInDDSD` | `0` |
| `EmulatePointSprites` | `0` |
| `EmulateStateBlocks` | `0` |

</details>

<details>
<summary><b>General DirectX Tweaks (4).bat</b>, 12 values</summary>

`HKLM\SOFTWARE\Microsoft\Direct3D\Drivers`

| Value | Data |
|---|---|
| `ForceRgbRasterizer` | `0` |
| `EnumReference` | `1` |
| `EnumSeparateMMX` | `1` |
| `EnumRamp` | `1` |
| `EnumNullDevice` | `1` |
| `UseMMXForRGB` | `1` |

`HKLM\SOFTWARE\Wow6432Node\Microsoft\Direct3D\Drivers`

| Value | Data |
|---|---|
| `ForceRgbRasterizer` | `0` |
| `EnumReference` | `1` |
| `EnumSeparateMMX` | `1` |
| `EnumRamp` | `1` |
| `EnumNullDevice` | `1` |
| `UseMMXForRGB` | `1` |

</details>

<details>
<summary><b>General DirectX Tweaks (5).bat</b>, 9 values</summary>

`HKLM\SOFTWARE\Microsoft\Direct3D`

| Value | Data |
|---|---|
| `UseNonLocalVidMem` | `1` |
| `FullDebug` | `0` |
| `DisableDM` | `1` |
| `EnableMultimonDebugging` | `0` |
| `LoadDebugRuntime` | `0` |
| `FewVertices` | `1` |
| `DisableMMX` | `0` |
| `UseMMXForRGB` | `1` |
| `DisableVidMemVBs` | `0` |

</details>

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

I found no public documentation for sets 1 to 5 under these keys. One name in set 3, `EmulateStateBlocks`, is [documented](https://learn.microsoft.com/windows-hardware/drivers/display/debugging-tips-for-wddm-drivers) under `Direct3D`, while this set writes it under `DirectDraw`. That makes it unlikely to do anything here.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** one set at a time.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** the undo file in the same folder.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Restart needed after each set.

---

[Back to the list](../../README.md)
