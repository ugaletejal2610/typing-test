<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Result.aspx.cs" Inherits="TypingSpeedTest.Result" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Your Results - TypeSpeed</title>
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

                    <div class="text-center mb-4">
                        <div class="tt-trophy"><i class="fa-solid fa-trophy"></i></div>
                        <h1 class="fw-bold display-6 mb-2">Test Complete!</h1>
                        <p class="text-muted fs-5">Here is how you performed.</p>
                    </div>

                    <div class="tt-card p-4 p-md-5 mb-4">
                        <div class="row g-3 mb-3">
                            <div class="col-6 col-md-3">
                                <div class="result-metric">
                                    <div class="metric-icon"><i class="fa-solid fa-gauge-high"></i></div>
                                    <div class="value tt-gradient-text"><%= ResultWPM %></div>
                                    <div class="label">WPM</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="result-metric">
                                    <div class="metric-icon"><i class="fa-solid fa-bullseye"></i></div>
                                    <div class="value tt-gradient-text"><%= ResultAccuracy %>%</div>
                                    <div class="label">Accuracy</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="result-metric">
                                    <div class="metric-icon"><i class="fa-solid fa-circle-xmark"></i></div>
                                    <div class="value tt-gradient-text"><%= ResultMistakes %></div>
                                    <div class="label">Mistakes</div>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <div class="result-metric">
                                    <div class="metric-icon"><i class="fa-regular fa-clock"></i></div>
                                    <div class="value tt-gradient-text"><%= ResultTimeTaken %></div>
                                    <div class="label">Time Taken</div>
                                </div>
                            </div>
                        </div>

                        <div class="row g-3 text-center text-muted small">
                            <div class="col-6">
                                <i class="fa-solid fa-check text-success me-1"></i>Correct Characters: <strong><%= ResultCorrectChars %></strong>
                            </div>
                            <div class="col-6">
                                <i class="fa-solid fa-font me-1"></i>Total Characters Typed: <strong><%= ResultTotalTyped %></strong>
                            </div>
                        </div>
                    </div>

                    <div class="d-flex flex-column flex-md-row gap-3 justify-content-center">
                        <asp:Button ID="btnRestartSame" runat="server" Text="Try Again (Same Duration)"
                            CssClass="btn btn-tt-primary btn-lg" OnClick="btnRestartSame_Click" />
                        <asp:Button ID="btnNewTest" runat="server" Text="New Test"
                            CssClass="btn btn-tt-outline btn-lg" OnClick="btnNewTest_Click" />
                    </div>

                </div>
            </div>
        </div>
    </form>
</body>
</html>
