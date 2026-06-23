using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient; // Crucial for SqlParameter
using System.Linq;
using System.Web;
using System.Web.Hosting; // For HostingEnvironment.ApplicationPhysicalPath
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

namespace DbDemo_MSSite
{
    public class Helper
    {
        // Connection method - kept as is, but consider using |DataDirectory| for robustness
        public static SqlConnection ConnectToDb(string fileName)
        {
            // Your current connection string method. This seems to work for you.
            string dbName = fileName;
            string connString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + HostingEnvironment.ApplicationPhysicalPath + "App_Data\\" + dbName + ";Integrated Security=True";

            SqlConnection conn = new SqlConnection(connString);
            return conn;
        }

        // =========================================================================
        // NEW: Parameterized DoQuery for INSERT/UPDATE/DELETE operations
        // =========================================================================
        public static void DoQuery(string fileName, string sql, List<SqlParameter> parameters)
        {
            using (SqlConnection conn = ConnectToDb(fileName))
            {
                using (SqlCommand com = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                    {
                        com.Parameters.AddRange(parameters.ToArray());
                    }
                    conn.Open();
                    com.ExecuteNonQuery();
                } // SqlCommand is automatically disposed
            } // SqlConnection is automatically disposed
        }

        // Existing DoQuery (keep for compatibility, but prefer parameterized version for user input)
        public static void DoQuery(string fileName, string sql)
        {
            DoQuery(fileName, sql, null); // Calls the parameterized version without parameters
        }

        // =========================================================================
        // NEW: Parameterized IsExist for SELECT operations where you need to check existence
        // =========================================================================
        public static bool IsExist(string fileName, string sql, List<SqlParameter> parameters)
        {
            using (SqlConnection conn = ConnectToDb(fileName))
            {
                using (SqlCommand com = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                    {
                        com.Parameters.AddRange(parameters.ToArray());
                    }
                    conn.Open();
                    using (SqlDataReader data = com.ExecuteReader())
                    {
                        bool found = data.HasRows; // data.HasRows is more direct for existence check
                        // Convert.ToBoolean(data.Read()) also works, but HasRows is often clearer
                        return found;
                    }
                }
            }
        }

        // Existing IsExist (keep for compatibility, but prefer parameterized version for user input)
        public static bool IsExist(string fileName, string sql)
        {
            // This is still vulnerable if 'sql' contains user input!
            // If you use this, ensure 'sql' is NOT constructed from user input.
            return IsExist(fileName, sql, null); // Calls the parameterized version without parameters
        }

        // =========================================================================
        // NEW: Parameterized ExecuteDataTable for retrieving data
        // =========================================================================
        public static DataTable ExecuteDataTable(string fileName, string sql, List<SqlParameter> parameters)
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = ConnectToDb(fileName))
            {
                using (SqlCommand com = new SqlCommand(sql, conn)) // Use SqlCommand to add parameters
                {
                    if (parameters != null)
                    {
                        com.Parameters.AddRange(parameters.ToArray());
                    }
                    conn.Open();
                    // Use SqlDataAdapter with the SqlCommand object that has parameters
                    using (SqlDataAdapter tableAdapter = new SqlDataAdapter(com))
                    {
                        tableAdapter.Fill(dt);
                    }
                }
            }
            return dt;
        }

        // Existing ExecuteDataTable (keep for compatibility, but prefer parameterized version for user input)
        public static DataTable ExecuteDataTable(string fileName, string sql)
        {
            return ExecuteDataTable(fileName, sql, null); // Calls the parameterized version without parameters
        }
    }
}
