<%@ Page Title="My Appointments" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="MyAppointments.aspx.cs"
    Inherits="Patient_MyAppointments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-4">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <span><i class="fas fa-calendar-alt me-2"></i>My Appointments</span>
            <a href="BookAppointment.aspx" class="btn btn-sm btn-warning text-dark fw-bold">
                <i class="fas fa-plus me-1"></i>Book New
            </a>
        </div>
        <div class="card-body">
            <div class="row g-2 mb-3">
                <div class="col-md-3">
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">All Status</asp:ListItem>
                        <asp:ListItem>Pending</asp:ListItem>
                        <asp:ListItem>Confirmed</asp:ListItem>
                        <asp:ListItem>Completed</asp:ListItem>
                        <asp:ListItem>Cancelled</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-3">
                    <asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" TextMode="Date"/>
                </div>
                <div class="col-md-3">
                    <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" TextMode="Date"/>
                </div>
                <div class="col-md-3">
                    <asp:Button ID="btnFilter" runat="server" Text="Filter"
                        CssClass="btn btn-primary w-100" OnClick="btnFilter_Click"/>
                </div>
            </div>
            <div class="table-responsive">
                <asp:GridView ID="gvAppts" runat="server"
                    CssClass="table table-hover align-middle"
                    AutoGenerateColumns="false" GridLines="None"
                    OnRowCommand="gvAppts_RowCommand"
                    EmptyDataText="No appointments found.">
                    <Columns>
                        <asp:BoundField DataField="AppointmentDate" HeaderText="Date"       DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="AppointmentTime" HeaderText="Time"       DataFormatString="{0:hh\:mm tt}"/>
                        <asp:BoundField DataField="TokenNumber"     HeaderText="Token"/>
                        <asp:BoundField DataField="DoctorName"      HeaderText="Doctor"/>
                        <asp:BoundField DataField="DeptName"        HeaderText="Department"/>
                        <asp:BoundField DataField="Reason"          HeaderText="Reason"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge bg-<%# GetBadge(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="Cancel"
                                    CommandArgument='<%# Eval("AppointmentID") %>'
                                    CssClass="btn btn-sm btn-outline-danger"
                                    Visible='<%# Eval("Status").ToString() == "Pending" %>'
                                    OnClientClick="return confirm('Cancel this appointment?');">
                                    Cancel
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</div>
</asp:Content>
