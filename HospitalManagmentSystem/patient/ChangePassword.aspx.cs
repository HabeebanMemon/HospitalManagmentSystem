using System;
using System.Data.SqlClient;

public partial class Patient_ChangePassword : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");
    }

    protected void btnChange_Click(object sender, EventArgs e)
    {
        // Get current stored hash
        object result = DBHelper.ExecuteScalar(
            "SELECT PasswordHash FROM Patients WHERE PatientID=@id",
            new SqlParameter("@id", PatientID));

        string oldHash = result != null ? result.ToString() : "";

        if (!DBHelper.VerifyPassword(txtOldPwd.Text, oldHash))
        {
            ShowMsg("Current password is incorrect.", false);
            return;
        }

        if (txtNewPwd.Text != txtConfirm.Text)
        {
            ShowMsg("New passwords do not match.", false);
            return;
        }

        if (txtNewPwd.Text.Length < 6)
        {
            ShowMsg("Password must be at least 6 characters.", false);
            return;
        }

        DBHelper.ExecuteNonQuery(
            "UPDATE Patients SET PasswordHash=@pwd WHERE PatientID=@id",
            new SqlParameter("@pwd", DBHelper.HashPassword(txtNewPwd.Text)),
            new SqlParameter("@id", PatientID));

        txtOldPwd.Text = txtNewPwd.Text = txtConfirm.Text = "";
        ShowMsg("Password changed successfully!", true);
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success
            ? "alert alert-success d-block"
            : "alert alert-danger d-block";
    }
}
