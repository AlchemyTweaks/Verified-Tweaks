# Direct3D values

**Average FPS went from 211.4 to 200.5. I do not recommend it.**

<a href="https://youtu.be/fhrdDaLCrMo"><img src="https://img.youtube.com/vi/fhrdDaLCrMo/mqdefault.jpg" width="320" alt="Testing DirectX Tweaks #1"></a>

Video: [Testing DirectX Tweaks #1](https://youtu.be/fhrdDaLCrMo)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| Worse | No public documentation | Not recommended |

## What it changes

<details>
<summary><b>Apply Direct3D Tweaks (AMD).reg</b>, 6 values</summary>

`HKCU\SOFTWARE\Microsoft\Direct3D`

| Value | Data |
|---|---|
| `DisableVidMemVBs` | `0` |
| `FlipNoVsync` | `1` |

`HKLM\SOFTWARE\Microsoft\Direct3D\Drivers`

| Value | Data |
|---|---|
| `SoftwareOnly` | `0` |

`HKLM\SOFTWARE\Microsoft\DirectDraw`

| Value | Data |
|---|---|
| `EmulationOnly` | `0` |

`HKLM\SOFTWARE\WOW6432Node\Microsoft\Direct3D\Drivers`

| Value | Data |
|---|---|
| `SoftwareOnly` | `0` |

`HKLM\SOFTWARE\WOW6432Node\Microsoft\DirectDraw`

| Value | Data |
|---|---|
| `EmulationOnly` | `0` |

</details>

<details>
<summary><b>Apply Direct3D Tweaks (Intel).reg</b>, 7 values</summary>

`HKCU\SOFTWARE\Microsoft\Direct3D`

| Value | Data |
|---|---|
| `DisableVidMemVBs` | `0` |
| `MMX Fast Path` | `1` |
| `FlipNoVsync` | `1` |

`HKLM\SOFTWARE\Microsoft\Direct3D\Drivers`

| Value | Data |
|---|---|
| `SoftwareOnly` | `0` |

`HKLM\SOFTWARE\Microsoft\DirectDraw`

| Value | Data |
|---|---|
| `EmulationOnly` | `0` |

`HKLM\SOFTWARE\WOW6432Node\Microsoft\Direct3D\Drivers`

| Value | Data |
|---|---|
| `SoftwareOnly` | `0` |

`HKLM\SOFTWARE\WOW6432Node\Microsoft\DirectDraw`

| Value | Data |
|---|---|
| `EmulationOnly` | `0` |

</details>

## What I measured

PC A (i3-4130, GTX 1050 Ti, 8 GB, Windows 10 22H2), Valorant, 10 runs per state.

| | Before | After |
|---|---|---|
| Average FPS | 211.4 | 200.5 |
| `dxgkrnl.sys` DPC average (us) | 26.36 | 27.83 |

## What is known about it

`EmulationOnly` and `SoftwareOnly` are old DirectDraw and Direct3D switches. The files set them to 0, which means "use the graphics card", and that is already what Windows does.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** the file for your **CPU** brand.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line. For a `.reg` file, drop it on [`Check a reg file.bat`](../../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** the undo file in the same folder.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Restart needed.

---

[Back to the list](../../README.md)
