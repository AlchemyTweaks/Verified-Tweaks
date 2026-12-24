# Power tweaks

**Eleven values that aim at logging and power saving. Several may not do anything on your version of Windows.**

<a href="https://youtu.be/5omPOfsJNSo"><img src="https://img.youtube.com/vi/5omPOfsJNSo/mqdefault.jpg" width="320" alt="POWER TWEAKS THAT LOWER THE LATENCY / PERF STATS ANALYSIS"></a>

Video: [POWER TWEAKS THAT LOWER THE LATENCY / PERF STATS ANALYSIS](https://youtu.be/5omPOfsJNSo)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | 1 of 11 documented | Test before use |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\Power\EnergyEstimation\TaggedEnergy`

| Value | Data |
|---|---|
| `DisableTaggedEnergyLogging` | `1` |
| `TelemetryMaxApplication` | `0` |
| `TelemetryMaxTagPerApplication` | `0` |

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Throttle`

| Value | Data |
|---|---|
| `PerfEnablePackageIdle` | `0` |

`HKLM\SYSTEM\CurrentControlSet\Control\Power`

| Value | Data |
|---|---|
| `PlatformAoAcOverride` | `0` |

`HKLM\SYSTEM\CurrentControlSet\Control\Processor`

| Value | Data |
|---|---|
| `CPPCEnable` | `0` |
| `AllowPepPerfStates` | `0` |

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\I/O System`

| Value | Data |
|---|---|
| `CountOperations` | `0` |

`HKLM\SOFTWARE\Policies\Microsoft\Windows\fssProv`

| Value | Data |
|---|---|
| `EncryptProtocol` | `0` |

`HKLM\SYSTEM\CurrentControlSet\Services\pci\Parameters`

| Value | Data |
|---|---|
| `ASPMOptOut` | `1` |

`HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Schedule`

| Value | Data |
|---|---|
| `DisableRpcOver` | `1` |

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

- `EncryptProtocol` is a [documented policy](https://learn.microsoft.com/windows/client-management/mdm/policy-csp-admx-fileservervssprovider) for shadow copies of file shares on servers. It has no role on a gaming PC.
- `PlatformAoAcOverride` appears in Microsoft Q&A answers for switching Modern Standby off. It is not in the official documentation, and it only matters on devices that use Modern Standby.
- I found no public documentation for the rest.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Power Tweaks.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Revert Power Tweaks.reg`. Double-click it, then restart.

## Risk

`PlatformAoAcOverride` changes how a laptop sleeps. Restart needed.

---

[Back to the list](../README.md)
