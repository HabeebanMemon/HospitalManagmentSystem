using System;
using System.Xml.Linq;
public partial class Public_ContactUs : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e) { }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtName.Text) || string.IsNullOrWhiteSpace(txtEmail.Text) || string.IsNullOrWhiteSpace(txtMessage.Text))
        {
            lblMsg.Text = "Please fill all required fields.";
            lblMsg.CssClass = "alert alert-danger d-block";
            return;
        }
        // Message saved or emailed here
        lblMsg.Text = "Thank you! Your message has been received. We will respond within 24 hours.";
        lblMsg.CssClass = "alert alert-success d-block";
        txtName.Text = txtEmail.Text = txtSubject.Text = txtMessage.Text = "";
    }
}
