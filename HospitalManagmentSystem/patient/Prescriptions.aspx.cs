using System;
using System.Data.SqlClient;

public partial class Patient_Prescriptions : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadPrescriptions();
    }

    void LoadPrescriptions()
    {
        gvRx.DataSource = DBHelper.GetDataTable(
            @"SELECT rx.PrescriptionID, rx.PrescriptionDate,
                     d.FirstName + ' ' + d.LastName AS DoctorName,
                     d.Specialization,
                     rx.Diagnosis, rx.Medicines, rx.Instructions, rx.FollowUpDate
              FROM Prescriptions rx
              JOIN Doctors d ON rx.DoctorID = d.DoctorID
              WHERE rx.PatientID = @pid
              ORDER BY rx.PrescriptionDate DESC",
            new SqlParameter("@pid", PatientID));
        gvRx.DataBind();
    }
}
