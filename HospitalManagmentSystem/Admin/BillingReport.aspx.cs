using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_BillingReport : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadPatients();
            LoadAppointments();
            LoadBills();
        }
    }

    void LoadPatients()
    {
        ddlPatient.DataSource =
            DBHelper.GetDataTable(
                "SELECT PatientID, FirstName + ' ' + LastName AS Name FROM Patients WHERE IsActive=1 ORDER BY FirstName");
        ddlPatient.DataTextField = "Name";
        ddlPatient.DataValueField = "PatientID";
        ddlPatient.DataBind();
        ddlPatient.Items.Insert(0, new ListItem("-- Select Patient --", ""));
    }

    void LoadAppointments()
    {
        ddlAppt.DataSource =
            DBHelper.GetDataTable(
                @"SELECT a.AppointmentID,
                         CONVERT(VARCHAR, a.AppointmentDate, 106) + ' - ' +
                         p.FirstName + ' ' + p.LastName AS Label
                  FROM Appointments a
                  JOIN Patients p ON a.PatientID = p.PatientID
                  WHERE a.Status = 'Completed'
                  ORDER BY a.AppointmentDate DESC");
        ddlAppt.DataTextField = "Label";
        ddlAppt.DataValueField = "AppointmentID";
        ddlAppt.DataBind();
        ddlAppt.Items.Insert(0, new ListItem("-- Select Appointment --", ""));
    }

    void LoadBills(string from = "", string to = "", string status = "")
    {
        string sql = @"SELECT b.BillID, b.BillDate,
                              p.FirstName + ' ' + p.LastName AS PatientName,
                              p.CNIC, p.Phone,
                              b.ConsultationFee, b.MedicineFee,
                              b.RoomFee, b.OtherCharges, b.Discount,
                              b.TotalAmount, b.PaymentStatus, b.PaymentMethod
                       FROM Billing b
                       JOIN Patients p ON b.PatientID = p.PatientID
                       WHERE (@from = '' OR b.BillDate >= @from)
                         AND (@to   = '' OR b.BillDate <= @to)
                         AND (@st   = '' OR b.PaymentStatus = @st)
                       ORDER BY b.BillDate DESC";

        gvBills.DataSource = DBHelper.GetDataTable(sql,
            new SqlParameter("@from", from),
            new SqlParameter("@to", to),
            new SqlParameter("@st", status));
        gvBills.DataBind();

        // Summary totals
        DataTable summary = DBHelper.GetDataTable(
            "SELECT SUM(TotalAmount) AS Total, " +
            "SUM(CASE WHEN PaymentStatus='Paid' THEN TotalAmount ELSE 0 END) AS Collected " +
            "FROM Billing");

        if (summary.Rows.Count > 0)
        {
            litTotal.Text = string.Format("{0:N0}", summary.Rows[0]["Total"]);
            litCollected.Text = string.Format("{0:N0}", summary.Rows[0]["Collected"]);
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadBills(txtFrom.Text, txtTo.Text, ddlPayStatus.SelectedValue);
    }

    protected void gvBills_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "MarkPaid")
        {
            int billId = int.Parse(e.CommandArgument.ToString());
            DBHelper.ExecuteNonQuery(
                "UPDATE Billing SET PaymentStatus='Paid', PaidDate=GETDATE() WHERE BillID=@id",
                new SqlParameter("@id", billId));
            LoadBills();
        }
    }

    protected void btnGenerateBill_Click(object sender, EventArgs e)
    {
        if (ddlPatient.SelectedValue == "" || ddlAppt.SelectedValue == "")
        {
            lblMsg.Text = "Please select a patient and appointment.";
            lblMsg.CssClass = "alert alert-danger d-block mb-3";
            return;
        }

        DBHelper.ExecuteStoredProc("sp_GenerateBill",
            new SqlParameter("@PatientID", int.Parse(ddlPatient.SelectedValue)),
            new SqlParameter("@AppointmentID", int.Parse(ddlAppt.SelectedValue)),
            new SqlParameter("@ConsultFee", decimal.Parse(txtConsultFee.Text)),
            new SqlParameter("@MedFee", decimal.Parse(txtMedFee.Text)),
            new SqlParameter("@RoomFee", decimal.Parse(txtRoomFee.Text)),
            new SqlParameter("@OtherCharges", decimal.Parse(txtOtherFee.Text)),
            new SqlParameter("@Discount", decimal.Parse(txtDiscount.Text)),
            new SqlParameter("@PaymentMethod", ddlPayMethod.SelectedValue));

        lblMsg.Text = "Bill generated successfully!";
        lblMsg.CssClass = "alert alert-success d-block mb-3";
        LoadBills();
    }
}
