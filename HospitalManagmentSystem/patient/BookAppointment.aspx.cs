using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Patient_BookAppointment : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadDepartments();
    }

    void LoadDepartments()
    {
        ddlDept.DataSource = DBHelper.GetDataTable("SELECT DepartmentID, DeptName FROM Departments WHERE IsActive=1 ORDER BY DeptName");
        ddlDept.DataTextField = "DeptName";
        ddlDept.DataValueField = "DepartmentID";
        ddlDept.DataBind();
        ddlDept.Items.Insert(0, new ListItem("-- Select Department --", ""));
    }

    protected void ddlDept_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlDept.SelectedValue == "") return;

        ddlDoctor.DataSource = DBHelper.GetDataTable(
            @"SELECT DoctorID,
                     FirstName + ' ' + LastName + ' (' + Specialization + ')' AS DoctorInfo
              FROM Doctors
              WHERE DepartmentID = @d AND IsActive = 1
              ORDER BY FirstName",
            new SqlParameter("@d", int.Parse(ddlDept.SelectedValue)));
        ddlDoctor.DataTextField = "DoctorInfo";
        ddlDoctor.DataValueField = "DoctorID";
        ddlDoctor.DataBind();
        ddlDoctor.Items.Insert(0, new ListItem("-- Select Doctor --", ""));

        pnlDoctor.Visible = true;
        pnlSchedule.Visible = false;
    }

    protected void ddlDoctor_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlDoctor.SelectedValue == "") return;

        // Load schedule
        DataTable sched = DBHelper.GetDataTable(
            "SELECT DayOfWeek, StartTime, EndTime FROM DoctorSchedules WHERE DoctorID=@did AND IsAvailable=1",
            new SqlParameter("@did", int.Parse(ddlDoctor.SelectedValue)));
        gvSchedule.DataSource = sched;
        gvSchedule.DataBind();

        // Load fee
        object fee = DBHelper.ExecuteScalar(
            "SELECT ConsultationFee FROM Doctors WHERE DoctorID=@id",
            new SqlParameter("@id", ddlDoctor.SelectedValue));
        litFee.Text = "Rs. " + fee;

        pnlSchedule.Visible = true;
    }

    protected void btnBook_Click(object sender, EventArgs e)
    {
        if (ddlDoctor.SelectedValue == "")
        { ShowMsg("Please select a doctor.", false); return; }

        if (string.IsNullOrEmpty(txtApptDate.Text))
        { ShowMsg("Please select an appointment date.", false); return; }

        if (string.IsNullOrEmpty(txtReason.Text.Trim()))
        { ShowMsg("Please enter a reason for visit.", false); return; }

        DateTime apptDate = DateTime.Parse(txtApptDate.Text);
        if (apptDate < DateTime.Today)
        { ShowMsg("Appointment date cannot be in the past.", false); return; }

        // Check conflict
        object conflictObj = DBHelper.ExecuteScalar(
            @"SELECT COUNT(*) FROM Appointments
              WHERE DoctorID=@did AND AppointmentDate=@dt
                AND AppointmentTime=@tm AND Status != 'Cancelled'",
            new SqlParameter("@did", ddlDoctor.SelectedValue),
            new SqlParameter("@dt", apptDate),
            new SqlParameter("@tm", TimeSpan.Parse(ddlTime.SelectedValue)));

        if (Convert.ToInt32(conflictObj) > 0)
        { ShowMsg("This time slot is already booked. Please choose another time.", false); return; }

        // Get next token
        object tokenObj = DBHelper.ExecuteScalar(
            @"SELECT ISNULL(MAX(TokenNumber), 0) + 1 FROM Appointments
              WHERE DoctorID=@did AND AppointmentDate=@dt",
            new SqlParameter("@did", ddlDoctor.SelectedValue),
            new SqlParameter("@dt", apptDate));

        DBHelper.ExecuteNonQuery(
            @"INSERT INTO Appointments
                (PatientID, DoctorID, DepartmentID,
                 AppointmentDate, AppointmentTime, TokenNumber, Reason)
              VALUES (@pid, @did, @dept, @dt, @tm, @token, @reason)",
            new SqlParameter("@pid", PatientID),
            new SqlParameter("@did", int.Parse(ddlDoctor.SelectedValue)),
            new SqlParameter("@dept", int.Parse(ddlDept.SelectedValue)),
            new SqlParameter("@dt", apptDate),
            new SqlParameter("@tm", TimeSpan.Parse(ddlTime.SelectedValue)),
            new SqlParameter("@token", tokenObj),
            new SqlParameter("@reason", txtReason.Text.Trim()));

        ShowMsg("Appointment booked successfully! Your token number is <strong>" + tokenObj + "</strong>.", true);
        pnlDoctor.Visible = pnlSchedule.Visible = false;
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success ? "alert alert-success d-block" : "alert alert-danger d-block";
    }
}
