<%@ Page Title="My Appointments" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="MyAppointments.aspx.cs"
    Inherits="Doctor_MyAppointments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:HiddenField ID="hfApptID" runat="server"/>

    <!-- Filter -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-filter me-2"></i>Filter Appointments
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Date</label>
                    <asp:TextBox ID="txtFilterDate" runat="server" CssClass="form-control" TextMode="Date"/>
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

    <!-- Update Status Panel -->
    <div class="card mb-4">
        <div class="card-header bg-warning text-dark">
            <i class="fas fa-edit me-2"></i>Update Appointment Status
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">New Status</label>
                    <asp:DropDownList ID="ddlNewStatus" runat="server" CssClass="form-select">
                        <asp:ListItem>Confirmed</asp:ListItem>
                        <asp:ListItem>Completed</asp:ListItem>
                        <asp:ListItem>Cancelled</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-5">
                    <label class="form-label fw-semibold">Notes</label>
                    <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" placeholder="Optional notes..."/>
                </div>
                <div class="col-md-3">
                    <asp:Button ID="btnUpdateStatus" runat="server" Text="Update Status"
                        CssClass="btn btn-warning w-100" OnClick="btnUpdateStatus_Click"/>
                </div>
            </div>
            <small class="text-muted mt-2 d-block">
                <i class="fas fa-info-circle me-1"></i>
                Click a row's <strong>Select</strong> button to choose an appointment, then update its status above.
            </small>
        </div>
    </div>

    <!-- Appointments Grid -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-calendar-check me-2"></i>All My Appointments
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvAppointments" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    EmptyDataText="No appointments found."
                    OnRowCommand="gvAppointments_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="AppointmentDate" HeaderText="Date"    DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="AppointmentTime" HeaderText="Time"    DataFormatString="{0:hh\:mm tt}"/>
                        <asp:BoundField DataField="TokenNumber"     HeaderText="Token"/>
                        <asp:BoundField DataField="PatientName"     HeaderText="Patient"/>
                        <asp:BoundField DataField="Age"             HeaderText="Age"/>
                        <asp:BoundField DataField="BloodGroup"      HeaderText="Blood"/>
                        <asp:BoundField DataField="Phone"           HeaderText="Phone"/>
                        <asp:BoundField DataField="Reason"          HeaderText="Reason"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge bg-<%# GetBadge(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="SelectAppt"
                                    CommandArgument='<%# Eval("AppointmentID") %>'
                                    CssClass="btn btn-sm btn-outline-primary me-1">
                                    <i class="fas fa-check-square"></i> Select
                                </asp:LinkButton>
                                <a href='AddPrescription.aspx?apptid=<%# Eval("AppointmentID") %>'
                                   class="btn btn-sm btn-outline-success">
                                    <i class="fas fa-prescription"></i>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
