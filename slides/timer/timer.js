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

    attachTo(heading) {
        const reset = document.createElement("button");
        reset.type = "button";
        reset.textContent = "↺";
        reset.setAttribute("aria-label", "Reset timer");
        reset.addEventListener("click", () => this.reset());

        const controls = document.createElement("div");
        controls.className = "timer-controls screen-only";
        controls.append(this.button, reset);
        // Keep Reveal's slide shortcuts from swallowing button activation.
        controls.addEventListener("keydown", event => {
            if (event.key === " " || event.key === "Enter") event.stopPropagation();
        });

        const header = document.createElement("header");
        header.className = "timer-header";
        heading.replaceWith(header);
        header.append(heading, controls);
    }

    toggle() {
        if (this.countdown.isRunning()) {
            this.countdown.pause();
        } else {
            this.countdown.start();
        }
        this.updateDisplay();
    }

    reset() {
        // EasyTimer's reset() starts counting immediately.
        this.countdown.stop();
        this.updateDisplay(this.duration);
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
    const headings = document.querySelectorAll(
        ".slides :is(h1, h2)[data-timer]"
    );

    for (const heading of headings) {
        const timer = new SlideTimer(heading.dataset.timer);
        timer.attachTo(heading);
    }
});

// A hidden button must not capture Space on the next slide.
document.addEventListener("slidechanged", event => {
    event.previousSlide?.querySelector(".timer-controls :focus")?.blur();
});
