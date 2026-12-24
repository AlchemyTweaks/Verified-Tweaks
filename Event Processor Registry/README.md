# Event Processor off

**Turns off `EventProcessorEnabled` in the power settings.**

<a href="https://youtu.be/AWHyvVOMCcY"><img src="https://img.youtube.com/vi/AWHyvVOMCcY/mqdefault.jpg" width="320" alt="Can you lower System Latency by Disabling `Event Processor` ? - Performance Analysis"></a>

Video: [Can you lower System Latency by Disabling `Event Processor` ? - Performance Analysis](https://youtu.be/AWHyvVOMCcY)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | No public documentation | Tested |

## What it changes

`HKLM\SYSTEM\CurrentControlSet\Control\Power`

| Value | Data |
|---|---|
| `EventProcessorEnabled` | `0` |

## What I measured

The results are in the video. There is no separate table for this one, so I quote no numbers here.

## What is known about it

I found no public documentation from Microsoft for `EventProcessorEnabled`.

## Apply, check, undo

1. Create a restore point: press Start, type `Create a restore point`, press **Create**.
2. **Apply:** `Apply Event Processor off.reg`. Double-click it and accept the prompt.
3. **Check:** drop the `.reg` file on [`Check a reg file.bat`](../Check%20a%20reg%20file.bat). It reads the registry and shows `[OK]` or `[FAIL]` for every value.
4. Restart Windows, then capture the same scene you captured before.
5. **Undo:** `Undo Event Processor off.reg`. Double-click it, then restart.

## Risk

Restart needed.

---

[Back to the list](../README.md)
