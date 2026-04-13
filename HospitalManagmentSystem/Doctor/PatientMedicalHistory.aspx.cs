using System;
using System.Data;
using System.Data.SqlClient;
using System.Net;

public partial class Doctor_PatientMedicalHistory : System.Web.UI.Page
{
    int DoctorID { get { return (int)Session["DoctorID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int pid = int.Parse(Request.QueryString["pid"] ?? "0");
            if (pid > 0)
                LoadHistory(pid);
            else
                Response.Redirect("PatientRecords.aspx");
        }
    }

    void LoadHistory(int pid)
    {
        // Load patient info
        DataTable dtP = DBHelper.GetDataTable(
            @"SELECT FirstName + ' ' + LastName AS FullName, CNIC,
                     DATEDIFF(YEAR, DateOfBirth, GETDATE()) AS Age,
                     Gender, BloodGroup, Phone, Address
              FROM Patients WHERE PatientID = @pid",
            new SqlParameter("@pid", pid));

        if (dtP.Rows.Count > 0)
        {
            DataRow r = dtP.Rows[0];
            litName.Text = r["FullName"].ToString();
            litCNIC.Text = r["CNIC"].ToString();
            litAge.Text = r["Age"].ToString() + " yrs, " + r["Gender"].ToString();
            litBlood.Text = r["BloodGroup"].ToString();
            litPhone.Text = r["Phone"].ToString();
            litAddress.Text = r["Address"].ToString();
        }

        // Load appointment + prescription history
        gvHistory.DataSource = DBHelper.GetDataTable(
            @"SELECT a.AppointmentDate, a.Status, a.Reason, a.Notes,
                     rx.Diagnosis, rx.Medicines, rx.Instructions,
                     rx.FollowUpDate, rx.PrescriptionDate
              FROM Appointments a
              LEFT JOIN Prescriptions rx ON a.AppointmentID = rx.AppointmentID
              WHERE a.PatientID = @pid AND a.DoctorID = @did
              ORDER BY a.AppointmentDate DESC",
            new SqlParameter("@pid", pid),
            new SqlParameter("@did", DoctorID));
        gvHistory.DataBind();
    }
}
