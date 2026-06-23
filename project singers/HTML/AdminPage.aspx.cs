using System;
using System.Web.UI;

namespace project_singers.HTML
{
    public partial class AdminPage : System.Web.UI.Page
    {
        public string msg = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Safe read of admin flag
            string admin = (Session["admin"] ?? "no").ToString();

            if (admin == "no")
            {
                msg += "<div style='text-align: center; color: red;'>";
                msg += "<h3> You're not an admin , you can't enter this page</h3>";
                msg += "<a href='login.aspx'>[ continue ]</a>";
                msg += "</div>";
            }
            else
            {
                // FIX: link to the real simple query page name: SimpleQuery.aspx
                msg += "<h3><a href='SimpleQuery.aspx'> Simple query </a></h3>";
                msg += "<h3><a href='HardQuery.aspx'> Hard query </a></h3>";
                msg += "<h3><a href='ShowTable.aspx'> ShowTable </a></h3>";
                msg += "<h3><a href='DeleteUser.aspx'> DeleteUser </a></h3>";
            }
        }
    }
}
