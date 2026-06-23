using DbDemo_MSSite;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project_singers.HTML
{
    public partial class DeleteUser : System.Web.UI.Page
    {
        public string st = "";
        public string msg = "";
        public string sqlDelete = "";
        public string sqlSelect = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            string fileName = "usersDB.mdf";

            // Safety check: Ensure Session["admin"] exists before checking its value
            if (Session["admin"] == null || Session["admin"].ToString() != "yes")
            {
                msg += "<div style='text-align: center;'>";
                msg += "<h3> You're not an admin, you can't enter this page</h3>";
                msg += "<a href='LogInAdmin.aspx'>[ continue ]</a>";
                msg += "</div>";
            }
            else
            {
                string tableName = "[Table]"; // Matches your database table name

                // ==========================================
                // 1. HANDLE DELETION 
                // ==========================================
                if (Request.Form["btnDelete"] != null)
                {
                    string userToDelete = Request.Form["userToDelete"];

                    if (!string.IsNullOrEmpty(userToDelete))
                    {
                        // FIRST: Check if the user actually exists in the database
                        string sqlCheck = $"SELECT * FROM {tableName} WHERE uName = @uName";
                        List<SqlParameter> checkParams = new List<SqlParameter>
                        {
                            new SqlParameter("@uName", userToDelete)
                        };

                        if (Helper.IsExist(fileName, sqlCheck, checkParams))
                        {
                            // SECOND: If they exist, delete them
                            sqlDelete = $"DELETE FROM {tableName} WHERE uName = @uName";

                            List<SqlParameter> deleteParams = new List<SqlParameter>
                            {
                                new SqlParameter("@uName", userToDelete)
                            };

                            Helper.DoQuery(fileName, sqlDelete, deleteParams);

                            msg = $"<span style='color:green; font-size:16px;'>User '{userToDelete}' was successfully deleted.</span>";
                        }
                        else
                        {
                            // If they don't exist, show an error
                            msg = $"<span style='color:red; font-size:16px;'>Error: Username '{userToDelete}' does not exist!</span>";
                        }
                    }
                    else
                    {
                        msg = "<span style='color:red;'>Please enter a username to delete.</span>";
                    }
                }

                // ==========================================
                // 2. FETCH AND DISPLAY USERS TABLE
                // ==========================================
                sqlSelect = "SELECT * FROM " + tableName;
                DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);

                int length = table.Rows.Count;
                if (length == 0)
                {
                    msg += "<br/>There are no users in the database.";
                }
                else
                {
                    st += "<tr>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 100px;'>Username</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 80px;'>First name</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 60px;'>Last name</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 140px;'>Email</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black;'>Year of birth</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 60px;'>Gender</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 100px;'>phone</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 100px;'>Residential settlement</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black;'>Football</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black;'>Watch F1</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black;'>Video games</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black;'>Music</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black;'>Dance</th>";
                    st += "<th style = 'text-align: center; border: 1px solid black; width: 100px;'>Password</th>";
                    st += "</tr>";

                    for (int i = 0; i < length; i++)
                    {
                        st += "<tr>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["uName"] + "</td>";
                        st += "<td style = 'border: 1px solid black;'>" + table.Rows[i]["fName"] + "</td>";
                        st += "<td style = 'border: 1px solid black;'>" + table.Rows[i]["lName"] + "</td>";
                        st += "<td style = 'border: 1px solid black; width: 60; text-align:left;'>" + table.Rows[i]["email"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["yearBorn"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["gender"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["prefix"] + "-" + table.Rows[i]["phone"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["city"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob1"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob2"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob3"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob4"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["hob5"] + "</td>";
                        st += "<td style = 'text-align: center; border: 1px solid black;'>" + table.Rows[i]["pw"] + "</td>";
                        st += "</tr>";
                    }
                }
            }
        }
    }
}
