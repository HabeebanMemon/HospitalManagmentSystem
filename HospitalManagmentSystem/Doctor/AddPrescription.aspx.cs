using System;
using System.Data;
using System.Data.SqlClient;

public partial class Doctor_AddPrescription : System.Web.UI.Page
{
    int DoctorID { get { return (int)Session["DoctorID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int apptId = int.Parse(Request.QueryString["apptid"] ?? "0");
            if (apptId > 0)
                LoadPatientInfo(apptId);
            else
                Response.Redirect("DoctorDashboard.aspx");
        }
    }

    void LoadPatientInfo(int apptId)
    {
        string sql = @"SELECT p.FirstName + ' ' + p.LastName AS PatientName,
                              p.PatientID, p.Gender,
                              DATEDIFF(YEAR, p.DateOfBirth, GETDATE()) AS Age,
                              p.BloodGroup, a.AppointmentDate, a.Reason
                       FROM Appointments a
                       JOIN Patients p ON a.PatientID = p.PatientID
                       WHERE a.AppointmentID = @id AND a.DoctorID = @did";

        DataTable dt = DBHelper.GetDataTable(sql,
            new SqlParameter("@id", apptId),
            new SqlParameter("@did", DoctorID));

        if (dt.Rows.Count > 0)
        {
            DataRow r = dt.Rows[0];
            litPatient.Text = r["PatientName"].ToString();
            litAge.Text = r["Age"].ToString() + " yrs, " + r["Gender"].ToString();
            litBlood.Text = r["BloodGroup"].ToString();
            hfPatientID.Value = r["PatientID"].ToString();
            hfApptID.Value = apptId.ToString();
        }
        else
        {
            Response.Redirect("DoctorDashboard.aspx");
        }
    }

    protected void btnSavePrescription_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtDiagnosis.Text) ||
            string.IsNullOrWhiteSpace(txtMedicines.Text))
        {
            lblMsg.Text = "Diagnosis and Medicines are required.";
            lblMsg.CssClass = "alert alert-danger d-block";
            return;
        }

        object followUp = string.IsNullOrEmpty(txtFollowUp.Text)
                          ? (object)DBNull.Value
                          : DateTime.Parse(txtFollowUp.Text);

        DBHelper.ExecuteNonQuery(
            @"INSERT INTO Prescriptions
                (AppointmentID, PatientID, DoctorID, Diagnosis, Medicines, Instructions, FollowUpDate)
              VALUES (@aid, @pid, @did, @diag, @med, @inst, @fdate)",
            new SqlParameter("@aid", int.Parse(hfApptID.Value)),
            new SqlParameter("@pid", int.Parse(hfPatientID.Value)),
            new SqlParameter("@did", DoctorID),
            new SqlParameter("@diag", txtDiagnosis.Text.Trim()),
            new SqlParameter("@med", txtMedicines.Text.Trim()),
            new SqlParameter("@inst", txtInstructions.Text.Trim()),
            new SqlParameter("@fdate", followUp));

        // Mark appointment as Completed
        DBHelper.ExecuteNonQuery(
            "UPDATE Appointments SET Status='Completed' WHERE AppointmentID=@id",
            new SqlParameter("@id", int.Parse(hfApptID.Value)));

        lblMsg.Text = "Prescription saved successfully!";
        lblMsg.CssClass = "alert alert-success d-block";

        // Disable save button to prevent duplicate
        btnSavePrescription.Enabled = false;
    }
}
