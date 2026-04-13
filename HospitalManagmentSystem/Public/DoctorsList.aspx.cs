using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Public_DoctorsList : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) { LoadDepts(); LoadDoctors(); }
    }

    void LoadDepts()
    {
        ddlDept.DataSource = DBHelper.GetDataTable("SELECT DepartmentID, DeptName FROM Departments WHERE IsActive=1 ORDER BY DeptName");
        ddlDept.DataTextField = "DeptName";
        ddlDept.DataValueField = "DepartmentID";
        ddlDept.DataBind();
        ddlDept.Items.Insert(0, new ListItem("All Departments", ""));
    }

    void LoadDoctors(string search = "", string dept = "")
    {
        string sql = @"SELECT d.DoctorID, d.FirstName, d.LastName,
                              d.Specialization, d.Qualification,
                              d.ConsultationFee, dep.DeptName
                       FROM Doctors d
                       JOIN Departments dep ON d.DepartmentID = dep.DepartmentID
                       WHERE d.IsActive = 1
                         AND (@dept = '' OR d.DepartmentID = @dept)
                         AND (@s   = '' OR d.FirstName     LIKE '%'+@s+'%'
                                        OR d.LastName      LIKE '%'+@s+'%'
                                        OR d.Specialization LIKE '%'+@s+'%')
                       ORDER BY d.FirstName";

        rptDoctors.DataSource = DBHelper.GetDataTable(sql,
            new SqlParameter("@s", search),
            new SqlParameter("@dept", dept));
        rptDoctors.DataBind();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadDoctors(txtSearch.Text.Trim(), ddlDept.SelectedValue);
    }

    protected void ddlDept_Changed(object sender, EventArgs e)
    {
        LoadDoctors(txtSearch.Text.Trim(), ddlDept.SelectedValue);
    }
}
