using System;
using System.Data.SqlClient;

public partial class Doctor_ViewPrescriptions : System.Web.UI.Page
{
    int DoctorID { get { return (int)Session["DoctorID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadPrescriptions();
    }

    void LoadPrescriptions(string search = "")
    {
        string sql = @"SELECT rx.PrescriptionID, rx.PrescriptionDate,
                              p.FirstName + ' ' + p.LastName AS PatientName,
                              p.CNIC, rx.Diagnosis, rx.Medicines,
                              rx.Instructions, rx.FollowUpDate
                       FROM Prescriptions rx
                       JOIN Patients p ON rx.PatientID = p.PatientID
                       WHERE rx.DoctorID = @did
                         AND (@s = '' OR p.FirstName  LIKE '%'+@s+'%'
                                      OR p.LastName   LIKE '%'+@s+'%'
                                      OR rx.Diagnosis LIKE '%'+@s+'%')
                       ORDER BY rx.PrescriptionDate DESC";

        gvRx.DataSource = DBHelper.GetDataTable(sql,
            new SqlParameter("@did", DoctorID),
            new SqlParameter("@s", search));
        gvRx.DataBind();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadPrescriptions(txtSearch.Text.Trim());
    }
}