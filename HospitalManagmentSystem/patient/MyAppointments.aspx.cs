using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Patient_MyAppointments : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadAppointments();
    }

    void LoadAppointments(string status = "", string from = "", string to = "")
    {
        string sql = @"SELECT a.AppointmentID, a.AppointmentDate, a.AppointmentTime,
                              a.TokenNumber, a.Status, a.Reason,
                              d.FirstName + ' ' + d.LastName AS DoctorName,
                              dep.DeptName
                       FROM Appointments a
                       JOIN Doctors     d   ON a.DoctorID     = d.DoctorID
                       JOIN Departments dep ON a.DepartmentID = dep.DepartmentID
                       WHERE a.PatientID = @pid
                         AND (@st   = '' OR a.Status          = @st)
                         AND (@from = '' OR a.AppointmentDate >= @from)
                         AND (@to   = '' OR a.AppointmentDate <= @to)
                       ORDER BY a.AppointmentDate DESC";

        gvAppts.DataSource = DBHelper.GetDataTable(sql,
            new SqlParameter("@pid", PatientID),
            new SqlParameter("@st", status),
            new SqlParameter("@from", from),
            new SqlParameter("@to", to));
        gvAppts.DataBind();
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        LoadAppointments(ddlStatus.SelectedValue, txtFrom.Text, txtTo.Text);
    }

    protected void gvAppts_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Cancel")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Appointments SET Status='Cancelled' WHERE AppointmentID=@id AND PatientID=@pid",
                new SqlParameter("@id", int.Parse(e.CommandArgument.ToString())),
                new SqlParameter("@pid", PatientID));
            LoadAppointments();
        }
    }

    public string GetBadge(string s)
    {
        switch (s)
        {
            case "Confirmed": return "success";
            case "Completed": return "info";
            case "Cancelled": return "danger";
            default: return "warning";
        }
    }
}
