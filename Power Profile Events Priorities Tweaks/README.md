# Power profile event priorities

**Removes the priority numbers of the power profiles that Windows switches between, such as LowLatency and GameMode.**

<a href="https://youtu.be/1htx4ftrWEM"><img src="https://img.youtube.com/vi/1htx4ftrWEM/mqdefault.jpg" width="320" alt="Power Profile Events Priorities Tweaks Perf Analysis"></a>

Video: [Power Profile Events Priorities Tweaks Perf Analysis](https://youtu.be/1htx4ftrWEM)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | No public documentation | Tested |

## What it changes

<details>
<summary><b>Apply Power Profile Event Priorities.reg</b>, 19 values</summary>

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{0AABB002-A307-447e-9B81-1D819DF6C6D0}`

| Value | Data |
|---|---|
| `Name` | `SustainedPerf` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{0c3d5326-944b-4aab-8ad8-fe422a0e50e0}`

| Value | Data |
|---|---|
| `Name` | `MultimediaQos` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{0DA965DC-8FCF-4c0b-8EFE-8DD5E7BC959A}`

| Value | Data |
|---|---|
| `Name` | `LowLatency` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{4569E601-272E-4869-BCAB-1C6C03D7966F}`

| Value | Data |
|---|---|
| `Name` | `LowPower` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{8BC6262C-C026-411d-AE3B-7E2F70811A13}`

| Value | Data |
|---|---|
| `Name` | `Standby` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{a4a61b5f-f42c-4d23-b3ab-5c27df9f0f18}`

| Value | Data |
|---|---|
| `Name` | `EntryLevelPerf` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{c04a802d-2205-4910-ae98-3b51e3bb72f2}`

| Value | Data |
|---|---|
| `Name` | `Background` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{D4140C81-EBBA-4e60-8561-6918290359CD}`

| Value | Data |
|---|---|
| `Name` | `GameMode` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{EE1E4F72-E368-46b1-B3C6-5048B11C2DBD}`

| Value | Data |
|---|---|
| `Name` | `Constrained` |
| `Pri` | removed |

`HKLM\SYSTEM\CurrentControlSet\Control\Power\Profile\Events\{54533251-82be-4824-96c1-47b60b740d00}\{0DA965DC-8FCF-4c0b-8EFE-8DD5E7BC959A}\{7E01ADEF-81E6-4e1b-8075-56F373584694}`

| Value | Data |
|---|---|
| `TimeLimitInSeconds` | `1` |

</details>

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

I found no public documentation from Microsoft for these priorities.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply Power Profile Event Priorities.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo Power Profile Event Priorities.reg`. Double-click it, then restart.

## Risk

Restart needed. `Undo Power Profile Event Priorities.reg` holds the original numbers from my PC. Export your own key first, so you can restore exactly what you had.

---

[Back to the list](../README.md)
