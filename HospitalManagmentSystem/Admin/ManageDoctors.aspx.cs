using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_ManageDoctors : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) { LoadDepartments(); LoadDoctors(); }
    }

    void LoadDoctors(string search = "")
    {
        string sql = @"SELECT d.DoctorID,
                              d.FirstName + ' ' + d.LastName AS FullName,
                              d.CNIC, d.Email, d.Phone,
                              d.Specialization, d.ConsultationFee,
                              dep.DeptName, d.IsActive
                       FROM Doctors d
                       LEFT JOIN Departments dep ON d.DepartmentID = dep.DepartmentID
                       WHERE (@s = '' OR d.FirstName LIKE '%'+@s+'%'
                                      OR d.LastName  LIKE '%'+@s+'%'
                                      OR d.CNIC      LIKE '%'+@s+'%'
                                      OR d.Email     LIKE '%'+@s+'%')
                       ORDER BY d.CreatedDate DESC";

        gvDoctors.DataSource = DBHelper.GetDataTable(sql, new SqlParameter("@s", search));
        gvDoctors.DataBind();
    }

    void LoadDepartments()
    {
        ddlDept.DataSource = DBHelper.GetDataTable("SELECT DepartmentID, DeptName FROM Departments WHERE IsActive=1 ORDER BY DeptName");
        ddlDept.DataTextField = "DeptName";
        ddlDept.DataValueField = "DepartmentID";
        ddlDept.DataBind();
        ddlDept.Items.Insert(0, new ListItem("-- Select Department --", ""));
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadDoctors(txtSearch.Text.Trim());
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtFName.Text) || string.IsNullOrWhiteSpace(txtCNIC.Text) ||
            string.IsNullOrWhiteSpace(txtEmail.Text) || string.IsNullOrWhiteSpace(txtUsername.Text))
        {
            ShowMsg("Please fill all required fields.", false);
            return;
        }

        int doctorId = string.IsNullOrEmpty(hfDoctorID.Value) ? 0 : int.Parse(hfDoctorID.Value);

        if (doctorId == 0)
        {
            // Check duplicate CNIC
            object result = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Doctors WHERE CNIC=@c",
                new SqlParameter("@c", txtCNIC.Text.Trim()));
            if (Convert.ToInt32(result) > 0) { ShowMsg("Doctor with this CNIC already exists.", false); return; }

            if (string.IsNullOrWhiteSpace(txtPassword.Text) || txtPassword.Text.Length < 6)
            { ShowMsg("Password must be at least 6 characters.", false); return; }

            DBHelper.ExecuteNonQuery(
                @"INSERT INTO Doctors (FirstName,LastName,CNIC,Email,Phone,Address,Gender,
                  Qualification,Specialization,DepartmentID,ConsultationFee,Username,PasswordHash,JoiningDate)
                  VALUES (@fn,@ln,@cnic,@em,@ph,@addr,@gen,@qual,@spec,@dept,@fee,@user,@pwd,@jdate)",
                new SqlParameter("@fn", txtFName.Text.Trim()),
                new SqlParameter("@ln", txtLName.Text.Trim()),
                new SqlParameter("@cnic", txtCNIC.Text.Trim()),
                new SqlParameter("@em", txtEmail.Text.Trim()),
                new SqlParameter("@ph", txtPhone.Text.Trim()),
                new SqlParameter("@addr", txtAddress.Text.Trim()),
                new SqlParameter("@gen", ddlGender.SelectedValue),
                new SqlParameter("@qual", txtQualification.Text.Trim()),
                new SqlParameter("@spec", txtSpecialization.Text.Trim()),
                new SqlParameter("@dept", int.Parse(ddlDept.SelectedValue == "" ? "0" : ddlDept.SelectedValue)),
                new SqlParameter("@fee", decimal.Parse(txtFee.Text == "" ? "0" : txtFee.Text)),
                new SqlParameter("@user", txtUsername.Text.Trim()),
                new SqlParameter("@pwd", DBHelper.HashPassword(txtPassword.Text)),
                new SqlParameter("@jdate", string.IsNullOrEmpty(txtJoinDate.Text) ? (object)DateTime.Now : DateTime.Parse(txtJoinDate.Text)));

            ShowMsg("Doctor added successfully!", true);
        }
        else
        {
            DBHelper.ExecuteNonQuery(
                @"UPDATE Doctors SET FirstName=@fn,LastName=@ln,Email=@em,Phone=@ph,
                  Address=@addr,Gender=@gen,Qualification=@qual,Specialization=@spec,
                  DepartmentID=@dept,ConsultationFee=@fee WHERE DoctorID=@id",
                new SqlParameter("@fn", txtFName.Text.Trim()),
                new SqlParameter("@ln", txtLName.Text.Trim()),
                new SqlParameter("@em", txtEmail.Text.Trim()),
                new SqlParameter("@ph", txtPhone.Text.Trim()),
                new SqlParameter("@addr", txtAddress.Text.Trim()),
                new SqlParameter("@gen", ddlGender.SelectedValue),
                new SqlParameter("@qual", txtQualification.Text.Trim()),
                new SqlParameter("@spec", txtSpecialization.Text.Trim()),
                new SqlParameter("@dept", int.Parse(ddlDept.SelectedValue == "" ? "0" : ddlDept.SelectedValue)),
                new SqlParameter("@fee", decimal.Parse(txtFee.Text == "" ? "0" : txtFee.Text)),
                new SqlParameter("@id", doctorId));

            ShowMsg("Doctor updated successfully!", true);
        }

        hfDoctorID.Value = "";
        ClearForm();
        LoadDoctors();
    }

    protected void gvDoctors_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int doctorId = int.Parse(e.CommandArgument.ToString());

        if (e.CommandName == "ToggleStatus")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Doctors SET IsActive = CASE WHEN IsActive=1 THEN 0 ELSE 1 END WHERE DoctorID=@id",
                new SqlParameter("@id", doctorId));
            LoadDoctors();
        }
        else if (e.CommandName == "EditDoc")
        {
            DataTable dt = DBHelper.GetDataTable("SELECT * FROM Doctors WHERE DoctorID=@id",
                new SqlParameter("@id", doctorId));
            if (dt.Rows.Count > 0) PopulateForm(dt.Rows[0]);
            hfDoctorID.Value = doctorId.ToString();
        }
    }

    void PopulateForm(DataRow r)
    {
        txtFName.Text = r["FirstName"].ToString();
        txtLName.Text = r["LastName"].ToString();
        txtCNIC.Text = r["CNIC"].ToString();
        txtEmail.Text = r["Email"].ToString();
        txtPhone.Text = r["Phone"].ToString();
        txtAddress.Text = r["Address"].ToString();
        txtQualification.Text = r["Qualification"].ToString();
        txtSpecialization.Text = r["Specialization"].ToString();
        txtFee.Text = r["ConsultationFee"].ToString();
        txtUsername.Text = r["Username"].ToString();
        txtPassword.Text = "";
        ddlGender.SelectedValue = r["Gender"].ToString();
        if (r["DepartmentID"] != DBNull.Value)
            ddlDept.SelectedValue = r["DepartmentID"].ToString();
        if (r["JoiningDate"] != DBNull.Value)
            txtJoinDate.Text = Convert.ToDateTime(r["JoiningDate"]).ToString("yyyy-MM-dd");
    }

    void ClearForm()
    {
        txtFName.Text = txtLName.Text = txtCNIC.Text = txtEmail.Text = "";
        txtPhone.Text = txtAddress.Text = txtQualification.Text = txtSpecialization.Text = "";
        txtFee.Text = "0"; txtUsername.Text = txtPassword.Text = txtJoinDate.Text = "";
        ddlGender.SelectedIndex = 0; ddlDept.SelectedIndex = 0;
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success ? "alert alert-success d-block" : "alert alert-danger d-block";
    }
}
