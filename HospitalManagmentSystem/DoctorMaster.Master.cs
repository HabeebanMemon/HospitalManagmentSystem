using System;
using System.Web;

public partial class DoctorMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["DoctorID"] == null)
            Response.Redirect("~/Account/Login.aspx");
        litDoctorName.Text = Session["DoctorName"]?.ToString() ?? "Doctor";
    }
}
