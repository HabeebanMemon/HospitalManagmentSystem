using System;
using System.Data.SqlClient;

public partial class Doctor_DoctorDashboard : System.Web.UI.Page
{
    int DoctorID
    {
        get
        {
            if (Session["DoctorID"] == null)
                Response.Redirect("~/Account/AdminLogin.aspx");
            return (int)Session["DoctorID"];
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["DoctorID"] == null)
        {
            Response.Redirect("~/Account/AdminLogin.aspx");
            return;
        }

        // Set doctor name in topbar
        var litName = Master.FindControl("litDoctorName")
                      as System.Web.UI.WebControls.Literal;
        if (litName != null)
            litName.Text = Session["DoctorName"].ToString();

        // Set page title in topbar
        var litTitle = Master.FindControl("litPageTitle")
                       as System.Web.UI.WebControls.Literal;
        if (litTitle != null)
            litTitle.Text = "Dashboard";

        if (!IsPostBack) LoadDashboard();
        litDate.Text = DateTime.Today.ToString("dddd, dd MMM yyyy");
    }

    void LoadDashboard()
    {
        litToday.Text = DBHelper.ExecuteScalar(
            @"SELECT COUNT(*) FROM Appointments
              WHERE DoctorID=@did
              AND CAST(AppointmentDate AS DATE)=CAST(GETDATE() AS DATE)",
            new SqlParameter("@did", DoctorID)).ToString();

        litTotal.Text = DBHelper.ExecuteScalar(
            "SELECT COUNT(DISTINCT PatientID) FROM Appointments WHERE DoctorID=@did",
            new SqlParameter("@did", DoctorID)).ToString();

        litRx.Text = DBHelper.ExecuteScalar(
            "SELECT COUNT(*) FROM Prescriptions WHERE DoctorID=@did",
            new SqlParameter("@did", DoctorID)).ToString();

        litCompleted.Text = DBHelper.ExecuteScalar(
            @"SELECT COUNT(*) FROM Appointments
              WHERE DoctorID=@did AND Status='Completed'
              AND MONTH(AppointmentDate)=MONTH(GETDATE())
              AND YEAR(AppointmentDate)=YEAR(GETDATE())",
            new SqlParameter("@did", DoctorID)).ToString();

        gvToday.DataSource = DBHelper.GetDataTable(
            @"SELECT a.AppointmentID,
                     CONVERT(VARCHAR(8), a.AppointmentTime, 108) AS AppointmentTime,
                     a.TokenNumber, a.Status, a.Reason,
                     p.FirstName + ' ' + p.LastName AS PatientName,
                     DATEDIFF(YEAR, p.DateOfBirth, GETDATE()) AS Age,
                     p.BloodGroup
              FROM Appointments a
              JOIN Patients p ON a.PatientID = p.PatientID
              WHERE a.DoctorID = @did
                AND CAST(a.AppointmentDate AS DATE) = CAST(GETDATE() AS DATE)
              ORDER BY a.TokenNumber",
            new SqlParameter("@did", DoctorID));
        gvToday.DataBind();
    }

    public string GetBadge(string status)
    {
        switch (status)
        {
            case "Confirmed": return "success";
            case "Completed": return "info";
            case "Cancelled": return "danger";
            default: return "warning";
        }
    }
}