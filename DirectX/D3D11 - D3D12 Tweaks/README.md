# D3D11 and D3D12 values

**+1.2% average FPS on one PC, with a slightly lower 0.1% low. I found no documentation for any of the 14 names.**

<a href="https://youtu.be/itTcqcJxtbo"><img src="https://img.youtube.com/vi/itTcqcJxtbo/mqdefault.jpg" width="320" alt="Testing DirectX Registry Tweaks #2"></a>

Video: [Testing DirectX Registry Tweaks #2](https://youtu.be/itTcqcJxtbo)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | No public documentation | Recommended |

## What it changes

`HKLM\SOFTWARE\Microsoft\DirectX`

| Value | Data |
|---|---|
| `D3D12_ENABLE_UNSAFE_COMMAND_BUFFER_REUSE` | `1` |
| `D3D12_ENABLE_RUNTIME_DRIVER_OPTIMIZATIONS` | `1` |
| `D3D12_RESOURCE_ALIGNMENT` | `1` |
| `D3D11_MULTITHREADED` | `1` |
| `D3D12_MULTITHREADED` | `1` |
| `D3D11_DEFERRED_CONTEXTS` | `1` |
| `D3D12_DEFERRED_CONTEXTS` | `1` |
| `D3D11_ALLOW_TILING` | `1` |
| `D3D11_ENABLE_DYNAMIC_CODEGEN` | `1` |
| `D3D12_ALLOW_TILING` | `1` |
| `D3D12_CPU_PAGE_TABLE_ENABLED` | `1` |
| `D3D12_HEAP_SERIALIZATION_ENABLED` | `1` |
| `D3D12_MAP_HEAP_ALLOCATIONS` | `1` |
| `D3D12_RESIDENCY_MANAGEMENT_ENABLED` | `1` |

## What I measured

PC B (i5-10400F, RX 5700 XT, 16 GB, Windows 10 22H2), Valorant.

| | Before | After |
|---|---|---|
| Average FPS | 475.2 | 480.7 |
| 1% low | 390.8 | 395.4 |
| 0.1% low | 358.8 | 353.8 |
| `dxgkrnl.sys` DPC average in game (us) | 12.573 | 11.722 |
| `dxgkrnl.sys` DPC average on the desktop (us) | 5.484 | 5.381 |

## What is known about it

The names look like DirectX options, but I found no public documentation that DirectX reads them from this key. Treat the result as unexplained.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply D3D11 - D3D12 Tweaks.bat`.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo D3D11 - D3D12 Tweaks.bat`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Restart needed.

---

[Back to the list](../../README.md)
