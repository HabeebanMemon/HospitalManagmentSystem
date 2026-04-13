using System;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_SystemSettings : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadSettings();
    }

    void LoadSettings()
    {
        DataTable dt = DBHelper.GetDataTable(
            "SELECT SettingKey, SettingValue FROM SystemSettings ORDER BY SettingKey");

        foreach (DataRow r in dt.Rows)
        {
            string key = r["SettingKey"].ToString();
            string val = r["SettingValue"].ToString();

            System.Web.UI.WebControls.TextBox ctrl =
                FindControl("txt" + key) as System.Web.UI.WebControls.TextBox;

            if (ctrl != null) ctrl.Text = val;
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        string[] keys = {
            "HospitalName", "HospitalPhone", "HospitalEmail",
            "HospitalAddress", "AppointmentFee",
            "WorkingHours", "MaxAppointments"
        };

        foreach (string key in keys)
        {
            System.Web.UI.WebControls.TextBox ctrl =
                FindControl("txt" + key) as System.Web.UI.WebControls.TextBox;

            if (ctrl == null) continue;

            DBHelper.ExecuteNonQuery(
                @"IF EXISTS (SELECT 1 FROM SystemSettings WHERE SettingKey = @k)
                      UPDATE SystemSettings SET SettingValue = @v, UpdatedDate = GETDATE() WHERE SettingKey = @k
                  ELSE
                      INSERT INTO SystemSettings (SettingKey, SettingValue) VALUES (@k, @v)",
                new SqlParameter("@k", key),
                new SqlParameter("@v", ctrl.Text.Trim()));
        }

        lblMsg.Text = "Settings saved successfully!";
        lblMsg.CssClass = "alert alert-success d-block";
    }
}
