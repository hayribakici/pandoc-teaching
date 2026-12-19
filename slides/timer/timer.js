document.addEventListener("DOMContentLoaded", () => {
    const headings = document.querySelectorAll(
        ".slides :is(h1, h2)[data-timer]"
    );

    for (const heading of headings) {
      const header = document.createElement("header");
      header.className = "timer-header";

      const timer = document.createElement("button");
      timer.type = "button";
      timer.className = "timer";
      timer.textContent = heading.dataset.timer;

      heading.replaceWith(header);
      header.append(heading, timer);
    }
});
