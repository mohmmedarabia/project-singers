using DbDemo_MSSite;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient; // <--- ADDED for SqlParameter
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project_singers.HTML
{
    public partial class HardQuery : System.Web.UI.Page
    {
        public string st = ""; // String to build the HTML table for results
        public string msg = ""; // Message for user feedback
        public string sql = ""; // Description of the query performed

        protected void Page_Load(object sender, EventArgs e)
        {
            // Admin authentication check (moved to top for early exit)
            if (Session["admin"] == null || Session["admin"].ToString() != "yes")
            {
                msg = "<div style='text-align: center;'>"; // Use 'text-align' instead of 'text-HorizontalAlign'
                msg += "<h3> You're not an admin, you can't enter this page</h3>";
                msg += "<a href='LogInAdmin.aspx'>[ continue ]</a>"; // Make sure this path is correct
                msg += "</div>";
                // Optionally, you might want to redirect here if not admin
                // Response.Redirect("~/HTML/Login.aspx"); // Example redirect
                return; // Stop processing if not admin
            }

            // Only process the form submission on postback and if the submit button was clicked
            if (IsPostBack && Request.Form["submit"] != null)
            {
                // Retrieve form values
                string field1 = Request.Form["field"];
                string value1 = Request.Form["value"]; // Assumes JS creates input with name="value"
                string secfield = Request.Form["secfield"];
                string secvalue = Request.Form["secvalue"]; // Assumes JS creates input with name="secvalue"
                string orAndLogic = Request.Form["or_and"]; // "and" or "or"

                string fileName = "usersDB.mdf";
                string tableName = "[Table]"; // FIX: Corrected typo, removed leading single quote
                string baseSql = $"SELECT * FROM {tableName} WHERE ";

                List<SqlParameter> parameters = new List<SqlParameter>();
                List<string> whereClauses = new List<string>();

                string description = "Users matching: "; // Build a descriptive message

                // --- Process First Field ---
                if (!string.IsNullOrEmpty(field1) && !string.IsNullOrEmpty(value1))
                {
                    // Handle Hobby special case for field name (e.g., hob1, hob2 etc.)
                    string actualField1 = field1;
                    if (field1 == "Hobby")
                    {
                        // Assuming 'value1' for Hobby is the number (1-5) as per JS logic
                        int val = int.Parse(value1);
                        actualField1 = $"hob{val}"; // Correct column name, e.g., "hob1"
                        whereClauses.Add($"[{actualField1}] = 'T'");
                        description += $"{GetHobbyName(val)} (True)";
                    }
                    else if (field1 == "fName" || field1 == "lName" || field1 == "email" || field1 == "phone" || field1 == "uName")
                    {
                        // Use LIKE for partial matches on string fields
                        whereClauses.Add($"[{actualField1}] LIKE @Value1");
                        parameters.Add(new SqlParameter("@Value1", $"%{value1}%"));
                        description += $"{field1} LIKE '%{value1}%'";
                    }
                    else // For exact matches on other fields (yearBorn, gender, prefix, city)
                    {
                        whereClauses.Add($"[{actualField1}] = @Value1");
                        parameters.Add(new SqlParameter("@Value1", value1));
                        description += $"{field1} = '{value1}'";
                    }
                }

                // --- Process Second Field (if provided) ---
                if (!string.IsNullOrEmpty(secfield) && !string.IsNullOrEmpty(secvalue))
                {
                    if (whereClauses.Any()) // Add logical operator only if first clause exists
                    {
                        description += $" {orAndLogic} "; // Add to description
                    }

                    string actualSecField = secfield;
                    if (secfield == "Hobby")
                    {
                        int val = int.Parse(secvalue);
                        actualSecField = $"hob{val}"; // Correct column name, e.g., "hob1"
                        whereClauses.Add($"[{actualSecField}] = 'T'");
                        description += $"{GetHobbyName(val)} (True)";
                    }
                    else if (secfield == "fName" || secfield == "lName" || secfield == "email" || secfield == "phone" || secfield == "uName")
                    {
                        // Use LIKE for partial matches on string fields
                        whereClauses.Add($"[{actualSecField}] LIKE @Value2");
                        parameters.Add(new SqlParameter("@Value2", $"%{secvalue}%"));
                        description += $"{secfield} LIKE '%{secvalue}%'";
                    }
                    else // For exact matches on other fields
                    {
                        whereClauses.Add($"[{actualSecField}] = @Value2");
                        parameters.Add(new SqlParameter("@Value2", secvalue));
                        description += $"{secfield} = '{secvalue}'";
                    }
                }

                // Construct the final SQL query
                if (whereClauses.Any())
                {
                    sql = baseSql + string.Join($" {orAndLogic} ", whereClauses); // Use the OR/AND logic
                }
                else
                {
                    sql = $"SELECT * FROM {tableName}"; // No conditions, select all
                    description = "All users in the database";
                }

                DataTable table = Helper.ExecuteDataTable(fileName, sql, parameters); // Call parameterized version

                int length = table.Rows.Count;
                if (length == 0)
                {
                    msg = $"There are no users matching the criteria: {description}";
                }
                else
                {
                    // Build the HTML table headers
                    st += "<tr>";
                    st += "<th style = 'text-align: center;'>Username</th>";
                    st += "<th style = 'text-align: center;'>First name</th>";
                    st += "<th style = 'text-align: center;'>Last name</th>";
                    st += "<th style = 'text-align: center;'>Email</th>";
                    st += "<th style = 'text-align: center;'>Year of birth</th>";
                    st += "<th style = 'text-align: center;'>Gender</th>";
                    st += "<th style = 'text-align: center;'>phone</th>";
                    st += "<th style = 'text-align: center;'>Residential settlement</th>";
                    st += "<th style = 'text-align: center;'>Football</th>";
                    st += "<th style = 'text-align: center;'>Watch F1</th>";
                    st += "<th style = 'text-align: center;'>Video games</th>";
                    st += "<th style = 'text-align: center;'>Music</th>";
                    st += "<th style = 'text-align: center;'>Dance</th>";
                    st += "<th style = 'text-align: center;'>Password</th>";
                    st += "</tr>";

                    // Populate the HTML table rows
                    for (int i = 0; i < length; i++)
                    {
                        st += "<tr>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["uName"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["fName"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["lName"] + "</td>"; // FIX: Corrected to lName
                        st += "<td style = 'text-align: left;'>" + table.Rows[i]["email"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["yearBorn"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["gender"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["prefix"] + table.Rows[i]["phone"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["city"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["hob1"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["hob2"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["hob3"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["hob4"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["hob5"] + "</td>";
                        st += "<td style = 'text-align: center;'>" + table.Rows[i]["pw"] + "</td>";
                        st += "</tr>";
                    }

                    msg = $"There are {length} users matching the criteria: {description}";
                }
            }
        }

        // Helper method to get Hobby name for display
        private string GetHobbyName(int val)
        {
            switch (val)
            {
                case 1: return "Football";
                case 2: return "Watch F1";
                case 3: return "Video Games";
                case 4: return "Dance";
                case 5: return "Music";
                default: return "Unknown Hobby";
            }
        }
    }
}
