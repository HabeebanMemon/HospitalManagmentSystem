using System;

public partial class Account_Logout : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Clear all session data
        Session.Clear();
        Session.Abandon();

        // Redirect to public home page
        Response.Redirect("~/Public/Default.aspx");
    }
}
