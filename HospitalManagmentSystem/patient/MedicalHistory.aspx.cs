using System;
using System.Data.SqlClient;

public partial class Patient_MedicalHistory : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadHistory();
    }

    void LoadHistory()
    {
        gvHistory.DataSource = DBHelper.GetDataTable(
            @"SELECT a.AppointmentDate,
                     d.FirstName + ' ' + d.LastName AS DoctorName,
                     dep.DeptName, a.Reason, a.Status,
                     rx.Diagnosis, rx.Medicines, rx.Instructions, rx.FollowUpDate
              FROM Appointments a
              JOIN Doctors     d   ON a.DoctorID     = d.DoctorID
              JOIN Departments dep ON a.DepartmentID = dep.DepartmentID
              LEFT JOIN Prescriptions rx ON a.AppointmentID = rx.AppointmentID
              WHERE a.PatientID = @pid AND a.Status = 'Completed'
              ORDER BY a.AppointmentDate DESC",
            new SqlParameter("@pid", PatientID));
        gvHistory.DataBind();
    }
}
