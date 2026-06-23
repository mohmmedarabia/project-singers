using DbDemo_MSSite;
using System;
using System.Data;
using System.Web.UI;

namespace project_singers.HTML
{
    public partial class SimpleQuery : System.Web.UI.Page
    {
        public string st = "";
        public string msg = "";
        public string sql = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Safe admin check
            string admin = (Session["admin"] ?? "no").ToString();
            if (admin == "no")
            {
                Response.Redirect("MainPage1.aspx");
                return;
            }

            if (Request.Form["submit"] == null)
                return;

            string hob = "";
            string field = Request.Form["field"];
            string value = Request.Form["value"];   // may be null/empty

            // Basic checks
            if (string.IsNullOrEmpty(field) || field == "Choose :")
            {
                msg = "Please choose a field.";
                return;
            }

            if (string.IsNullOrEmpty(value))
            {
                msg = "Please enter or choose a value.";
                return;
            }

            string fileName = "usersDB.mdf";
            string tableName = "[Table]";
            string sqlSelect = "";

            if (field == "yearBorn" || field == "gender" || field == "prefix" || field == "city")
            {
                sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + field + " = '" + value + "');";
                sql = "How many users have " + value + " in the " + field;
            }
            else
            {
                if (field == "Hobby")
                {
                    int val;
                    if (!int.TryParse(value, out val))
                    {
                        msg = "Please choose a hobby from the list.";
                        return;
                    }

                    switch (val)
                    {
                        case 1:
                            field = "hob1";
                            hob = "Football"; break;
                        case 2:
                            field = "hob2";
                            hob = "Watch F1"; break;
                        case 3:
                            field = "hob3";
                            hob = "Video Games"; break;
                        case 4:
                            field = "hob4";
                            hob = "Dance"; break;
                        case 5:
                            field = "hob5";
                            hob = "Music"; break;
                        default:
                            msg = "Invalid hobby value.";
                            return;
                    }

                    sqlSelect = "SELECT * FROM " + tableName + " WHERE ([" + field + "] = 'T');";
                    sql = "How many users have " + hob + " in the Hobby ";
                }
                else
                {
                    sqlSelect = "SELECT * FROM " + tableName + " WHERE (" + field + " LIKE '%" + value + "%');";
                    sql = "How many users have " + value + " in the " + field;
                }
            }

            DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);
            int length = table.Rows.Count;

            if (length == 0)
            {
                msg = "There is No users with this attribute.";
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

            msg = "There are " + length + " users with this attribute.";
        }
    }
}
