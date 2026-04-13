using Antlr.Runtime.Tree;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Doctor_DoctorProfile : System.Web.UI.Page
{
    int DoctorID { get { return (int)Session["DoctorID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadProfile();
    }

    void LoadProfile()
    {
        DataTable dt = DBHelper.GetDataTable(
            "SELECT * FROM Doctors WHERE DoctorID=@id",
            new SqlParameter("@id", DoctorID));

        if (dt.Rows.Count == 0) return;

        DataRow r = dt.Rows[0];
        txtFName.Text = r["FirstName"].ToString();
        txtLName.Text = r["LastName"].ToString();
        litCNIC.Text = r["CNIC"].ToString();
        litEmail.Text = r["Email"].ToString();
        txtPhone.Text = r["Phone"].ToString();
        txtAddress.Text = r["Address"].ToString();
        txtQualification.Text = r["Qualification"].ToString();
        txtSpecialization.Text = r["Specialization"].ToString();
        litFee.Text = r["ConsultationFee"].ToString();
        litJoinDate.Text = r["JoiningDate"] != DBNull.Value
                                 ? Convert.ToDateTime(r["JoiningDate"]).ToString("dd MMM yyyy")
                                 : "N/A";
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        DBHelper.ExecuteNonQuery(
            @"UPDATE Doctors SET
                FirstName=@fn, LastName=@ln, Phone=@ph,
                Address=@addr, Qualification=@qual, Specialization=@spec
              WHERE DoctorID=@id",
            new SqlParameter("@fn", txtFName.Text.Trim()),
            new SqlParameter("@ln", txtLName.Text.Trim()),
            new SqlParameter("@ph", txtPhone.Text.Trim()),
            new SqlParameter("@addr", txtAddress.Text.Trim()),
            new SqlParameter("@qual", txtQualification.Text.Trim()),
            new SqlParameter("@spec", txtSpecialization.Text.Trim()),
            new SqlParameter("@id", DoctorID));

        // Update session name
        Session["DoctorName"] = txtFName.Text.Trim() + " " + txtLName.Text.Trim();

        ShowMsg("Profile updated successfully!", true);
    }

    protected void btnChangePwd_Click(object sender, EventArgs e)
    {
        object result = DBHelper.ExecuteScalar(
            "SELECT PasswordHash FROM Doctors WHERE DoctorID=@id",
            new SqlParameter("@id", DoctorID));

        string oldHash = result != null ? result.ToString() : "";

        if (!DBHelper.VerifyPassword(txtOldPwd.Text, oldHash))
        {
            ShowMsg("Old password is incorrect.", false);
            return;
        }

        if (txtNewPwd.Text.Length < 6)
        {
            ShowMsg("New password must be at least 6 characters.", false);
            return;
        }

        DBHelper.ExecuteNonQuery(
            "UPDATE Doctors SET PasswordHash=@pwd WHERE DoctorID=@id",
            new SqlParameter("@pwd", DBHelper.HashPassword(txtNewPwd.Text)),
            new SqlParameter("@id", DoctorID));

        txtOldPwd.Text = txtNewPwd.Text = "";
        ShowMsg("Password changed successfully!", true);
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success ? "alert alert-success d-block" : "alert alert-danger d-block";
    }
}
