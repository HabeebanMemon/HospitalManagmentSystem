using System;
using System.Data.SqlClient;

public partial class Patient_PatientDashboard : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadDashboard();
    }

    void LoadDashboard()
    {
        litPatientName.Text = Session["PatientName"] != null
                              ? Session["PatientName"].ToString() : "Patient";

        // Upcoming appointments
        gvUpcoming.DataSource = DBHelper.GetDataTable(
            @"SELECT TOP 5
                     a.AppointmentDate, a.AppointmentTime, a.TokenNumber,
                     a.Status,
                     d.FirstName + ' ' + d.LastName AS DoctorName,
                     dep.DeptName
              FROM Appointments a
              JOIN Doctors     d   ON a.DoctorID     = d.DoctorID
              JOIN Departments dep ON a.DepartmentID = dep.DepartmentID
              WHERE a.PatientID = @pid
                AND a.AppointmentDate >= CAST(GETDATE() AS DATE)
                AND a.Status != 'Cancelled'
              ORDER BY a.AppointmentDate, a.AppointmentTime",
            new SqlParameter("@pid", PatientID));
        gvUpcoming.DataBind();

        // Count upcoming appointments
        object apptCount = DBHelper.ExecuteScalar(
            @"SELECT COUNT(*) FROM Appointments
              WHERE PatientID=@pid
                AND AppointmentDate >= CAST(GETDATE() AS DATE)
                AND Status != 'Cancelled'",
            new SqlParameter("@pid", PatientID));
        litApptCount.Text = apptCount != null ? apptCount.ToString() : "0";

        // Prescription count
        object rxCount = DBHelper.ExecuteScalar(
            "SELECT COUNT(*) FROM Prescriptions WHERE PatientID=@pid",
            new SqlParameter("@pid", PatientID));
        litRxCount.Text = rxCount != null ? rxCount.ToString() : "0";

        // Pending bills
        object billCount = DBHelper.ExecuteScalar(
            "SELECT COUNT(*) FROM Billing WHERE PatientID=@pid AND PaymentStatus='Unpaid'",
            new SqlParameter("@pid", PatientID));
        litBillCount.Text = billCount != null ? billCount.ToString() : "0";
    }
}
