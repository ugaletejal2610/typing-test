<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TypingTest.aspx.cs" Inherits="TypingSpeedTest.TypingTest" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Typing Test - TypeSpeed</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet" />
    <link href="Styles/site.css" rel="stylesheet" />
</head>
<body oncontextmenu="return false;">
    <form id="form1" runat="server" autocomplete="off">

        <nav class="navbar navbar-expand navbar-light">
            <div class="container d-flex justify-content-between align-items-center">
                <span class="navbar-brand tt-gradient-text mb-0"><i class="fa-solid fa-keyboard"></i>TypeSpeed</span>
                <span class="tt-badge-duration"><i class="fa-regular fa-clock me-1"></i>Duration: <%= DurationSeconds %>s</span>
            </div>
        </nav>

        <div class="container py-4 py-md-5">
            <div class="row justify-content-center">
                <div class="col-12 col-lg-9">

                    <!-- Live stats -->
                    <div class="row g-3 mb-4">
                        <div class="col-6 col-md-3">
                            <div class="stat-box">
                                <div class="stat-icon"><i class="fa-solid fa-hourglass-half"></i></div>
                                <div class="stat-value" id="timeLeft">00:00</div>
                                <div class="stat-label">Time Left</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="stat-box">
                                <div class="stat-icon"><i class="fa-solid fa-gauge-high"></i></div>
                                <div class="stat-value" id="liveWpm">0</div>
                                <div class="stat-label">WPM</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="stat-box">
                                <div class="stat-icon"><i class="fa-solid fa-bullseye"></i></div>
                                <div class="stat-value" id="liveAccuracy">100%</div>
                                <div class="stat-label">Accuracy</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3">
                            <div class="stat-box">
                                <div class="stat-icon"><i class="fa-solid fa-circle-xmark"></i></div>
                                <div class="stat-value" id="liveMistakes">0</div>
                                <div class="stat-label">Mistakes</div>
                            </div>
                        </div>
                    </div>

                    <div class="progress mb-4">
                        <div class="progress-bar" id="progressBar" role="progressbar" style="width: 0%"
                            aria-valuenow="0" aria-valuemin="0" aria-valuemax="100">
                        </div>
                    </div>

                  <!-- Paragraph -->
<div class="tt-card p-3 p-md-4 mb-4" style="height:300px; overflow-y:auto;">
    <div id="paragraphDisplay" class="h-100" onselectstart="return false;" oncopy="return false;"></div>
</div>




                    <!-- Typing input -->
                    <textarea id="typingInput" class="form-control" placeholder="Click here and start typing to begin the test..."
                        autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false"></textarea>

                    <div class="d-flex flex-wrap justify-content-between align-items-center mt-3">
                        <div class="text-muted small">
                            <i class="fa-solid fa-check-double me-1 text-success"></i>Correct / Typed: <span id="liveCorrectCount" class="fw-semibold">0 / 0</span>
                        </div>
                        <div class="d-flex gap-2 mt-2 mt-md-0">
                            <asp:Button ID="btnNewParagraph" runat="server" Text="New Paragraph"
                                CssClass="btn btn-tt-outline btn-sm" OnClick="btnNewParagraph_Click"
                                CausesValidation="false" />
                            <a href="Default.aspx" class="btn btn-outline-secondary btn-sm"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i>Exit Test</a>
                        </div>
                    </div>

                    <!-- Hidden fields used to pass final results to the server -->
                    <input type="hidden" id="hdnCorrectChars" name="hdnCorrectChars" value="0" />
                    <input type="hidden" id="hdnTotalTyped" name="hdnTotalTyped" value="0" />
                    <input type="hidden" id="hdnTimeTaken" name="hdnTimeTaken" value="0" />

                    <!-- Hidden server button triggered by JS once the test ends -->
                    <asp:Button ID="btnFinish" runat="server" Text="Finish"
                        OnClick="btnFinish_Click" CausesValidation="false"
                        Style="display: none;" />

                </div>
            </div>
        </div>

        <script>
            var paragraphText = "<%= ParagraphTextForJs %>";
            var durationSeconds = <%= DurationSeconds %>;
        </script>
        <script src="Scripts/typingtest.js"></script>
    </form>
</body>
</html>
