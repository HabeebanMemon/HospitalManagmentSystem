using System;
using System.Data;
using System.Data.SqlClient;

public partial class Account_AdminLogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Redirect if already logged in
            if (Session["AdminID"] != null)
                Response.Redirect("~/Admin/AdminDashboard.aspx");

            if (Session["DoctorID"] != null)
                Response.Redirect("~/Doctor/DoctorDashboard.aspx");
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text.Trim();
        string password = txtPassword.Text.Trim();
        string role = hfRole.Value;

        if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
        {
            ShowError("Please enter username and password.");
            return;
        }

        if (role == "Admin")
        {
            DataTable dt = DBHelper.GetDataTable(
                @"SELECT AdminID, FullName, PasswordHash, IsActive, Role
                  FROM AdminUsers
                  WHERE Username = @u",
                new SqlParameter("@u", username));

            if (dt.Rows.Count == 0 || !(bool)dt.Rows[0]["IsActive"])
            {
                ShowError("Invalid credentials or account disabled.");
                return;
            }

            if (!DBHelper.VerifyPassword(password, dt.Rows[0]["PasswordHash"].ToString()))
            {
                ShowError("Invalid username or password.");
                return;
            }

            Session["AdminID"] = (int)dt.Rows[0]["AdminID"];
            Session["AdminName"] = dt.Rows[0]["FullName"].ToString();
            Session["AdminRole"] = dt.Rows[0]["Role"].ToString();

            Response.Redirect("~/Admin/AdminDashboard.aspx");
        }
        else  // Doctor
        {
            DataTable dt = DBHelper.GetDataTable(
                @"SELECT DoctorID, FirstName, LastName, PasswordHash, IsActive
                  FROM Doctors
                  WHERE Username = @u",
                new SqlParameter("@u", username));

            if (dt.Rows.Count == 0 || !(bool)dt.Rows[0]["IsActive"])
            {
                ShowError("Invalid credentials or account disabled.");
                return;
            }

            if (!DBHelper.VerifyPassword(password, dt.Rows[0]["PasswordHash"].ToString()))
            {
                ShowError("Invalid username or password.");
                return;
            }

            Session["DoctorID"] = (int)dt.Rows[0]["DoctorID"];
            Session["DoctorName"] = dt.Rows[0]["FirstName"] + " " + dt.Rows[0]["LastName"];

            Response.Redirect("~/Doctor/DoctorDashboard.aspx");
        }
    }

    private void ShowError(string msg)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = "alert alert-danger d-block mb-3";
    }
}
