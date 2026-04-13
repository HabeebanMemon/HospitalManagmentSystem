using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using BCrypt.Net;

public static class DBHelper
{
    private static string ConnStr =
        ConfigurationManager.ConnectionStrings["HospitalDB"].ConnectionString;

    // =============================================
    // CONNECTION
    // =============================================
    public static SqlConnection GetConnection()
    {
        return new SqlConnection(ConnStr);
    }

    // =============================================
    // Execute non-query (INSERT, UPDATE, DELETE)
    // =============================================
    public static int ExecuteNonQuery(string sql, params SqlParameter[] parameters)
    {
        using (var con = GetConnection())
        using (var cmd = new SqlCommand(sql, con))
        {
            cmd.Parameters.AddRange(parameters);
            con.Open();
            return cmd.ExecuteNonQuery();
        }
    }

    // =============================================
    // Execute scalar (COUNT, single value)
    // =============================================
    public static object ExecuteScalar(string sql, params SqlParameter[] parameters)
    {
        using (var con = GetConnection())
        using (var cmd = new SqlCommand(sql, con))
        {
            cmd.Parameters.AddRange(parameters);
            con.Open();
            return cmd.ExecuteScalar();
        }
    }

    // =============================================
    // Fill DataTable for GridViews / Repeaters
    // =============================================
    public static DataTable GetDataTable(string sql, params SqlParameter[] parameters)
    {
        using (var con = GetConnection())
        using (var cmd = new SqlCommand(sql, con))
        using (var da = new SqlDataAdapter(cmd))
        {
            cmd.Parameters.AddRange(parameters);
            var dt = new DataTable();
            da.Fill(dt);
            return dt;
        }
    }

    // =============================================
    // Execute Stored Procedure returning DataTable
    // =============================================
    public static DataTable ExecuteStoredProc(string procName, params SqlParameter[] parameters)
    {
        using (var con = GetConnection())
        using (var cmd = new SqlCommand(procName, con))
        using (var da = new SqlDataAdapter(cmd))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddRange(parameters);
            var dt = new DataTable();
            da.Fill(dt);
            return dt;
        }
    }

    // =============================================
    // BCrypt Password Hashing (FIXED - was SHA256)
    // =============================================
    public static string HashPassword(string password)
    {
        return BCrypt.Net.BCrypt.HashPassword(password, workFactor: 12);
    }

    // =============================================
    // BCrypt Verify (FIXED - was SHA256 compare)
    // =============================================
    public static bool VerifyPassword(string inputPassword, string storedHash)
    {
        try
        {
            return BCrypt.Net.BCrypt.Verify(inputPassword, storedHash);
        }
        catch
        {
            return false;
        }
    }

    // =============================================
    // Session Helpers
    // =============================================
    public static void SetSession(string key, object value)
    {
        HttpContext.Current.Session[key] = value;
    }

    public static object GetSession(string key)
    {
        return HttpContext.Current.Session[key];
    }

    public static void ClearSession()
    {
        HttpContext.Current.Session.Clear();
    }

    // =============================================
    // Check if user is logged in
    // =============================================
    public static bool IsLoggedIn(string sessionKey)
    {
        return HttpContext.Current.Session[sessionKey] != null;
    }
}