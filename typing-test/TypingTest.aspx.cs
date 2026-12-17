using System;

namespace TypingSpeedTest
{
    public partial class TypingTest : System.Web.UI.Page
    {
        protected string ParagraphTextForJs = "";
        protected int DurationSeconds = 60;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["ParagraphText"] == null || Session["Duration"] == null)
            {
                Response.Redirect("Default.aspx", false);
                return;
            }

            string paragraph = Session["ParagraphText"].ToString();
            string durationStr = Session["Duration"].ToString();

            DurationSeconds = ParseDuration(durationStr);
            ParagraphTextForJs = EscapeForJs(paragraph);
        }

        private int ParseDuration(string val)
        {
            int seconds;
            if (!int.TryParse(val, out seconds))
            {
                seconds = 60;
            }
            return seconds;
        }

        private string EscapeForJs(string input)
        {
            if (string.IsNullOrEmpty(input)) return "";
            return input
                .Replace("\\", "\\\\")
                .Replace("\"", "\\\"")
                .Replace("\r", "")
                .Replace("\n", " ");
        }

        /// <summary>
        /// Called via a hidden button click (triggered by JS) once the test
        /// finishes, either because time ran out or the paragraph was completed.
        /// All final WPM / Accuracy / Mistakes calculations are done here in C#.
        /// </summary>
        protected void btnFinish_Click(object sender, EventArgs e)
        {
            int correctChars, totalTyped, timeTakenSeconds;

            int.TryParse(Request.Form["hdnCorrectChars"], out correctChars);
            int.TryParse(Request.Form["hdnTotalTyped"], out totalTyped);
            int.TryParse(Request.Form["hdnTimeTaken"], out timeTakenSeconds);

            if (timeTakenSeconds <= 0)
            {
                timeTakenSeconds = DurationSeconds;
            }

            int mistakes = totalTyped - correctChars;
            if (mistakes < 0) mistakes = 0;

            double minutes = timeTakenSeconds / 60.0;
            double wpm = minutes > 0 ? (correctChars / 5.0) / minutes : 0;
            double accuracy = totalTyped > 0 ? ((double)correctChars / totalTyped) * 100.0 : 100.0;

            Session["ResultWPM"] = Math.Round(wpm, 2);
            Session["ResultAccuracy"] = Math.Round(accuracy, 2);
            Session["ResultMistakes"] = mistakes;
            Session["ResultCorrectChars"] = correctChars;
            Session["ResultTotalTyped"] = totalTyped;
            Session["ResultTimeTaken"] = timeTakenSeconds;

            Response.Redirect("Result.aspx", false);
        }

        /// <summary>
        /// Loads a different random paragraph while keeping the same duration.
        /// </summary>
        protected void btnNewParagraph_Click(object sender, EventArgs e)
        {
            string duration = Session["Duration"] != null ? Session["Duration"].ToString() : "60";
            int seconds = ParseDuration(duration);

            Session["ParagraphText"] = ParagraphBank.GetParagraphForDuration(seconds);
            Session["Duration"] = duration;

            Response.Redirect("TypingTest.aspx", false);
        }
    }
}
