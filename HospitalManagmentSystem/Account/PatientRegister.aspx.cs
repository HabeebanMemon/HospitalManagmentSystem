using System;
using System.Data.SqlClient;

public partial class Account_PatientRegister : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // If already logged in as patient, redirect to dashboard
        if (!IsPostBack && Session["PatientID"] != null)
            Response.Redirect("~/Patient/PatientDashboard.aspx");
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        // Basic validation
        if (string.IsNullOrWhiteSpace(txtFName.Text) ||
            string.IsNullOrWhiteSpace(txtLName.Text) ||
            string.IsNullOrWhiteSpace(txtCNIC.Text) ||
            string.IsNullOrWhiteSpace(txtEmail.Text) ||
            string.IsNullOrWhiteSpace(txtUsername.Text) ||
            string.IsNullOrWhiteSpace(txtPassword.Text) ||
            string.IsNullOrWhiteSpace(txtPhone.Text) ||
            string.IsNullOrWhiteSpace(txtAddress.Text) ||
            string.IsNullOrWhiteSpace(txtDOB.Text))
        {
            ShowError("Please fill all required (*) fields.");
            return;
        }

        if (txtPassword.Text.Length < 6)
        {
            ShowError("Password must be at least 6 characters.");
            return;
        }

        if (ddlGender.SelectedValue == "")
        {
            ShowError("Please select your gender.");
            return;
        }

        // Check duplicate CNIC / Email / Username
        string checkSql = @"SELECT COUNT(*) FROM Patients
                            WHERE CNIC = @c OR Email = @e OR Username = @u";

        object scalarResult = DBHelper.ExecuteScalar(checkSql,
            new SqlParameter("@c", txtCNIC.Text.Trim()),
            new SqlParameter("@e", txtEmail.Text.Trim()),
            new SqlParameter("@u", txtUsername.Text.Trim()));

        int exists = (scalarResult != null && scalarResult != DBNull.Value)
                     ? Convert.ToInt32(scalarResult) : 0;

        if (exists > 0)
        {
            ShowError("CNIC, Email or Username already registered.");
            return;
        }

        // Parse date safely
        DateTime dob;
        if (!DateTime.TryParse(txtDOB.Text, out dob))
        {
            ShowError("Please enter a valid date of birth.");
            return;
        }

        string sql = @"INSERT INTO Patients
                        (FirstName, LastName, CNIC, DateOfBirth, Gender, BloodGroup,
                         Email, Phone, EmergencyPhone, Address, City, Province,
                         Username, PasswordHash, SecurityQuestion, SecurityAnswer)
                       VALUES
                        (@fn, @ln, @cnic, @dob, @gen, @blood,
                         @email, @phone, @emphone, @addr, @city, @prov,
                         @user, @pwd, @secq, @seca)";

        DBHelper.ExecuteNonQuery(sql,
            new SqlParameter("@fn", txtFName.Text.Trim()),
            new SqlParameter("@ln", txtLName.Text.Trim()),
            new SqlParameter("@cnic", txtCNIC.Text.Trim()),
            new SqlParameter("@dob", dob),
            new SqlParameter("@gen", ddlGender.SelectedValue),
            new SqlParameter("@blood", ddlBlood.SelectedValue),
            new SqlParameter("@email", txtEmail.Text.Trim()),
            new SqlParameter("@phone", txtPhone.Text.Trim()),
            new SqlParameter("@emphone", txtEmergPhone.Text.Trim()),
            new SqlParameter("@addr", txtAddress.Text.Trim()),
            new SqlParameter("@city", txtCity.Text.Trim()),
            new SqlParameter("@prov", ddlProvince.SelectedValue),
            new SqlParameter("@user", txtUsername.Text.Trim()),
            new SqlParameter("@pwd", DBHelper.HashPassword(txtPassword.Text)),
            new SqlParameter("@secq", ddlSecQ.SelectedValue),
            new SqlParameter("@seca", txtSecAnswer.Text.Trim())
        );

        Response.Redirect("~/Account/PatientLogin.aspx?registered=1");
    }

    private void ShowError(string msg)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = "alert alert-danger d-block";
    }
}