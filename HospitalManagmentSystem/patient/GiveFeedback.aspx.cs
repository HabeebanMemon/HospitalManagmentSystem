using System;
using System.Data.SqlClient;

public partial class Patient_GiveFeedback : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadDoctors();
    }

    void LoadDoctors()
    {
        // Only show doctors the patient has completed appointments with
        ddlDoctor.DataSource = DBHelper.GetDataTable(
            @"SELECT DISTINCT d.DoctorID,
                     d.FirstName + ' ' + d.LastName + ' (' + d.Specialization + ')' AS DoctorInfo
              FROM Appointments a
              JOIN Doctors d ON a.DoctorID = d.DoctorID
              WHERE a.PatientID = @pid AND a.Status = 'Completed'",
            new SqlParameter("@pid", PatientID));

        ddlDoctor.DataTextField = "DoctorInfo";
        ddlDoctor.DataValueField = "DoctorID";
        ddlDoctor.DataBind();
        ddlDoctor.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Doctor --", ""));
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (ddlDoctor.SelectedValue == "")
        {
            ShowMsg("Please select a doctor.", false);
            return;
        }

        if (rblRating.SelectedValue == "")
        {
            ShowMsg("Please select a rating.", false);
            return;
        }

        int doctorId = int.Parse(ddlDoctor.SelectedValue);

        // Check if already submitted feedback for this doctor
        object result = DBHelper.ExecuteScalar(
            "SELECT COUNT(*) FROM Feedback WHERE PatientID=@pid AND DoctorID=@did",
            new SqlParameter("@pid", PatientID),
            new SqlParameter("@did", doctorId));

        int exists = Convert.ToInt32(result);

        if (exists > 0)
        {
            ShowMsg("You have already submitted feedback for this doctor.", false);
            return;
        }

        DBHelper.ExecuteNonQuery(
            @"INSERT INTO Feedback (PatientID, DoctorID, Rating, Comments)
              VALUES (@pid, @did, @r, @c)",
            new SqlParameter("@pid", PatientID),
            new SqlParameter("@did", doctorId),
            new SqlParameter("@r", int.Parse(rblRating.SelectedValue)),
            new SqlParameter("@c", txtComments.Text.Trim()));

        ShowMsg("Thank you for your feedback!", true);
        ddlDoctor.SelectedIndex = 0;
        rblRating.SelectedIndex = -1;
        txtComments.Text = "";
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success
            ? "alert alert-success d-block"
            : "alert alert-danger d-block";
    }
}
