using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_ManageAppointments : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDoctors();
            LoadAppointments();
        }
    }

    void LoadDoctors()
    {
        ddlDoctorFilter.DataSource =
            DBHelper.GetDataTable(
                "SELECT DoctorID, FirstName + ' ' + LastName AS Name FROM Doctors WHERE IsActive=1 ORDER BY FirstName");
        ddlDoctorFilter.DataTextField = "Name";
        ddlDoctorFilter.DataValueField = "DoctorID";
        ddlDoctorFilter.DataBind();
        ddlDoctorFilter.Items.Insert(0, new ListItem("All Doctors", ""));
    }

    void LoadAppointments(string date = "", string did = "", string status = "")
    {
        string sql = @"SELECT a.AppointmentID,
                              a.AppointmentDate, a.AppointmentTime,
                              a.TokenNumber, a.Status, a.Reason,
                              p.FirstName + ' ' + p.LastName AS PatientName,
                              p.Phone AS PatientPhone,
                              d.FirstName + ' ' + d.LastName AS DoctorName,
                              dep.DeptName
                       FROM Appointments a
                       JOIN Patients    p   ON a.PatientID    = p.PatientID
                       JOIN Doctors     d   ON a.DoctorID     = d.DoctorID
                       JOIN Departments dep ON a.DepartmentID = dep.DepartmentID
                       WHERE (@dt  = '' OR CAST(a.AppointmentDate AS DATE) = @dt)
                         AND (@did = '' OR a.DoctorID  = @did)
                         AND (@st  = '' OR a.Status    = @st)
                       ORDER BY a.AppointmentDate DESC, a.AppointmentTime";

        gvAppts.DataSource = DBHelper.GetDataTable(sql,
            new SqlParameter("@dt", date),
            new SqlParameter("@did", did),
            new SqlParameter("@st", status));
        gvAppts.DataBind();
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        LoadAppointments(txtDate.Text, ddlDoctorFilter.SelectedValue, ddlStatus.SelectedValue);
    }

    protected void gvAppts_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = int.Parse(e.CommandArgument.ToString());
        string newStatus = "";

        if (e.CommandName == "Confirm") newStatus = "Confirmed";
        else if (e.CommandName == "Cancel") newStatus = "Cancelled";

        if (!string.IsNullOrEmpty(newStatus))
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Appointments SET Status = @s WHERE AppointmentID = @id",
                new SqlParameter("@s", newStatus),
                new SqlParameter("@id", id));

            LoadAppointments();
        }
    }
}
