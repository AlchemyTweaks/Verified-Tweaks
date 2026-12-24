# Power plans

**The older set of plans. My newer test covers 39 plans in its own repo.**

<a href="https://youtu.be/2xXSMUSHpGI"><img src="https://img.youtube.com/vi/2xXSMUSHpGI/mqdefault.jpg" width="320" alt="Simplified Power Plan Management"></a>

Video: [Simplified Power Plan Management](https://youtu.be/2xXSMUSHpGI)

<a href="https://youtu.be/RPpae-YScDQ"><img src="https://img.youtube.com/vi/RPpae-YScDQ/mqdefault.jpg" width="320" alt="Best Windows Power Plan for Gaming I Tested 39 for FPS & Input Lag"></a>

Video: [Best Windows Power Plan for Gaming I Tested 39 for FPS & Input Lag](https://youtu.be/RPpae-YScDQ)

| My result | Is the setting known? | What I suggested when I tested it |
|---|---|---|
| In the video | Standard Windows feature | PC.pow and Laptop.pow |

## What it changes

| Folder | What is in it |
|---|---|
| My recommendations | `PC.pow` and `Laptop.pow` |
| Tested Power Plans | The nine plans I compared in the first video |

**The newer test:** [power-plans](https://github.com/AlchemyTweaks/power-plans), 39 plans with results. Start there.

## What I measured

The results of the newer test are in the [power-plans](https://github.com/AlchemyTweaks/power-plans) repo.

## How to use it

Open Terminal as administrator in the folder of the plan:

```
powercfg /import "%cd%\PC.pow"
powercfg /list
powercfg /setactive PASTE-THE-GUID-HERE
```

In PowerShell, replace `%cd%` with `$pwd`. **Check:** `powercfg /list` shows a star next to the active plan. **Undo:** `powercfg /setactive SCHEME_BALANCED`.

## Risk

A plan that keeps the CPU awake uses more power and makes more heat. On a laptop, use it plugged in.

---

[Back to the list](../README.md)
