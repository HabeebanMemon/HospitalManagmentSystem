<%@ Page Title="My Schedule" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="MySchedule.aspx.cs"
    Inherits="Doctor_MySchedule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-4" EnableViewState="false"/>

    <!-- Add Slot Form -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-clock me-2"></i>Add / Update Schedule Slot
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Day of Week</label>
                    <asp:DropDownList ID="ddlDay" runat="server" CssClass="form-select">
                        <asp:ListItem>Monday</asp:ListItem>
                        <asp:ListItem>Tuesday</asp:ListItem>
                        <asp:ListItem>Wednesday</asp:ListItem>
                        <asp:ListItem>Thursday</asp:ListItem>
                        <asp:ListItem>Friday</asp:ListItem>
                        <asp:ListItem>Saturday</asp:ListItem>
                        <asp:ListItem>Sunday</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Start Time</label>
                    <asp:TextBox ID="txtStart" runat="server" CssClass="form-control"
                        TextMode="Time" placeholder="08:00"/>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">End Time</label>
                    <asp:TextBox ID="txtEnd" runat="server" CssClass="form-control"
                        TextMode="Time" placeholder="14:00"/>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Max Patients</label>
                    <asp:TextBox ID="txtMax" runat="server" CssClass="form-control" Text="20"/>
                </div>
                <div class="col-md-3">
                    <asp:Button ID="btnAddSlot" runat="server" Text="Save Slot"
                        CssClass="btn btn-primary w-100" OnClick="btnAddSlot_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Schedule Grid -->
    <div class="card">
        <div class="card-header bg-success text-white">
            <i class="fas fa-calendar-week me-2"></i>My Weekly Schedule
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvSchedule" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    EmptyDataText="No schedule slots added yet."
                    OnRowCommand="gvSchedule_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="DayOfWeek"  HeaderText="Day"/>
                        <asp:BoundField DataField="StartTime"  HeaderText="Start Time"/>
                        <asp:BoundField DataField="EndTime"    HeaderText="End Time"/>
                        <asp:BoundField DataField="MaxPatients" HeaderText="Max Patients"/>
                        <asp:TemplateField HeaderText="Available">
                            <ItemTemplate>
                                <span class='badge <%# (bool)Eval("IsAvailable") ? "bg-success" : "bg-danger" %>'>
                                    <%# (bool)Eval("IsAvailable") ? "Yes" : "No" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="ToggleAvail"
                                    CommandArgument='<%# Eval("ScheduleID") %>'
                                    CssClass="btn btn-sm btn-warning me-1"
                                    OnClientClick="return confirm('Toggle availability?');">
                                    <i class="fas fa-toggle-on"></i>
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="DelSlot"
                                    CommandArgument='<%# Eval("ScheduleID") %>'
                                    CssClass="btn btn-sm btn-danger"
                                    OnClientClick="return confirm('Delete this slot?');">
                                    <i class="fas fa-trash"></i>
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
