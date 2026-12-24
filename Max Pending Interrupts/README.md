# Max Pending Interrupts

**I am 99% sure that these settings do not exist. Kept here so you can recognise them.**

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| Not tested | No source found | Be careful |

## What it changes

<details>
<summary><b>Apply Max Pending Interrupts.reg</b>, 53 values</summary>

`HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment`

| Value | Data |
|---|---|
| `CPU_MAX_PENDING_INTERRUPTS` | `0` |
| `CPU_MAX_PENDING_IO` | `0` |
| `CPU_IDLE_POLICY` | `0` |
| `CPU_BOOST_POLICY` | `2` |
| `CPU_MAX_FREQUENCY` | `100` |
| `CPU_INTERRUPT_BALANCE_POLICY` | `1` |
| `MKL_DEBUG_CPU_TYPE` | `10` |
| `IO_COMPLETION_POLICY` | `0` |
| `IO_REQUEST_LIMIT` | `1024` |
| `DISK_MAX_PENDING_IO` | `0` |
| `IO_PRIORITY` | `0` |
| `DISK_MAX_PENDING_INTERRUPTS` | `0` |
| `IO_MAX_PENDING_INTERRUPTS` | `0` |
| `POWER_THROTTLE_POLICY` | `0` |
| `POWER_IDLE_TIMEOUT` | `0` |
| `CPU_POWER_POLICY` | `1` |
| `DISABLE_DYNAMIC_TICK` | `yes` |
| `MEMORY_MAX_ALLOCATION` | `0` |
| `MEMORY_LATENCY_POLICY` | `0` |
| `MEMORY_PREFETCH_POLICY` | `2` |
| `MEMORY_MAX_PENDING_INTERRUPTS` | `0` |
| `DWM_MAX_PENDING_INTERRUPTS` | `0` |
| `DWM_COMPOSITOR_MAX_PENDING_INTERRUPTS` | `0` |
| `NETWORK_BUFFER_SIZE` | `512` |
| `NETWORK_INTERRUPT_COALESCING` | `0` |
| `NETWORK_MAX_PENDING_INTERRUPTS` | `0` |
| `TIMER_RESOLUTION` | `0` |
| `THREAD_SCHEDULER_POLICY` | `0` |
| `GPU_MAX_PENDING_INTERRUPTS` | `0` |
| `NETWORK_ADAPTER_PENDING_INTERRUPTS` | `0` |
| `NETWORK_ADAPTER_MAX_PENDING_IO` | `0` |
| `NETWORK_ADAPTER_INTERRUPT_MODERATION` | `0` |
| `NETWORK_ADAPTER_MAX_PENDING_INTERRUPTS` | `0` |
| `STORAGE_DEVICE_PENDING_INTERRUPTS` | `0` |
| `STORAGE_DEVICE_MAX_PENDING_IO` | `0` |
| `STORAGE_DEVICE_COMPLETION_POLICY` | `0` |
| `STORAGE_MAX_PENDING_INTERRUPTS` | `0` |
| `STORAGE_DEVICE_MAX_PENDING_INTERRUPTS` | `0` |
| `USB_DEVICE_PENDING_INTERRUPTS` | `0` |
| `USB_DEVICE_MAX_PENDING_IO` | `0` |
| `USB_MAX_PENDING_INTERRUPTS` | `0` |
| `USB_DEVICE_MAX_PENDING_INTERRUPTS` | `0` |
| `PCIE_DEVICE_PENDING_INTERRUPTS` | `0` |
| `PCIE_DEVICE_MAX_PENDING_IO` | `0` |
| `PCIE_MAX_PENDING_INTERRUPTS` | `0` |
| `PCIE_DEVICE_MAX_PENDING_INTERRUPTS` | `0` |
| `GPU_PENDING_INTERRUPTS` | `0` |
| `GPU_MAX_PENDING_COMPUTE` | `0` |
| `GPU_MAX_PENDING_RENDER` | `0` |
| `DEVICE_PENDING_INTERRUPTS` | `0` |
| `DEVICE_MAX_PENDING_IO` | `0` |
| `DEVICE_COMPLETION_POLICY` | `0` |
| `DEVICE_MAX_PENDING_INTERRUPTS` | `0` |

</details>

## What I measured

I have no measurements and no video for this one.

## What is known about it

The file adds names such as `CPU_MAX_PENDING_INTERRUPTS` as environment variables. An environment variable does something only if a program looks for that exact name, and I found nothing in Windows that does. `Full list of names.txt` is the longer list that circulates online.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** nothing. I do not recommend applying this.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo Max Pending Interrupts.reg`. Double-click it, then restart.

## Risk

If you applied it in the past, run the undo file.

## Credits

Found by Kizzimo.

---

[Back to the list](../README.md)
