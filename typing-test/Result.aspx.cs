using System;

namespace TypingSpeedTest
{
    public partial class Result : System.Web.UI.Page
    {
        protected string ResultWPM = "0";
        protected string ResultAccuracy = "0";
        protected string ResultMistakes = "0";
        protected string ResultCorrectChars = "0";
        protected string ResultTotalTyped = "0";
        protected string ResultTimeTaken = "00:00";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["ResultWPM"] == null)
            {
                // No result available (e.g. direct navigation) -> send back home
                Response.Redirect("Default.aspx", false);
                return;
            }

            ResultWPM = Session["ResultWPM"].ToString();
            ResultAccuracy = Session["ResultAccuracy"].ToString();
            ResultMistakes = Session["ResultMistakes"].ToString();
            ResultCorrectChars = Session["ResultCorrectChars"].ToString();
            ResultTotalTyped = Session["ResultTotalTyped"].ToString();

            int timeTaken = 0;
            int.TryParse(Session["ResultTimeTaken"].ToString(), out timeTaken);

            int m = timeTaken / 60;
            int s = timeTaken % 60;
            ResultTimeTaken = string.Format("{0:D2}:{1:D2}", m, s);
        }

        /// <summary>
        /// Restarts with the SAME duration but a brand new random paragraph.
        /// </summary>
        protected void btnRestartSame_Click(object sender, EventArgs e)
        {
            if (Session["Duration"] != null)
            {
                int seconds;
                if (!int.TryParse(Session["Duration"].ToString(), out seconds)) seconds = 60;

                Session["ParagraphText"] = ParagraphBank.GetParagraphForDuration(seconds);
                Response.Redirect("TypingTest.aspx", false);
            }
            else
            {
                Response.Redirect("Default.aspx", false);
            }
        }

        /// <summary>
        /// Clears the session completely and returns to the Home page so the
        /// user can pick a fresh duration.
        /// </summary>
        protected void btnNewTest_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Default.aspx", false);
        }
    }
}
