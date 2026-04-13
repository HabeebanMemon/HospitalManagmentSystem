using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Doctor_MySchedule : System.Web.UI.Page
{
    int DoctorID { get { return (int)Session["DoctorID"]; } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadSchedule();
    }

    void LoadSchedule()
    {
        gvSchedule.DataSource = DBHelper.GetDataTable(
            @"SELECT ScheduleID, DayOfWeek, StartTime, EndTime, MaxPatients, IsAvailable
              FROM DoctorSchedules
              WHERE DoctorID = @did
              ORDER BY CASE DayOfWeek
                  WHEN 'Monday'    THEN 1
                  WHEN 'Tuesday'   THEN 2
                  WHEN 'Wednesday' THEN 3
                  WHEN 'Thursday'  THEN 4
                  WHEN 'Friday'    THEN 5
                  WHEN 'Saturday'  THEN 6
                  ELSE 7 END",
            new SqlParameter("@did", DoctorID));
        gvSchedule.DataBind();
    }

    protected void btnAddSlot_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtStart.Text) || string.IsNullOrEmpty(txtEnd.Text))
        {
            ShowMsg("Please enter start and end times.", false);
            return;
        }

        // Check if this day already has a slot
        object result = DBHelper.ExecuteScalar(
            "SELECT COUNT(*) FROM DoctorSchedules WHERE DoctorID=@did AND DayOfWeek=@day",
            new SqlParameter("@did", DoctorID),
            new SqlParameter("@day", ddlDay.SelectedValue));

        int exists = Convert.ToInt32(result);

        if (exists > 0)
        {
            DBHelper.ExecuteNonQuery(
                @"UPDATE DoctorSchedules
                  SET StartTime=@st, EndTime=@et, MaxPatients=@mp, IsAvailable=1
                  WHERE DoctorID=@did AND DayOfWeek=@day",
                new SqlParameter("@st", TimeSpan.Parse(txtStart.Text)),
                new SqlParameter("@et", TimeSpan.Parse(txtEnd.Text)),
                new SqlParameter("@mp", int.Parse(txtMax.Text == "" ? "20" : txtMax.Text)),
                new SqlParameter("@did", DoctorID),
                new SqlParameter("@day", ddlDay.SelectedValue));
        }
        else
        {
            DBHelper.ExecuteNonQuery(
                @"INSERT INTO DoctorSchedules (DoctorID, DayOfWeek, StartTime, EndTime, MaxPatients)
                  VALUES (@did, @day, @st, @et, @mp)",
                new SqlParameter("@did", DoctorID),
                new SqlParameter("@day", ddlDay.SelectedValue),
                new SqlParameter("@st", TimeSpan.Parse(txtStart.Text)),
                new SqlParameter("@et", TimeSpan.Parse(txtEnd.Text)),
                new SqlParameter("@mp", int.Parse(txtMax.Text == "" ? "20" : txtMax.Text)));
        }

        ShowMsg("Schedule slot saved successfully!", true);
        LoadSchedule();
    }

    protected void gvSchedule_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = int.Parse(e.CommandArgument.ToString());

        if (e.CommandName == "ToggleAvail")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE DoctorSchedules SET IsAvailable = CASE WHEN IsAvailable=1 THEN 0 ELSE 1 END WHERE ScheduleID=@id",
                new SqlParameter("@id", id));
            LoadSchedule();
        }
        else if (e.CommandName == "DelSlot")
        {
            DBHelper.ExecuteNonQuery(
                "DELETE FROM DoctorSchedules WHERE ScheduleID=@id",
                new SqlParameter("@id", id));
            LoadSchedule();
        }
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success ? "alert alert-success d-block" : "alert alert-danger d-block";
    }
}
