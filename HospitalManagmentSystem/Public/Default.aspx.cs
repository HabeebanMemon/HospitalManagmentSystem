using System;

public partial class Public_Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadStats();
    }

    void LoadStats()
    {
        litDocCount.Text = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Doctors WHERE IsActive=1").ToString();
        litPatCount.Text = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Patients WHERE IsActive=1").ToString();

        rptDoctors.DataSource = DBHelper.GetDataTable(
            @"SELECT TOP 6 d.FirstName, d.LastName,
                     d.Specialization, d.ConsultationFee, dep.DeptName
              FROM Doctors d
              JOIN Departments dep ON d.DepartmentID = dep.DepartmentID
              WHERE d.IsActive = 1
              ORDER BY NEWID()");
        rptDoctors.DataBind();
    }
}
