using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_ManagePatients : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadPatients();
    }

    void LoadPatients(string search = "")
    {
        string sql = @"SELECT PatientID,
                              FirstName + ' ' + LastName AS FullName,
                              CNIC, Email, Phone, Gender, BloodGroup, City,
                              DATEDIFF(YEAR, DateOfBirth, GETDATE()) AS Age,
                              FORMAT(RegistrationDate, 'dd MMM yyyy') AS RegDate,
                              IsActive
                       FROM Patients
                       WHERE (@s = '' OR FirstName LIKE '%'+@s+'%'
                                      OR LastName  LIKE '%'+@s+'%'
                                      OR CNIC      LIKE '%'+@s+'%'
                                      OR Email     LIKE '%'+@s+'%'
                                      OR Phone     LIKE '%'+@s+'%')
                       ORDER BY RegistrationDate DESC";

        gvPatients.DataSource = DBHelper.GetDataTable(sql, new SqlParameter("@s", search));
        gvPatients.DataBind();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadPatients(txtSearch.Text.Trim());
    }

    protected void gvPatients_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int pid = int.Parse(e.CommandArgument.ToString());

        if (e.CommandName == "ToggleStatus")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Patients SET IsActive = CASE WHEN IsActive=1 THEN 0 ELSE 1 END WHERE PatientID=@id",
                new SqlParameter("@id", pid));
            LoadPatients();
        }
        else if (e.CommandName == "ViewDetails")
        {
            Response.Redirect("ManagePatients.aspx?view=" + pid);
        }
    }
}
