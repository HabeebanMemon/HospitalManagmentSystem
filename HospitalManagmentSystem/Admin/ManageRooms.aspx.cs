using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_ManageRooms : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) { LoadRooms(); LoadDepts(); }
    }

    void LoadRooms()
    {
        gvRooms.DataSource = DBHelper.GetDataTable(
            @"SELECT r.RoomID, r.RoomNumber, r.RoomType,
                     dep.DeptName, r.Capacity, r.PricePerDay,
                     r.IsOccupied, r.IsActive
              FROM Rooms r
              LEFT JOIN Departments dep ON r.DepartmentID = dep.DepartmentID
              ORDER BY r.RoomType, r.RoomNumber");
        gvRooms.DataBind();

        litTotal.Text = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Rooms WHERE IsActive=1").ToString();
        litAvail.Text = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Rooms WHERE IsActive=1 AND IsOccupied=0").ToString();
        litOccupied.Text = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Rooms WHERE IsActive=1 AND IsOccupied=1").ToString();
    }

    void LoadDepts()
    {
        ddlDept.DataSource = DBHelper.GetDataTable("SELECT DepartmentID, DeptName FROM Departments WHERE IsActive=1");
        ddlDept.DataTextField = "DeptName";
        ddlDept.DataValueField = "DepartmentID";
        ddlDept.DataBind();
        ddlDept.Items.Insert(0, new ListItem("-- Select --", ""));
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtRoomNo.Text))
        { ShowMsg("Room number is required.", false); return; }

        if (string.IsNullOrEmpty(ddlDept.SelectedValue))
        { ShowMsg("Please select a department.", false); return; }

        if (string.IsNullOrEmpty(hfRoomID.Value))
        {
            DBHelper.ExecuteNonQuery(
                @"INSERT INTO Rooms (RoomNumber, RoomType, DepartmentID, Capacity, PricePerDay)
                  VALUES (@rn, @rt, @dept, @cap, @price)",
                new SqlParameter("@rn", txtRoomNo.Text.Trim()),
                new SqlParameter("@rt", ddlType.SelectedValue),
                new SqlParameter("@dept", int.Parse(ddlDept.SelectedValue)),
                new SqlParameter("@cap", int.Parse(txtCapacity.Text == "" ? "1" : txtCapacity.Text)),
                new SqlParameter("@price", decimal.Parse(txtPrice.Text == "" ? "0" : txtPrice.Text)));
            ShowMsg("Room added successfully!", true);
        }
        else
        {
            DBHelper.ExecuteNonQuery(
                @"UPDATE Rooms SET RoomNumber=@rn, RoomType=@rt, DepartmentID=@dept,
                  Capacity=@cap, PricePerDay=@price WHERE RoomID=@id",
                new SqlParameter("@rn", txtRoomNo.Text.Trim()),
                new SqlParameter("@rt", ddlType.SelectedValue),
                new SqlParameter("@dept", int.Parse(ddlDept.SelectedValue)),
                new SqlParameter("@cap", int.Parse(txtCapacity.Text == "" ? "1" : txtCapacity.Text)),
                new SqlParameter("@price", decimal.Parse(txtPrice.Text == "" ? "0" : txtPrice.Text)),
                new SqlParameter("@id", int.Parse(hfRoomID.Value)));
            ShowMsg("Room updated successfully!", true);
        }

        hfRoomID.Value = "";
        txtRoomNo.Text = ""; txtCapacity.Text = "1"; txtPrice.Text = "0";
        LoadRooms();
    }

    protected void gvRooms_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = int.Parse(e.CommandArgument.ToString());

        if (e.CommandName == "ToggleOccupy")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Rooms SET IsOccupied = CASE WHEN IsOccupied=1 THEN 0 ELSE 1 END WHERE RoomID=@id",
                new SqlParameter("@id", id));
            LoadRooms();
        }
        else if (e.CommandName == "ToggleActive")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Rooms SET IsActive = CASE WHEN IsActive=1 THEN 0 ELSE 1 END WHERE RoomID=@id",
                new SqlParameter("@id", id));
            LoadRooms();
        }
    }

    void ShowMsg(string msg, bool success)
    {
        lblMsg.Text = msg;
        lblMsg.CssClass = success ? "alert alert-success d-block" : "alert alert-danger d-block";
    }
}
