using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Doctor_PatientRecords : System.Web.UI.Page
{
    int DoctorID { get { return (int)Session["DoctorID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadPatients();
    }

    void LoadPatients(string search = "")
    {
        string sql = @"SELECT DISTINCT p.PatientID,
                              p.FirstName + ' ' + p.LastName AS FullName,
                              p.CNIC, p.Phone, p.BloodGroup,
                              DATEDIFF(YEAR, p.DateOfBirth, GETDATE()) AS Age,
                              MAX(a.AppointmentDate) AS LastVisit
                       FROM Appointments a
                       JOIN Patients p ON a.PatientID = p.PatientID
                       WHERE a.DoctorID = @did
                         AND (@s = '' OR p.FirstName LIKE '%'+@s+'%'
                                      OR p.LastName  LIKE '%'+@s+'%'
                                      OR p.CNIC      LIKE '%'+@s+'%'
                                      OR p.Phone     LIKE '%'+@s+'%')
                       GROUP BY p.PatientID, p.FirstName, p.LastName,
                                p.CNIC, p.Phone, p.BloodGroup, p.DateOfBirth
                       ORDER BY LastVisit DESC";

        gvPatients.DataSource = DBHelper.GetDataTable(sql,
            new SqlParameter("@did", DoctorID),
            new SqlParameter("@s", search));
        gvPatients.DataBind();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadPatients(txtSearch.Text.Trim());
    }

    protected void gvPatients_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        // Reserved for future row commands
    }
}
