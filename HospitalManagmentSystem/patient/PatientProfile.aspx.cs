using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Patient_PatientProfile : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadProfile();
    }

    void LoadProfile()
    {
        DataTable dt = DBHelper.GetDataTable("SELECT * FROM Patients WHERE PatientID=@id",
            new SqlParameter("@id", PatientID));

        if (dt.Rows.Count == 0) return;
        DataRow r = dt.Rows[0];

        txtFName.Text = r["FirstName"].ToString();
        txtLName.Text = r["LastName"].ToString();
        litCNIC.Text = r["CNIC"].ToString();
        litEmail.Text = r["Email"].ToString();
        txtPhone.Text = r["Phone"].ToString();
        txtEmPhone.Text = r["EmergencyPhone"].ToString();
        txtAddress.Text = r["Address"].ToString();
        txtCity.Text = r["City"].ToString();
        litGender.Text = r["Gender"].ToString();
        litBlood.Text = r["BloodGroup"].ToString();
        litDOB.Text = r["DateOfBirth"] != DBNull.Value
                          ? Convert.ToDateTime(r["DateOfBirth"]).ToString("dd MMM yyyy") : "N/A";
        litJoined.Text = r["RegistrationDate"] != DBNull.Value
                          ? Convert.ToDateTime(r["RegistrationDate"]).ToString("dd MMM yyyy") : "N/A";
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        DBHelper.ExecuteNonQuery(
            @"UPDATE Patients SET
                FirstName=@fn, LastName=@ln,
                Phone=@ph, EmergencyPhone=@em,
                Address=@addr, City=@city
              WHERE PatientID=@id",
            new SqlParameter("@fn", txtFName.Text.Trim()),
            new SqlParameter("@ln", txtLName.Text.Trim()),
            new SqlParameter("@ph", txtPhone.Text.Trim()),
            new SqlParameter("@em", txtEmPhone.Text.Trim()),
            new SqlParameter("@addr", txtAddress.Text.Trim()),
            new SqlParameter("@city", txtCity.Text.Trim()),
            new SqlParameter("@id", PatientID));

        Session["PatientName"] = txtFName.Text.Trim() + " " + txtLName.Text.Trim();
        lblMsg.Text = "Profile updated successfully!";
        lblMsg.CssClass = "alert alert-success d-block";
    }
}
