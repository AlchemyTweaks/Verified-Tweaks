# NVIDIA Inspector profiles

**26 profiles tested in Fortnite. Files that are identical still scored 1.5 to 2 FPS apart, so most of the ranking is noise.**

<a href="https://youtu.be/ezTm6bxWfhg"><img src="https://img.youtube.com/vi/ezTm6bxWfhg/mqdefault.jpg" width="320" alt="Exploring NVIDIA Inspector Profiles: Comprehensive Testing"></a>

Video: [Exploring NVIDIA Inspector Profiles: Comprehensive Testing](https://youtu.be/ezTm6bxWfhg)

<a href="https://youtu.be/3usZwDBX6jM"><img src="https://img.youtube.com/vi/3usZwDBX6jM/mqdefault.jpg" width="320" alt="Optimal Settings for Nvidia Control Panel & Nvidia Inspector Profiles"></a>

Video: [Optimal Settings for Nvidia Control Panel & Nvidia Inspector Profiles](https://youtu.be/3usZwDBX6jM)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| No clear difference | Driver profile settings | Neuro |

## What it changes

A `.nip` file is a list of NVIDIA driver settings for games. You import it with NVIDIA Profile Inspector.

## What I measured

Fortnite, sorted by average FPS. Latency in milliseconds.

| Profile | Average FPS | 1% low | 0.1% low | Latency |
|---|---|---|---|---|
| Cudlin | 102.22 | 53.44 | 24.44 | 12.56 |
| **Neuro** | 102.08 | 59.10 | 36.66 | **12.46** |
| KernelOS V3 | 101.04 | 59.02 | 36.76 | 12.68 |
| 0nze | 100.92 | 57.48 | 34.40 | 12.56 |
| AdamX | 100.54 | 58.62 | 36.72 | 12.74 |
| Velo | 100.50 | 58.24 | 37.16 | 12.58 |
| Nani FlashyV2 | 100.30 | 56.12 | 33.04 | 12.64 |
| XOS | 99.62 | 58.06 | 36.90 | 12.86 |
| Port | 99.04 | | | |
| Alchemy | 98.86 | 46.36 | 36.00 | 12.94 |

The other profiles were between 87.4 (Amir) and 99.4 FPS (Muren).

**How to read it.** `AdamX.nip` and `Port.nip` are the same file, byte for byte, and scored 100.54 and 99.04. `KernelOS_Performance_V2.nip` and `VALOARE.nip` are also identical and scored 96.8 and 98.8. So a gap of about 2 FPS means nothing here. Neuro was my pick for its lows and latency, but the top seven are too close to separate. I did not record a run with the driver defaults, so this table cannot tell you if any profile beats stock.

## What is known about it

NVIDIA Profile Inspector: [official releases](https://github.com/Orbmu2k/nvidiaProfileInspector/releases).

## How to use it

1. In NVIDIA Profile Inspector, export your current profiles first.
2. Import the `.nip` file and press **Apply changes**.
3. Capture the same scene before and after.

**Undo:** import your export, or press the restore button in NVIDIA Profile Inspector.

## Risk

Some profiles change image quality. Compare the picture, not only the FPS.

---

[Back to the list](../../README.md)
