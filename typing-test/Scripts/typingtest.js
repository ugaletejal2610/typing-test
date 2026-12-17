// Typing Speed Test - client side engine
// Relies on two globals declared inline in TypingTest.aspx:
//   paragraphText   (string)  - the paragraph to type
//   durationSeconds (number)  - total test duration in seconds

(function () {
    "use strict";

    var paragraphEl = document.getElementById("paragraphDisplay");
    var inputEl = document.getElementById("typingInput");
    var timeLeftEl = document.getElementById("timeLeft");
    var wpmEl = document.getElementById("liveWpm");
    var accuracyEl = document.getElementById("liveAccuracy");
    var mistakesEl = document.getElementById("liveMistakes");
    var correctCountEl = document.getElementById("liveCorrectCount");
    var progressBar = document.getElementById("progressBar");

    var hdnCorrectChars = document.getElementById("hdnCorrectChars");
    var hdnTotalTyped = document.getElementById("hdnTotalTyped");
    var hdnTimeTaken = document.getElementById("hdnTimeTaken");
    var btnFinish = document.getElementById("btnFinish");

    var spans = [];
    var timerHandle = null;
    var timeLeft = durationSeconds;
    var testStarted = false;
    var testEnded = false;

    function buildParagraph() {
        paragraphEl.innerHTML = "";
        spans = [];

        for (var i = 0; i < paragraphText.length; i++) {
            var span = document.createElement("span");
            span.textContent = paragraphText[i];
            paragraphEl.appendChild(span);
            spans.push(span);
        }

        if (spans.length > 0) {
            spans[0].classList.add("current");
        }
    }

    function formatTime(totalSeconds) {
        var m = Math.floor(totalSeconds / 60);
        var s = totalSeconds % 60;
        return (m < 10 ? "0" : "") + m + ":" + (s < 10 ? "0" : "") + s;
    }

    function updateTimeDisplay() {
        timeLeftEl.textContent = formatTime(Math.max(timeLeft, 0));
    }

    function startTimer() {
        testStarted = true;

        timerHandle = setInterval(function () {
            timeLeft--;
            updateTimeDisplay();

            if (timeLeft <= 0) {
                endTest();
            }
        }, 1000);
    }

    function computeCorrectCount(typed) {
        var correct = 0;
        for (var i = 0; i < typed.length; i++) {
            if (i < paragraphText.length && typed[i] === paragraphText[i]) {
                correct++;
            }
        }
        return correct;
    }

    function refreshUI() {
        var typed = inputEl.value;
        var correct = 0;

        for (var i = 0; i < spans.length; i++) {
            spans[i].classList.remove("correct", "incorrect", "current");

            if (i < typed.length) {
                if (typed[i] === paragraphText[i]) {
                    spans[i].classList.add("correct");
                    correct++;
                } else {
                    spans[i].classList.add("incorrect");
                }
            }
        }

        if (typed.length < spans.length) {
            spans[typed.length].classList.add("current");
        }

        var total = typed.length;
        var mistakes = total - correct;
        var elapsedSeconds = testStarted ? (durationSeconds - Math.max(timeLeft, 0)) : 0;
        var elapsedMinutes = elapsedSeconds / 60;

        var wpm = elapsedMinutes > 0 ? Math.round((correct / 5) / elapsedMinutes) : 0;
        var accuracy = total > 0 ? Math.round((correct / total) * 100) : 100;

        wpmEl.textContent = wpm;
        accuracyEl.textContent = accuracy + "%";
        mistakesEl.textContent = mistakes;
        correctCountEl.textContent = correct + " / " + total;

        var progressPct = paragraphText.length > 0
            ? Math.min(100, Math.round((typed.length / paragraphText.length) * 100))
            : 0;

        progressBar.style.width = progressPct + "%";
        progressBar.setAttribute("aria-valuenow", progressPct);

        return { correct: correct, total: total };
    }

    function endTest() {
        if (testEnded) return;
        testEnded = true;

        if (timerHandle) {
            clearInterval(timerHandle);
        }

        inputEl.disabled = true;

        var typed = inputEl.value;
        var correct = computeCorrectCount(typed);
        var total = typed.length;
        var elapsedSeconds = testStarted ? (durationSeconds - Math.max(timeLeft, 0)) : durationSeconds;

        if (elapsedSeconds <= 0) {
            elapsedSeconds = durationSeconds;
        }

        hdnCorrectChars.value = correct;
        hdnTotalTyped.value = total;
        hdnTimeTaken.value = elapsedSeconds;

        // Small delay so the final highlight state is visible for a moment
        setTimeout(function () {
            btnFinish.click();
        }, 250);
    }

    function handleInput() {
        if (testEnded) return;

        if (!testStarted && inputEl.value.length > 0) {
            startTimer();
        }

        // A user can never type past the end of the given paragraph
        if (inputEl.value.length > paragraphText.length) {
            inputEl.value = inputEl.value.substring(0, paragraphText.length);
        }

        refreshUI();

        if (paragraphText.length > 0 && inputEl.value.length >= paragraphText.length) {
            endTest();
        }
    }

    function blockClipboardEvent(e) {
        e.preventDefault();
        return false;
    }

    // --- Wire up events -----------------------------------------------

    inputEl.addEventListener("input", handleInput);

    ["paste", "copy", "cut", "drop", "contextmenu"].forEach(function (evtName) {
        inputEl.addEventListener(evtName, blockClipboardEvent);
        paragraphEl.addEventListener(evtName, blockClipboardEvent);
    });

    paragraphEl.addEventListener("selectstart", function (e) {
        e.preventDefault();
        return false;
    });

    // --- Initialise -----------------------------------------------------

    buildParagraph();
    updateTimeDisplay();
    inputEl.focus();
})();
