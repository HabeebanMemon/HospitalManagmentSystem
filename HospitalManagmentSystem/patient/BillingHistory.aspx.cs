using System;
using System.Data.SqlClient;

public partial class Patient_BillingHistory : System.Web.UI.Page
{
    int PatientID { get { return (int)Session["PatientID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["PatientID"] == null)
            Response.Redirect("~/Account/PatientLogin.aspx");

        if (!IsPostBack) LoadBills();
    }

    void LoadBills()
    {
        gvBills.DataSource = DBHelper.GetDataTable(
            @"SELECT b.BillID, b.BillDate,
                     b.ConsultationFee, b.MedicineFee, b.RoomFee,
                     b.OtherCharges, b.Discount, b.TotalAmount,
                     b.PaymentStatus, b.PaymentMethod, b.PaidDate
              FROM Billing b
              WHERE b.PatientID = @pid
              ORDER BY b.BillDate DESC",
            new SqlParameter("@pid", PatientID));
        gvBills.DataBind();

        object totalDue = DBHelper.ExecuteScalar(
            "SELECT ISNULL(SUM(TotalAmount), 0) FROM Billing WHERE PatientID=@pid AND PaymentStatus='Unpaid'",
            new SqlParameter("@pid", PatientID));
        litDue.Text = string.Format("Rs. {0:N0}", totalDue);
    }
}
