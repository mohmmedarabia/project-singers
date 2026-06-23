using DbDemo_MSSite;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace project_singers.HTML
{
    public partial class login : System.Web.UI.Page
    {
        protected string sqlLogin = "";
        protected string msg = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Only handle login on POST (submit button clicked)
            if (Request.Form["submit"] == null)
                return;

            string uNameInput = Request.Form["uname"];
            string pwInput = Request.Form["pw"];

            // Basic input check (optional)
            if (string.IsNullOrWhiteSpace(uNameInput) || string.IsNullOrWhiteSpace(pwInput))
            {
                msg = "Please enter username and password.";
                return;
            }

            // Admin login (simple hard-coded case)
            if (uNameInput == "admin" && pwInput == "admin")
            {
                Session["admin"] = "yes";
                Session["uName"] = "admin";
                Session["userFName"] = "admin";
                Response.Redirect("MainPage1.aspx");
                return;
            }

            // --- DB login for regular users ---
            string fileName = "usersDB.mdf";
            string tableName = "[Table]"; // your real table name

            sqlLogin = $"SELECT * FROM {tableName} WHERE uName = @UserName AND pw = @Password";

            var parameters = new List<SqlParameter>
            {
                new SqlParameter("@UserName", uNameInput),
                new SqlParameter("@Password", pwInput)
            };

            DataTable table = Helper.ExecuteDataTable(fileName, sqlLogin, parameters);

            if (table.Rows.Count == 0)
            {
                msg = "Username or Password incorrect";
                return;
            }

            // Successful login
            Application.Lock();
            Application["counter"] = (int)(Application["counter"] ?? 0) + 1;
            Application.UnLock();

            Session["admin"] = "no";
            Session["uName"] = table.Rows[0]["uName"].ToString().Trim();
            Session["userFName"] = table.Rows[0]["fName"].ToString().Trim();

            Response.Redirect("MainPage1.aspx");
        }
    }
}
