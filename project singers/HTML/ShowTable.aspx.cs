using DbDemo_MSSite;
using System;
using System.Data;
using System.Web.UI;

namespace project_singers.HTML
{
    public partial class ShowTable : System.Web.UI.Page
    {
        public string st = "";
        public string msg = "";
        public string sqlSelect = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Safe admin check
            string admin = (Session["admin"] ?? "no").ToString();
            if (admin == "no")
            {
                msg += "<div style='text-align: center; color: red;'>";
                msg += "<h3> You're not an admin , you can't enter this page</h3>";
                msg += "<a href='login.aspx'>[ continue ]</a>";
                msg += "</div>";
                return;
            }

            string fileName = "usersDB.mdf";

            // FIX: use [Table] because 'Table' is a reserved word
            string tableName = "[Table]";

            sqlSelect = "SELECT * FROM " + tableName;

            DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);

            int length = table.Rows.Count;
            if (length == 0)
            {
                msg = "There's no users";
                return;
            }

            st += "<tr>";
            st += "<th style='text-align: center; border: 1px solid black; width: 100px;'>Username</th>";
            st += "<th style='text-align: center; border: 1px solid black; width: 80px;'>First name</th>";
            st += "<th style='text-align: center; border: 1px solid black; width: 60px;'>Last name</th>";
            st += "<th style='text-align: center; border: 1px solid black; width: 140px;'>Email</th>";
            st += "<th style='text-align: center; border: 1px solid black;'>Year of birth</th>";
            st += "<th style='text-align: center; border: 1px solid black; width: 60px;'>Gender</th>";
            st += "<th style='text-align: center; border: 1px solid black; width: 100px;'>phone</th>";
            st += "<th style='text-align: center; border: 1px solid black; width: 100px;'>Residential settlement</th>";
            st += "<th style='text-align: center; border: 1px solid black;'>Football</th>";
            st += "<th style='text-align: center; border: 1px solid black;'>Watch F1</th>";
            st += "<th style='text-align: center; border: 1px solid black;'>Video games</th>";
            st += "<th style='text-align: center; border: 1px solid black;'>Music</th>";
            st += "<th style='text-align: center; border: 1px solid black;'>Dance</th>";
            st += "<th style='text-align: center; border: 1px solid black; width: 100px;'>Password</th>";
            st += "</tr>";

            for (int i = 0; i < length; i++)
            {
                st += "<tr>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["uName"] + "</td>";
                st += "<td style='border: 1px solid black;'>" + table.Rows[i]["fName"] + "</td>";
                st += "<td style='border: 1px solid black;'>" + table.Rows[i]["lName"] + "</td>";
                st += "<td style='border: 1px solid black; width: 60px; text-align:left;'>" + table.Rows[i]["email"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["yearBorn"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["gender"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["prefix"] + table.Rows[i]["phone"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["city"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob1"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob2"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob3"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob4"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob5"] + "</td>";
                st += "<td style='text-align: center; border: 1px solid black;'>" + table.Rows[i]["pw"] + "</td>";
                st += "</tr>";
            }

            msg = length + " users logged in ";
        }
    }
}
