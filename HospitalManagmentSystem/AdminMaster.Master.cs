using System;
using System.Web;

public partial class AdminMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Enforce admin session on every page using this master
        if (Session["AdminID"] == null)
        {
            Response.Redirect("~/Account/AdminLogin.aspx");
        }
        litAdminName.Text = Session["AdminName"]?.ToString() ?? "Admin";
    }
}
