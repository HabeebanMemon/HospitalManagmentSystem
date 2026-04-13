using System;
using System.Data;

public partial class Admin_AdminDashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadDashboard();

        // Set page title on master
        System.Web.UI.WebControls.Literal litTitle =
            (System.Web.UI.WebControls.Literal)Master.FindControl("litPageTitle");
        if (litTitle != null)
            litTitle.Text = "Dashboard";
    }

    void LoadDashboard()
    {
        // Load stats from stored procedure
        DataTable stats = DBHelper.ExecuteStoredProc("sp_AdminDashboardStats");

        if (stats != null && stats.Rows.Count > 0)
        {
            DataRow r = stats.Rows[0];
            litPatients.Text = r["TotalPatients"].ToString();
            litDoctors.Text = r["TotalDoctors"].ToString();
            litAppts.Text = r["TodayAppointments"].ToString();
            litRevenue.Text = string.Format("{0:N0}", r["MonthlyRevenue"]);
        }

        // Load recent 10 appointments
        string sql = @"SELECT TOP 10
                           a.AppointmentDate,
                           p.FirstName + ' ' + p.LastName AS PatientName,
                           d.FirstName + ' ' + d.LastName AS DoctorName,
                           dep.DeptName,
                           a.Status
                       FROM Appointments a
                       JOIN Patients    p   ON a.PatientID    = p.PatientID
                       JOIN Doctors     d   ON a.DoctorID     = d.DoctorID
                       JOIN Departments dep ON a.DepartmentID = dep.DepartmentID
                       ORDER BY a.CreatedDate DESC";

        gvRecentAppts.DataSource = DBHelper.GetDataTable(sql);
        gvRecentAppts.DataBind();
    }

    // Used by GridView TemplateField to colour-code status badges
    public string GetBadgeColor(string status)
    {
        switch (status)
        {
            case "Confirmed": return "success";
            case "Cancelled": return "danger";
            case "Completed": return "info";
            default: return "warning";
        }
    }
}
