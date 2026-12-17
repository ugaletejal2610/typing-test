<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="TypingSpeedTest.Default" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Typing Speed Test</title>
      <link rel="icon" type="image/x-icon" href="~/favicon.ico" />
    <link rel="icon" sizes="32x32" href="~/favicon-32x32.png" />
<link rel="icon" sizes="16x16" href="~/favicon-16x16.png" />
<link rel="apple-touch-icon" href="~/apple-touch-icon.png" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet" />
    <link href="Styles/site.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand navbar-light">
            <div class="container">
                <span class="navbar-brand tt-gradient-text"><i class="fa-solid fa-keyboard"></i> TypeSpeed</span>
            </div>
        </nav>

        <div class="container py-4 py-md-5">
            <div class="row justify-content-center">
                <div class="col-12 col-lg-8">

                    <div class="text-center mb-4 mb-md-5">
                        <div class="tt-hero-icon"><i class="fa-solid fa-bolt"></i></div>
                        <h1 class="fw-bold display-6 mb-2">Test Your Typing Speed</h1>
                        <p class="text-muted fs-5">No login. No registration. Just pick a duration and start typing.</p>
                    </div>

                    <div class="tt-card p-4 p-md-5">
                        <h5 class="fw-semibold mb-3"><i class="fa-solid fa-stopwatch me-2 text-primary"></i>1. Choose your test duration</h5>

                        <div class="row g-3 mb-4" id="durationOptions">
                            <div class="col-6 col-md-3 duration-option">
                                <input type="radio" name="duration" id="dur30" value="30" checked="checked" />
                                <label for="dur30"><span class="du-icon"><i class="fa-solid fa-hourglass-start"></i></span>30 Sec</label>
                            </div>
                            <div class="col-6 col-md-3 duration-option">
                                <input type="radio" name="duration" id="dur60" value="60" />
                                <label for="dur60"><span class="du-icon"><i class="fa-solid fa-hourglass-half"></i></span>1 Min</label>
                            </div>
                            <div class="col-6 col-md-3 duration-option">
                                <input type="radio" name="duration" id="dur120" value="120" />
                                <label for="dur120"><span class="du-icon"><i class="fa-solid fa-hourglass-end"></i></span>2 Min</label>
                            </div>
                            <div class="col-6 col-md-3 duration-option">
                                <input type="radio" name="duration" id="dur300" value="300" />
                                <label for="dur300"><span class="du-icon"><i class="fa-solid fa-clock"></i></span>5 Min</label>
                            </div>
                        </div>

                        <h5 class="fw-semibold mb-3"><i class="fa-solid fa-flag-checkered me-2 text-primary"></i>2. Start typing</h5>
                        <p class="text-muted mb-4">A random paragraph will be shown. The timer starts automatically the moment you press your first key.</p>

                        <div class="d-grid">
                            <asp:Button ID="btnStartTest" runat="server" Text="Start Test"
                                CssClass="btn btn-tt-primary btn-lg" OnClick="btnStartTest_Click" />
                        </div>
                    </div>

                    <div class="row g-3 mt-4 text-center">
                        <div class="col-4">
                            <div class="stat-box">
                                <div class="stat-icon"><i class="fa-solid fa-gauge-high"></i></div>
                                <div class="stat-value">WPM</div>
                                <div class="stat-label">Live Speed</div>
                            </div>
                        </div>
                        <div class="col-4">
                            <div class="stat-box">
                                <div class="stat-icon"><i class="fa-solid fa-bullseye"></i></div>
                                <div class="stat-value">%</div>
                                <div class="stat-label">Accuracy</div>
                            </div>
                        </div>
                        <div class="col-4">
                            <div class="stat-box">
                                <div class="stat-icon"><i class="fa-solid fa-circle-xmark"></i></div>
                                <div class="stat-value">#</div>
                                <div class="stat-label">Mistakes</div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </form>
</body>
</html>
