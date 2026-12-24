# Verified Tweaks

Windows and driver tweaks that I tested on video. For each one you get the video, the exact values, my numbers, what is known about the setting, and an undo file.

**"Verified" means that I tested it. It does not mean that it makes your PC faster.** Most of these tweaks made no clear difference, and a few made things worse. That is in the table too.

**Short on time?** Read the [playbook (PDF)](Alchemy%20Tweaks%20Playbook.pdf): what to skip, what to test, and how to test it.

## The tweaks

### Kernel

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [DPC kernel values](Kernel/DPC%20Kernel%20Tweaks) | No clear difference | Partly | Recommended | [watch](https://youtu.be/4OrEytGFdK4) |
| [Kernel values](Kernel/Kernel%20Tweaks) | No clear difference | 2 of 14 names | Recommended | [watch](https://youtu.be/YaIVoqRo5-g) |
| [Threaded DPCs off](Kernel/Thread%20DPC) | No clear difference | Microsoft docs | Recommended | [watch](https://youtu.be/-z7iBgm1hec) |
| [SplitLargeCaches](Kernel/SplitLargeCaches) | In the video | Kernel name, Windows 11 25H2 | Recommended | [watch](https://youtu.be/S2Q_OtkiD-Q) |
| [Interrupt steering off](InterruptSteering) | In the video | Kernel name | Recommended | [watch](https://youtu.be/Gazv0q3njYU) |

### Scheduler and system

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [Win32PrioritySeparation](Win32PrioritySeparation) | No clear difference | Microsoft blog | Recommended 0x24 | [watch](https://youtu.be/bqDMG1ZS-Yw) |
| [MMCSS: AlwaysOn, LazyMode and LazyModeTimeout](Multimedia%20Class%20Scheduler%20Service%20%28MMCS%29) | No clear difference | Service documented, values not | Best run: LazyModeTimeout 25000 | [watch](https://youtu.be/FxpRL7wheGc) |
| [SystemResponsiveness](Multimedia%20Class%20Scheduler%20Service%20%28MMCS%29/SystemResponsiveness) | No clear difference | Microsoft docs | Compared four values | [watch](https://youtu.be/5yWqzUBJd6Y) |
| [System performance under load](Improve%20system%20performance%20underload) | In the video | Partly | Not recommended | [watch](https://youtu.be/8kanhFQ8Bzw) |

### Power

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [Power profile event priorities](Power%20Profile%20Events%20Priorities%20Tweaks) | In the video | No public documentation | Tested | [watch](https://youtu.be/1htx4ftrWEM) |
| [Power tweaks](Power%20Tweaks%20%2812-Nov-25%29) | In the video | 1 of 11 documented | Test before use | [watch](https://youtu.be/5omPOfsJNSo) |
| [Power plans](Power%20Plans) | In the video | Standard Windows feature | PC.pow and Laptop.pow | [watch](https://youtu.be/2xXSMUSHpGI) |
| [Event Processor off](Event%20Processor%20Registry) | In the video | No public documentation | Tested | [watch](https://youtu.be/AWHyvVOMCcY) |

### Storage and network

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [NVMe driver values](NVME) | No clear difference | No public documentation | Tested | [watch](https://youtu.be/ajM7Nelf6Uc) |
| [NetworkThrottlingIndex](Network/NetworkThrottlingIndex) | Worse when disabled | Known, no current Microsoft page | Compared both | [watch](https://youtu.be/EmdosMT5TtA) |

### Graphics

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [Desktop Window Manager values](DWM) | In the video | No public documentation | Recommended | [watch](https://youtu.be/sXmdkHAMtvw) |
| [D3D11 and D3D12 values](DirectX/D3D11%20-%20D3D12%20Tweaks) | No clear difference | No public documentation | Recommended | [watch](https://youtu.be/itTcqcJxtbo) |
| [Direct3D values](DirectX/Direct3D%20Tweaks) | Worse | No public documentation | Not recommended | [watch](https://youtu.be/fhrdDaLCrMo) |
| [DirectX values, five sets](DirectX/DirectX%20Tweaks) | In the video | No public documentation | Recommended set 2 | [watch](https://youtu.be/2uuBh--jxi4) |

### AMD Radeon

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [AMD control panel settings](AMD%20Radeon/AMD%20Control%20Panel) | In the video | Standard driver settings | My own settings | [watch](https://youtu.be/nuUV2RoPOWc) |
| [AMD Tweak Melody](AMD%20Radeon/AMD%20Tweak%20Melody) | In the video | No public documentation | Recommended | [watch](https://youtu.be/nuUV2RoPOWc) |
| [AMD pre-rendered frames](AMD%20Radeon/Pre%20Rendered%20Frames) | No clear difference | No public documentation | Suggested 1 | [watch](https://youtu.be/D6sk4pPMewc) |

### NVIDIA

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [NVIDIA driver tweaks](Nvidia) | Worse as a set | No public documentation | Recommended all | [watch](https://youtu.be/ctzJWRNnbaw) |
| [NVIDIA Inspector profiles](Nvidia/Nvidia%20Inspector%20Profiles) | No clear difference | Driver profile settings | Neuro | [watch](https://youtu.be/ezTm6bxWfhg) |

### No source found

| Tweak | My result | Is the setting known? | I suggested then | Video |
|---|---|---|---|---|
| [Max Pending Interrupts](Max%20Pending%20Interrupts) | Not tested | No source found | Be careful | none |

**HPET and Windows timers:** [Alchemy HPET Package.zip](Alchemy%20HPET%20Package.zip) has the test tool and the full report. Forcing the platform clock made timer reads 273 times slower, and `useplatformtick` cost 5.3% FPS. Leave the timers at default. [Video](https://youtu.be/5B-Cs8LXSs0), [article](https://alchemytweaks.com/blog/hpet-windows-11-what-we-measured).

## Before you apply anything

1. **Create a restore point.** Press Start, type `Create a restore point`, press **Create**.
2. **One tweak at a time.** With five changes at once you cannot tell which one helped or broke something.
3. **Capture before and after.** Same scene, same length, at least 3 runs each. [How to benchmark a tweak](https://alchemytweaks.com/guides/benchmark-a-tweak).
4. **Check that it was written.** `.bat` files print `[OK]` or `[FAIL]` for every value. For `.reg` files, drop the file on `Check a reg file.bat` in this folder. It only reads.
5. **If you see no gain, undo it.** The page of each tweak names the file that takes it back.

> [!WARNING]
> Use a test machine or a second Windows installation if you can. You apply these files at your own risk.

## How to read the results

"I suggested then" is what I wrote when I published the video. Read it together with the numbers next to it.

| Result | Meaning |
|---|---|
| Worse | The averages moved clearly in the wrong direction on my PC |
| No difference, no clear difference | The gap is small enough to be normal variation |
| In the video | I have no results table outside the video, so I quote no numbers |

| Is the setting known? | Meaning |
|---|---|
| Microsoft docs | There is a Microsoft page, linked in the folder |
| Kernel name | The Windows kernel contains the name as a setting, but Microsoft does not explain it |
| No public documentation, no source found | I looked and found nothing I can link. That does not prove that Windows ignores it |

**Test PCs.** PC A: i3-4130, GTX 1050 Ti, 8 GB, Windows 10 22H2. PC B: i5-10400F, RX 5700 XT, 16 GB, Windows 10 22H2.

**Limits.** Each result comes from one PC and usually one test session. The older tests were not repeated across restarts and I did not record the order of the runs. My newer tests are stricter, for example [timer resolution](https://github.com/AlchemyTweaks/timer-resolution). Your hardware can give a different answer.

## More

- [YouTube](https://www.youtube.com/@Alchemytweaks), [Discord](https://discord.com/invite/jwZXATBjhR) and the free [guides](https://alchemytweaks.com/guides)
- [Experimental-Tweaks](https://github.com/AlchemyTweaks/Experimental-Tweaks) for less certain ideas, [Officially-Verified](https://github.com/AlchemyTweaks/Officially-Verified) for settings where I looked for a published source first, [Tools](https://github.com/AlchemyTweaks/Tools) for the programs I use
- Found a mistake, or got a different result? Open an issue with your hardware, Windows build and captures. Results that disagree with mine are welcome.
- If you would rather have your own PC measured, that is my work: [alchemytweaks.com/services](https://alchemytweaks.com/services)
