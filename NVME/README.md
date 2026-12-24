# NVMe driver values

**The average DPC time of the driver was 11% lower, but the runs overlap and none of the 15 names is documented.**

<a href="https://youtu.be/ajM7Nelf6Uc"><img src="https://img.youtube.com/vi/ajM7Nelf6Uc/mqdefault.jpg" width="320" alt="Testing NVMe Tweaks"></a>

Video: [Testing NVMe Tweaks](https://youtu.be/ajM7Nelf6Uc)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | No public documentation | Tested |

## What it changes

<details>
<summary><b>Apply NVME Tweaks.bat</b>, 30 values</summary>

`HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters`

| Value | Data |
|---|---|
| `QueueDepth` | 64 (`0x40`) |
| `NvmeMaxReadSplit` | `4` |
| `NvmeMaxWriteSplit` | `4` |
| `ForceFlush` | `1` |
| `ImmediateData` | `1` |
| `MaxSegmentsPerCommand` | 256 (`0x100`) |
| `MaxOutstandingCmds` | 256 (`0x100`) |
| `ForceEagerWrites` | `1` |
| `MaxQueuedCommands` | 256 (`0x100`) |
| `MaxOutstandingIORequests` | 256 (`0x100`) |
| `NumberOfRequests` | 1500 (`0x5dc`) |
| `IoSubmissionQueueCount` | `3` |
| `IoQueueDepth` | 64 (`0x40`) |
| `HostMemoryBufferBytes` | 1500 (`0x5dc`) |
| `ArbitrationBurst` | 256 (`0x100`) |

`HKLM\SYSTEM\CurrentControlSet\Control\StorNVMe\Parameters\Device`

| Value | Data |
|---|---|
| `QueueDepth` | 64 (`0x40`) |
| `NvmeMaxReadSplit` | `4` |
| `NvmeMaxWriteSplit` | `4` |
| `ForceFlush` | `1` |
| `ImmediateData` | `1` |
| `MaxSegmentsPerCommand` | 256 (`0x100`) |
| `MaxOutstandingCmds` | 256 (`0x100`) |
| `ForceEagerWrites` | `1` |
| `MaxQueuedCommands` | 256 (`0x100`) |
| `MaxOutstandingIORequests` | 256 (`0x100`) |
| `NumberOfRequests` | 1500 (`0x5dc`) |
| `IoSubmissionQueueCount` | `3` |
| `IoQueueDepth` | 64 (`0x40`) |
| `HostMemoryBufferBytes` | 1500 (`0x5dc`) |
| `ArbitrationBurst` | 256 (`0x100`) |

</details>

## What I measured

PC B (i5-10400F, RX 5700 XT, 16 GB, Windows 10 22H2), Valorant, 10 runs per state, `stornvme.sys` DPC time in microseconds.

| | Before | After |
|---|---|---|
| Average | 3.095 | 2.755 |
| Highest | 4.74 | 4.17 |

Single runs before and after overlap. A difference of 0.3 microseconds in a storage driver is not something you can feel.

## What is known about it

The only value I found documented for this driver is `IoTimeoutValue`, and it is not in this set. I found no public documentation for the names used here.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply NVME Tweaks.bat`.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Revert NVME Tweaks.bat`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

This is your storage driver. Back up first. Restart needed.

---

[Back to the list](../README.md)
