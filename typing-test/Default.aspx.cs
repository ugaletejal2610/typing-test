using System;

namespace TypingSpeedTest
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        
            if (!IsPostBack)
            {
                Session["ResultWPM"] = null;
            }
        }

        protected void btnStartTest_Click(object sender, EventArgs e)
        {
            string duration = Request.Form["duration"];
            if (string.IsNullOrEmpty(duration))
            {
                duration = "60";
            }

            int seconds;
            if (!int.TryParse(duration, out seconds)) seconds = 60;

        
            string paragraph = ParagraphBank.GetParagraphForDuration(seconds);

            Session["ParagraphText"] = paragraph;
            Session["Duration"] = duration;

            Response.Redirect("TypingTest.aspx", false);
        }
    }
}
