# Countdown timer

Use `timer="MM:SS"`. Minutes can exceed 59.

| Markdown | Description | Screenshot |
| --- | --- | --- |
| `## Pair work {timer="05:00"}` | Heading | ![Five-minute timer to the right of the heading](screenshots/heading.png) |
| `::: {.center timer="2:00"}`<br>`:::` | Centered block | ![Two-minute timer centered on the slide](screenshots/center.png) |
| `- Sketch a line on your own. []{timer="00:30"}` | Inline bullet | ![Thirty-second timer beside a list item](screenshots/bullet.png) |

Click the digits to start, pause or resume. ↺ resets the timer.

| Running | Last 30 seconds | Time’s up |
| :---: | :---: | :---: |
| ![White digits at 00:32](screenshots/running.png) | ![Amber digits at 00:30](screenshots/warning.png) | ![Red digits at 00:00](screenshots/finished.png) |

## Alarm

Add `.alarm` to play [a joyful tune](sunny-steps.mp3) once at zero.

```markdown
## Pair work {.alarm timer="05:00"}
```

## Under the hood

The [installer](../install.sh) downloads [EasyTimer.js](https://github.com/albert-gonzalez/easytimer.js) for the countdown and [DSEG7 Classic Bold](https://github.com/keshikan/DSEG) for the digits.
