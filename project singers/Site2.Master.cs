using System;
using System.Web;
using System.Web.UI;

namespace project_singers
{
    public partial class Site2 : System.Web.UI.MasterPage
    {
        public string loginMsg = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Safe defaults if Session keys are missing
            string uName = (Session["uName"] ?? "guest").ToString();
            string fName = (Session["userFName"] ?? "guest").ToString();
            string admin = (Session["admin"] ?? "no").ToString();

            // --- greeting ---
            loginMsg = "<h3> hello ";
            loginMsg += HttpUtility.HtmlEncode(fName);
            loginMsg += "</h3>";

            // --- user menu ---
            if (admin == "yes")            // admin
            {
                loginMsg += "<a href='AdminPage.aspx'>adminPage</a> ";
                loginMsg += "[<a href='logout.aspx'>logout</a>]";
            }
            else if (uName == "אורח")     // guest / not logged in
            {
                loginMsg += "<a href='WebForm1.aspx'>signin</a> <br />";
                loginMsg += "[<a href='login.aspx'>login</a>]";
            }
            else                           // regular user
            {
                loginMsg += "<a href='Update.aspx'>update account</a> ";
                loginMsg += "[<a href='logout.aspx'>logout</a>]";
            }
        }
    }
}
