using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Doctor_MyAppointments : System.Web.UI.Page
{
    int DoctorID { get { return (int)Session["DoctorID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadAppointments();
    }

    void LoadAppointments()
    {
        string filterStatus = ddlStatus.SelectedValue;

        // ✅ FIXED - handle date parameter properly
        string sql = @"SELECT a.AppointmentID, a.AppointmentDate, 
                              CONVERT(VARCHAR(8), a.AppointmentTime, 108) AS AppointmentTime,
                              a.TokenNumber, a.Status, a.Reason, a.Notes,
                              p.FirstName + ' ' + p.LastName AS PatientName,
                              p.PatientID, p.Phone, p.Gender,
                              DATEDIFF(YEAR, p.DateOfBirth, GETDATE()) AS Age,
                              p.BloodGroup
                       FROM Appointments a
                       JOIN Patients p ON a.PatientID = p.PatientID
                       WHERE a.DoctorID = @did
                         AND (@date   = '' OR CAST(a.AppointmentDate AS DATE) = @date)
                         AND (@status = '' OR a.Status = @status)
                       ORDER BY a.AppointmentDate DESC, a.AppointmentTime";

        gvAppointments.DataSource = DBHelper.GetDataTable(sql,
            new SqlParameter("@did", DoctorID),
            new SqlParameter("@date", txtFilterDate.Text.Trim()),   // ✅ trimmed
            new SqlParameter("@status", filterStatus));
        gvAppointments.DataBind();
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        LoadAppointments();
    }

    protected void btnUpdateStatus_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(hfApptID.Value)) return;

        int apptId = int.Parse(hfApptID.Value);
        string status = ddlNewStatus.SelectedValue;
        string notes = txtNotes.Text.Trim();

        DBHelper.ExecuteNonQuery(
            "UPDATE Appointments SET Status=@s, Notes=@n WHERE AppointmentID=@id",
            new SqlParameter("@s", status),
            new SqlParameter("@n", notes),
            new SqlParameter("@id", apptId));

        hfApptID.Value = "";
        txtNotes.Text = "";
        LoadAppointments();
    }

    protected void gvAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "SelectAppt")
            hfApptID.Value = e.CommandArgument.ToString();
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