class SlideTimer {
    constructor(duration) {
        const [minutes, seconds] = duration.split(":").map(Number);
        this.duration = minutes * 60 + seconds;
        this.countdown = new easytimer.Timer({
            countdown: true,
            startValues: { seconds: this.duration }
        });

        this.button = document.createElement("button");
        this.button.type = "button";
        this.button.className = "timer";
        this.button.addEventListener("click", () => this.toggle());
        this.countdown.on("secondsUpdated", () => this.updateDisplay());
        this.updateDisplay(this.duration);
    }

    createControls() {
        const reset = document.createElement("button");
        reset.type = "button";
        reset.textContent = "↺";
        reset.setAttribute("aria-label", "Reset timer");
        reset.addEventListener("click", () => this.reset());

        const controls = document.createElement("span");
        controls.className = "timer-controls screen-only";
        controls.append(this.button, reset);
        // Keep Reveal's slide shortcuts from swallowing button activation.
        controls.addEventListener("keydown", event => {
            if (event.key === " " || event.key === "Enter") event.stopPropagation();
        });

        return controls;
    }

    attachTo(target) {
        if (target.classList.contains("alarm")) {
            const template = document.getElementById("timer-alarm");
            this.alarm = new Audio(template.content.querySelector("audio").src);
            this.countdown.on("targetAchieved", () => {
                this.alarm.play().catch(error => console.warn("Timer alarm:", error));
            });
        }

        const controls = this.createControls();
        if (target.matches("div, span")) {
            target.append(controls);
            return;
        }

        const header = document.createElement("header");
        header.className = "timer-header";
        target.replaceWith(header);
        header.append(target, controls);
    }

    toggle() {
        if (this.countdown.isRunning()) {
            this.countdown.pause();
        } else {
            this.stopAlarm();
            this.countdown.start();
        }
        this.updateDisplay();
    }

    reset() {
        this.stopAlarm();
        // EasyTimer's reset() starts counting immediately.
        this.countdown.stop();
        this.updateDisplay(this.duration);
    }

    stopAlarm() {
        if (!this.alarm) return;
        this.alarm.pause();
        this.alarm.currentTime = 0;
    }

    updateDisplay(remaining = this.countdown.getTotalTimeValues().seconds) {
        // A delayed tick can arrive after zero. Keep hours in the minute count.
        remaining = Math.max(0, remaining);
        const minutes = String(Math.floor(remaining / 60)).padStart(2, "0");
        const seconds = String(remaining % 60).padStart(2, "0");
        const running = remaining > 0 && this.countdown.isRunning();
        const action = running ? "Pause" : this.countdown.isPaused() ? "Resume" : "Start";

        this.button.textContent = `${minutes}:${seconds}`;
        this.button.classList.toggle("running", running);
        this.button.classList.toggle("warning", remaining <= 30);
        this.button.classList.toggle("finished", remaining === 0);
        this.button.setAttribute("aria-label", `${action} timer, ${this.button.textContent}`);
    }
}

document.addEventListener("DOMContentLoaded", () => {
    // Pandoc also copies a slide heading's attributes onto its section.
    const targets = ".slides :is(h1, h2, h3, h4, h5, h6, div, span)[data-timer]";
    for (const target of document.querySelectorAll(targets)) {
        new SlideTimer(target.dataset.timer).attachTo(target);
    }
});

// A hidden button must not capture Space on the next slide.
document.addEventListener("slidechanged", event => {
    event.previousSlide?.querySelector(".timer-controls :focus")?.blur();
});
