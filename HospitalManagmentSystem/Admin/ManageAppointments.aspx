<%@ Page Title="Manage Appointments" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="ManageAppointments.aspx.cs"
    Inherits="Admin_ManageAppointments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Filter Card -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-filter me-2"></i>Filter Appointments
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Date</label>
                    <asp:TextBox ID="txtDate" runat="server" CssClass="form-control" TextMode="Date"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Doctor</label>
                    <asp:DropDownList ID="ddlDoctorFilter" runat="server" CssClass="form-select"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">All Status</asp:ListItem>
                        <asp:ListItem>Pending</asp:ListItem>
                        <asp:ListItem>Confirmed</asp:ListItem>
                        <asp:ListItem>Completed</asp:ListItem>
                        <asp:ListItem>Cancelled</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-3">
                    <asp:Button ID="btnFilter" runat="server" Text="Search"
                        CssClass="btn btn-primary w-100" OnClick="btnFilter_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Appointments Grid -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-calendar-check me-2"></i>All Appointments
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvAppts" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No appointments found."
                    GridLines="None"
                    OnRowCommand="gvAppts_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="AppointmentDate" HeaderText="Date"
                            DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="AppointmentTime" HeaderText="Time"
                            DataFormatString="{0:hh\\:mm tt}"/>
                        <asp:BoundField DataField="TokenNumber"   HeaderText="Token"/>
                        <asp:BoundField DataField="PatientName"   HeaderText="Patient"/>
                        <asp:BoundField DataField="PatientPhone"  HeaderText="Phone"/>
                        <asp:BoundField DataField="DoctorName"    HeaderText="Doctor"/>
                        <asp:BoundField DataField="DeptName"      HeaderText="Department"/>
                        <asp:BoundField DataField="Reason"        HeaderText="Reason"/>
                        <asp:BoundField DataField="Status"        HeaderText="Status"/>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="Confirm"
                                    CommandArgument='<%# Eval("AppointmentID") %>'
                                    CssClass="btn btn-sm btn-success me-1"
                                    OnClientClick="return confirm('Confirm this appointment?');">
                                    <i class="fas fa-check"></i>
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="Cancel"
                                    CommandArgument='<%# Eval("AppointmentID") %>'
                                    CssClass="btn btn-sm btn-danger"
                                    OnClientClick="return confirm('Cancel this appointment?');">
                                    <i class="fas fa-times"></i>
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
