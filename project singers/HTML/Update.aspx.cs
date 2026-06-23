using DbDemo_MSSite;
using System;
using System.Data;
using System.Web.UI;

namespace project_singers.HTML
{
    public partial class Update : System.Web.UI.Page
    {
        public string msg = "";
        public string sqlMsg = "";
        public string sqlSelect = "";
        public string sqlUpdate = "";
        public string yearList = "";
        public string cityStr = "";

        public string yearBorn = "";
        public string uName, fName, lName, email, prefix, phone, gender, pw;
        public string cities, city, hob1, hob2, hob3, hob4, hob5;

        protected void Page_Load(object sender, EventArgs e)
        {
            string fileName = "usersDB.mdf";

            if (Session["uName"] == null)
            {
                msg = "You aren't registered in the system";
                msg += " <a href='LogIn.aspx'>[continue]</a>";
                return;
            }

            uName = Session["uName"].ToString();

            if (uName == "guest")
            {
                msg = "You aren't registered in the system";
                msg += " <a href='LogIn.aspx'>[continue]</a>";
                return;
            }

            // 1. Load user data from DB on first load
            if (!IsPostBack)
            {
                sqlSelect = "SELECT * FROM [Table] WHERE uName = '" + uName + "'";
                DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);
                sqlMsg = sqlSelect;

                int length = table.Rows.Count;
                if (length == 0)
                {
                    msg = "You aren't registered in the system";
                    msg += " <a href='LogIn.aspx'>[continue]</a>";
                    return;
                }

                fName = table.Rows[0]["fName"].ToString().Trim();
                lName = table.Rows[0]["lName"].ToString().Trim();
                email = table.Rows[0]["email"].ToString().Trim();
                prefix = table.Rows[0]["prefix"].ToString().Trim();
                phone = table.Rows[0]["phone"].ToString().Trim();
                gender = table.Rows[0]["gender"].ToString().Trim();
                city = table.Rows[0]["city"].ToString().Trim();
                hob1 = table.Rows[0]["hob1"].ToString().Trim();
                hob2 = table.Rows[0]["hob2"].ToString().Trim();
                hob3 = table.Rows[0]["hob3"].ToString().Trim();
                hob4 = table.Rows[0]["hob4"].ToString().Trim();
                hob5 = table.Rows[0]["hob5"].ToString().Trim();
                pw = table.Rows[0]["pw"].ToString().Trim();

                int yBorn = Convert.ToInt16(table.Rows[0]["yearBorn"].ToString().Trim());
                int year = DateTime.Now.Year;
                int from = year - 50;
                int to = year - 7;

                for (int i = from; i <= to; i++)
                {
                    if (i == yBorn)
                        yearBorn += $"<option value='{i}' selected>{i}</option>";
                    else
                        yearBorn += $"<option value='{i}'>{i}</option>";
                }

                string[] citiesArr = { "Haifa", "Nazareth", "Yafia", "Tel-Aviv", "Jeruslem", "Acco", "North", "Center", "South" };
                for (int i = 0; i < citiesArr.Length; i++)
                {
                    if (citiesArr[i] == city)
                        cityStr += $"<option value='{citiesArr[i]}' selected>{citiesArr[i]}</option>";
                    else
                        cityStr += $"<option value='{citiesArr[i]}'>{citiesArr[i]}</option>";
                }
            }
            else
            {
                // 2. Handle update on postback
                fName = Request.Form["fName"];
                // FIX: name in HTML is "lName", so use "lName" here
                lName = Request.Form["lName"];
                email = Request.Form["email"];
                gender = Request.Form["gender"];
                prefix = Request.Form["prefix"];
                phone = Request.Form["phone"];
                city = Request.Form["city"];
                int yearBrn = int.Parse(Request.Form["yearborn"]);
                pw = Request.Form["pw"];

                string hobby = Request.Form["hobby"];
                hob1 = "F";
                hob2 = "F";
                hob3 = "F";
                hob4 = "F";
                hob5 = "F";

                if (!string.IsNullOrEmpty(hobby))
                {
                    if (hobby.Contains("1")) hob1 = "T";
                    if (hobby.Contains("2")) hob2 = "T";
                    if (hobby.Contains("3")) hob3 = "T";
                    if (hobby.Contains("4")) hob4 = "T";
                    if (hobby.Contains("5")) hob5 = "T";
                }

                sqlUpdate = "UPDATE [Table] ";
                sqlUpdate += "SET fName = N'" + fName + "', ";
                sqlUpdate += "lName = N'" + lName + "', ";
                sqlUpdate += "email = '" + email + "', ";
                sqlUpdate += "yearBorn = " + yearBrn.ToString() + ", ";
                sqlUpdate += "gender = '" + gender + "', ";
                sqlUpdate += "prefix = '" + prefix + "', ";
                sqlUpdate += "phone = '" + phone + "', ";
                sqlUpdate += "city = N'" + city + "', ";
                sqlUpdate += "hob1 = '" + hob1 + "', ";
                sqlUpdate += "hob2 = '" + hob2 + "', ";
                sqlUpdate += "hob3 = '" + hob3 + "', ";
                sqlUpdate += "hob4 = '" + hob4 + "', ";
                sqlUpdate += "hob5 = '" + hob5 + "', ";
                sqlUpdate += "pw = '" + pw + "' ";
                sqlUpdate += "WHERE uName = '" + uName + "'";

                Helper.DoQuery(fileName, sqlUpdate);

                msg = "Success";

                // Optional: reload updated data so the page shows new values
                sqlSelect = "SELECT * FROM [Table] WHERE uName = '" + uName + "'";
                DataTable table = Helper.ExecuteDataTable(fileName, sqlSelect);

                fName = table.Rows[0]["fName"].ToString().Trim();
                lName = table.Rows[0]["lName"].ToString().Trim();
                email = table.Rows[0]["email"].ToString().Trim();
                prefix = table.Rows[0]["prefix"].ToString().Trim();
                phone = table.Rows[0]["phone"].ToString().Trim();
                gender = table.Rows[0]["gender"].ToString().Trim();
                city = table.Rows[0]["city"].ToString().Trim();
                hob1 = table.Rows[0]["hob1"].ToString().Trim();
                hob2 = table.Rows[0]["hob2"].ToString().Trim();
                hob3 = table.Rows[0]["hob3"].ToString().Trim();
                hob4 = table.Rows[0]["hob4"].ToString().Trim();
                hob5 = table.Rows[0]["hob5"].ToString().Trim();
                pw = table.Rows[0]["pw"].ToString().Trim();
            }
        }
    }
}
