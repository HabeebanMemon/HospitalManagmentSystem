using System;
using System.Data;
using System.Data.SqlClient;

public partial class Account_ForgotPassword : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Nothing needed on load
    }

    protected void btnGetQuestion_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();

        if (string.IsNullOrEmpty(email))
        {
            ShowError("Please enter your email address.");
            return;
        }

        DataTable dt = DBHelper.GetDataTable(
            "SELECT PatientID, SecurityQuestion FROM Patients WHERE Email = @e",
            new SqlParameter("@e", email));

        if (dt.Rows.Count == 0)
        {
            ShowError("No account found with that email address.");
            return;
        }

        hfPatientID.Value = dt.Rows[0]["PatientID"].ToString();
        litQuestion.Text = dt.Rows[0]["SecurityQuestion"].ToString();
        pnlAnswer.Visible = true;
        lblMsg.CssClass = "alert alert-danger d-none";
    }

    protected void btnResetPwd_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(hfPatientID.Value))
        {
            ShowError("Session expired. Please start again.");
            return;
        }

        int pid = int.Parse(hfPatientID.Value);
        string answer = txtAnswer.Text.Trim();
        string newPwd = txtNewPwd.Text.Trim();

        if (string.IsNullOrEmpty(answer))
        {
            ShowError("Please enter your security answer.");
            pnlAnswer.Visible = true;
            return;
        }

        if (newPwd.Length < 6)
        {
            ShowError("Password must be at least 6 characters.");
            pnlAnswer.Visible = true;
            return;
        }

        // Verify security answer
        object result = DBHelper.ExecuteScalar(
            "SELECT COUNT(*) FROM Patients WHERE PatientID = @id AND SecurityAnswer = @a",
            new SqlParameter("@id", pid),
            new SqlParameter("@a", answer));

        int match = (result != null && result != DBNull.Value)
                    ? Convert.ToInt32(result) : 0;

        if (match == 0)
        {
            ShowError("Security answer is incorrect. Please try again.");
            pnlAnswer.Visible = true;
            return;
        }

        // Update password
        DBHelper.ExecuteNonQuery(
            "UPDATE Patients SET PasswordHash = @pwd WHERE PatientID = @id",
            new SqlParameter("@pwd", DBHelper.HashPassword(newPwd)),
            new SqlParameter("@id", pid));

        // Show success and hide reset panel
        lblMsg.Text = "Password reset successfully! You can now login.";
        lblMsg.CssClass = "alert alert-success d-block";
        pnlAnswer.Visible = false;
    }

    private void ShowError(string msg)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = "alert alert-danger d-block";
    }
}