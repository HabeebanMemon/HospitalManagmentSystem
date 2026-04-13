using System;
using System.Data;
using System.Data.SqlClient;

public partial class Account_PatientLogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && Session["PatientID"] != null)
            Response.Redirect("~/Patient/PatientDashboard.aspx");
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text.Trim();
        string password = txtPassword.Text.Trim();

        if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
        {
            lblMsg.Text = "Please enter username and password.";
            return;
        }

        string sql = @"SELECT PatientID, FirstName, LastName, PasswordHash, IsActive
                       FROM Patients
                       WHERE (Username = @u OR Email = @u)";

        DataTable dt = DBHelper.GetDataTable(sql,
            new SqlParameter("@u", username));

        if (dt.Rows.Count == 0)
        {
            lblMsg.Text = "Invalid username or password.";
            return;
        }

        DataRow row = dt.Rows[0];
        if (!(bool)row["IsActive"])
        {
            lblMsg.Text = "Your account is disabled. Contact admin.";
            return;
        }

        if (!DBHelper.VerifyPassword(password, row["PasswordHash"].ToString()))
        {
            lblMsg.Text = "Invalid username or password.";
            return;
        }

        Session["PatientID"] = (int)row["PatientID"];
        Session["PatientName"] = row["FirstName"] + " " + row["LastName"];
        Response.Redirect("~/Patient/PatientDashboard.aspx");
    }
}
