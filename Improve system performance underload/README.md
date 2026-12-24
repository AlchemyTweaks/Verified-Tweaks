# System performance under load

**Four older tweaks that I tested and do not recommend.**

<a href="https://youtu.be/8kanhFQ8Bzw"><img src="https://img.youtube.com/vi/8kanhFQ8Bzw/mqdefault.jpg" width="320" alt="Improve Windows Performance underload (Performance Analysis)"></a>

Video: [Improve Windows Performance underload (Performance Analysis)](https://youtu.be/8kanhFQ8Bzw)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | Partly | Not recommended |

## What it changes

| File | What it writes | What is known |
|---|---|---|
| Increase the number of kernel threads | `AdditionalCriticalWorkerThreads` and `AdditionalDelayedWorkerThreads`, one per logical CPU | Documented by Microsoft for [file servers](https://learn.microsoft.com/windows-server/administration/performance-tuning/role/file-server/smb-file-server), default 0 |
| disabledynamictick | Boot option `disabledynamictick yes` | Documented, [for debugging only](https://learn.microsoft.com/windows-hardware/drivers/devtest/bcdedit--set) |
| Distribute Timers | `DistributeTimers` = 1 | Not found in the Windows 10 22H2 files I searched |
| Disable NTFS tunnelling | `MaximumTunnelEntries` = 0 | An old Microsoft setting for how renamed files keep their creation time. Nothing to do with FPS |

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here. For `disabledynamictick` I have a newer test: 0.78% higher FPS in one session, not repeated. See the [HPET article](https://alchemytweaks.com/blog/hpet-windows-11-what-we-measured) and [video](https://youtu.be/5B-Cs8LXSs0).

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** the file you want to test.
3. **Check:** the `.bat` file prints `[OK]` or `[FAIL]` for every value and a `RESULT` line. For a `.reg` file, drop it on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** the matching file in `Reverts`.

Run `.bat` files with a right-click and **Run as administrator**.

## Risk

Suspend BitLocker before you touch boot options, or Windows may ask for the recovery key. Restart needed.

## Credits

The worker threads script was made by PRDGY_Ace.

---

[Back to the list](../README.md)
