using System;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_FinancialReports : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Pre-select current month and year
            ddlMonth.SelectedValue = DateTime.Now.Month.ToString();
            txtYear.Text = DateTime.Now.Year.ToString();
            LoadReports();
        }
    }

    void LoadReports()
    {
        int month = int.Parse(string.IsNullOrEmpty(ddlMonth.SelectedValue)
                              ? DateTime.Now.Month.ToString()
                              : ddlMonth.SelectedValue);

        int year = int.Parse(string.IsNullOrEmpty(txtYear.Text)
                             ? DateTime.Now.Year.ToString()
                             : txtYear.Text);

        // Monthly Summary
        DataTable summary = DBHelper.GetDataTable(
            @"SELECT
                SUM(TotalAmount) AS GrossRevenue,
                SUM(CASE WHEN PaymentStatus='Paid'   THEN TotalAmount ELSE 0 END) AS Collected,
                SUM(CASE WHEN PaymentStatus='Unpaid' THEN TotalAmount ELSE 0 END) AS Pending,
                SUM(Discount)   AS TotalDiscount,
                COUNT(*)        AS TotalBills,
                SUM(CASE WHEN PaymentStatus='Paid' THEN 1 ELSE 0 END) AS PaidBills
              FROM Billing
              WHERE MONTH(BillDate) = @m AND YEAR(BillDate) = @y",
            new SqlParameter("@m", month),
            new SqlParameter("@y", year));

        if (summary != null && summary.Rows.Count > 0)
        {
            DataRow r = summary.Rows[0];
            litGross.Text = string.Format("{0:N0}", r["GrossRevenue"]);
            litCollected.Text = string.Format("{0:N0}", r["Collected"]);
            litPending.Text = string.Format("{0:N0}", r["Pending"]);
            litDiscount.Text = string.Format("{0:N0}", r["TotalDiscount"]);
            litBillCount.Text = r["TotalBills"].ToString();
        }

        // Revenue by Department
        gvByDept.DataSource = DBHelper.GetDataTable(
            @"SELECT dep.DeptName,
                     COUNT(b.BillID)    AS Bills,
                     SUM(b.TotalAmount) AS Revenue
              FROM Billing b
              JOIN Appointments a  ON b.AppointmentID  = a.AppointmentID
              JOIN Departments  dep ON a.DepartmentID  = dep.DepartmentID
              WHERE MONTH(b.BillDate) = @m AND YEAR(b.BillDate) = @y
              GROUP BY dep.DeptName
              ORDER BY Revenue DESC",
            new SqlParameter("@m", month),
            new SqlParameter("@y", year));
        gvByDept.DataBind();

        // Revenue by Doctor
        gvByDoc.DataSource = DBHelper.GetDataTable(
            @"SELECT d.FirstName + ' ' + d.LastName AS DoctorName,
                     d.Specialization,
                     COUNT(b.BillID)    AS Patients,
                     SUM(b.TotalAmount) AS Revenue
              FROM Billing b
              JOIN Appointments a ON b.AppointmentID = a.AppointmentID
              JOIN Doctors      d ON a.DoctorID       = d.DoctorID
              WHERE MONTH(b.BillDate) = @m AND YEAR(b.BillDate) = @y
              GROUP BY d.DoctorID, d.FirstName, d.LastName, d.Specialization
              ORDER BY Revenue DESC",
            new SqlParameter("@m", month),
            new SqlParameter("@y", year));
        gvByDoc.DataBind();
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        LoadReports();
    }
}
