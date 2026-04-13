using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_ManageDepartments : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadDepts();
    }

    void LoadDepts()
    {
        gvDepts.DataSource = DBHelper.GetDataTable(
            @"SELECT d.DepartmentID, d.DeptName, d.Description,
                     doc.FirstName + ' ' + doc.LastName AS HeadDoctor,
                     d.IsActive,
                     COUNT(doc2.DoctorID) AS DoctorCount
              FROM Departments d
              LEFT JOIN Doctors doc  ON d.HeadDoctorID    = doc.DoctorID
              LEFT JOIN Doctors doc2 ON doc2.DepartmentID = d.DepartmentID AND doc2.IsActive=1
              GROUP BY d.DepartmentID, d.DeptName, d.Description,
                       doc.FirstName, doc.LastName, d.IsActive
              ORDER BY d.DeptName");
        gvDepts.DataBind();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        string name = txtDeptName.Text.Trim();
        string desc = txtDesc.Text.Trim();
        int deptId = string.IsNullOrEmpty(hfDeptID.Value) ? 0 : int.Parse(hfDeptID.Value);

        if (string.IsNullOrEmpty(name)) { ShowMsg("Department name is required.", false); return; }

        if (deptId == 0)
        {
            DBHelper.ExecuteNonQuery(
                "INSERT INTO Departments (DeptName, Description) VALUES (@n, @d)",
                new SqlParameter("@n", name),
                new SqlParameter("@d", desc));
            ShowMsg("Department added successfully!", true);
        }
        else
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Departments SET DeptName=@n, Description=@d WHERE DepartmentID=@id",
                new SqlParameter("@n", name),
                new SqlParameter("@d", desc),
                new SqlParameter("@id", deptId));
            ShowMsg("Department updated successfully!", true);
        }

        hfDeptID.Value = "";
        txtDeptName.Text = "";
        txtDesc.Text = "";
        LoadDepts();
    }

    protected void gvDepts_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = int.Parse(e.CommandArgument.ToString());

        if (e.CommandName == "ToggleStatus")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Departments SET IsActive = CASE WHEN IsActive=1 THEN 0 ELSE 1 END WHERE DepartmentID=@id",
                new SqlParameter("@id", id));
            LoadDepts();
        }
        else if (e.CommandName == "EditDept")
        {
            DataTable dt = DBHelper.GetDataTable("SELECT * FROM Departments WHERE DepartmentID=@id",
                new SqlParameter("@id", id));
            if (dt.Rows.Count > 0)
            {
                hfDeptID.Value = id.ToString();
                txtDeptName.Text = dt.Rows[0]["DeptName"].ToString();
                txtDesc.Text = dt.Rows[0]["Description"].ToString();
            }
        }
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success ? "alert alert-success d-block" : "alert alert-danger d-block";
    }
}
