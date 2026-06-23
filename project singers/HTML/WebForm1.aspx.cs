using DbDemo_MSSite;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;

namespace project_singers.HTML
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        public string st = "";
        public string yrBorn = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.Form["submit"] != null)
            {
                // Retrieve all form inputs
                string uName = Request.Form["uName"];
                string fName = Request.Form["fName"];
                string lName = Request.Form["lName"];
                string email = Request.Form["email"];
                string yearBorn = Request.Form["yearBorn"]; // string
                string gender = Request.Form["gender"];
                string prefix = Request.Form["prefix"];
                string phone = Request.Form["phone"];
                string city = Request.Form["city"];
                string hobbiesRaw = Request.Form["hobbies"]; // may be null

                string passW = Request.Form["pw"];
                string rePw = Request.Form["rePw"];

                // -------- SERVER‑SIDE VALIDATION --------
                var errors = new List<string>();

                if (string.IsNullOrWhiteSpace(uName))
                    errors.Add("Username is required.");

                if (string.IsNullOrWhiteSpace(fName))
                    errors.Add("First name is required.");

                if (string.IsNullOrWhiteSpace(lName))
                    errors.Add("Last name is required.");

                if (string.IsNullOrWhiteSpace(email))
                    errors.Add("Email is required.");

                if (string.IsNullOrWhiteSpace(yearBorn))
                    errors.Add("Year of birth is required.");

                if (string.IsNullOrWhiteSpace(gender))
                    errors.Add("Gender is required.");

                if (string.IsNullOrWhiteSpace(prefix))
                    errors.Add("Phone prefix is required.");

                if (string.IsNullOrWhiteSpace(phone))
                    errors.Add("Phone number is required.");

                if (string.IsNullOrWhiteSpace(city) || city == "other")
                    errors.Add("Residential settlement (city) is required.");

                if (string.IsNullOrWhiteSpace(passW))
                    errors.Add("Password is required.");

                if (string.IsNullOrWhiteSpace(rePw))
                    errors.Add("Password verification is required.");

                if (!string.IsNullOrEmpty(passW) && !string.IsNullOrEmpty(rePw) && passW != rePw)
                    errors.Add("Password and verification do not match.");

                int yearB = 0;
                if (!string.IsNullOrWhiteSpace(yearBorn))
                {
                    if (!int.TryParse(yearBorn, out yearB))
                        errors.Add("Year of birth is invalid.");
                }

                // If there are any errors -> do NOT save, just show them and stop
                if (errors.Count > 0)
                {
                    st = "<ul style='color:red; text-align:center; list-style:none; padding:0;'>";
                    foreach (string eMsg in errors)
                        st += "<li>" + eMsg + "</li>";
                    st += "</ul>";
                    goto YearDropdown;
                }

                // -------- HOBBIES HANDLING --------
                char ch1 = 'F', ch2 = 'F', ch3 = 'F', ch4 = 'F', ch5 = 'F';
                if (!string.IsNullOrEmpty(hobbiesRaw))
                {
                    if (hobbiesRaw.Contains("Football")) ch1 = 'T';
                    if (hobbiesRaw.Contains("Watch F1")) ch2 = 'T';
                    if (hobbiesRaw.Contains("Video Games")) ch3 = 'T';
                    if (hobbiesRaw.Contains("Dance")) ch4 = 'T';
                    if (hobbiesRaw.Contains("Music")) ch5 = 'T';
                }

                string fileName = "usersDB.mdf";
                string tableName = "[Table]";

                // -------- CHECK IF USERNAME EXISTS --------
                string sqlSelect = $"SELECT * FROM {tableName} WHERE uName = @uName";
                List<SqlParameter> selectParams = new List<SqlParameter>
                {
                    new SqlParameter("@uName", uName)
                };

                if (Helper.IsExist(fileName, sqlSelect, selectParams))
                {
                    st = "<p style='color:red; text-align:center;'>User name has been taken. Please choose another.</p>";
                }
                else
                {
                    // -------- INSERT NEW USER (PARAMETERIZED) --------
                    string sqlInsert =
                        $"INSERT INTO {tableName} " +
                        "(uName, fName, lName, email, yearBorn, gender, prefix, phone, city, hob1, hob2, hob3, hob4, hob5, pw) " +
                        "VALUES (@uName, @fName, @lName, @email, @yearBorn, @gender, @prefix, @phone, @city, @hob1, @hob2, @hob3, @hob4, @hob5, @pw)";

                    List<SqlParameter> insertParams = new List<SqlParameter>
                    {
                        new SqlParameter("@uName", uName),
                        new SqlParameter("@fName", fName),
                        new SqlParameter("@lName", lName),
                        new SqlParameter("@email", email),
                        new SqlParameter("@yearBorn", yearB),
                        new SqlParameter("@gender", gender),
                        new SqlParameter("@prefix", prefix),
                        new SqlParameter("@phone", phone),
                        new SqlParameter("@city", city),
                        new SqlParameter("@hob1", ch1),
                        new SqlParameter("@hob2", ch2),
                        new SqlParameter("@hob3", ch3),
                        new SqlParameter("@hob4", ch4),
                        new SqlParameter("@hob5", ch5),
                        new SqlParameter("@pw", passW)
                    };

                    Helper.DoQuery(fileName, sqlInsert, insertParams);

                    // -------- AUTO LOGIN AFTER SUCCESSFUL REGISTRATION --------
                    Session["admin"] = "no";
                    Session["uName"] = uName;
                    Session["userFName"] = fName;

                    Response.Redirect("MainPage1.aspx");
                    return; // Important: stop further processing
                }
            }

        YearDropdown:
            // --- YearBorn Dropdown Population ---
            int year = DateTime.Now.Year;
            int from = year - 30; // 30 years ago
            int to = year - 10; // 10 years ago
            for (int i = from; i < to; i++)
            {
                yrBorn += "<option value='" + i + "'>" + i + "</option>";
            }
        }
    }
}
