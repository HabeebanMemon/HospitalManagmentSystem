<%@ Page Title="Doctor Dashboard" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="DoctorDashboard.aspx.cs"
    Inherits="Doctor_DoctorDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Stat Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#148F77,#1ABC9C)">
                <div class="icon"><i class="fas fa-calendar-day"></i></div>
                <h6 class="text-white-50 mb-1">Today's Appointments</h6>
                <h2 class="fw-bold text-white"><asp:Literal ID="litToday" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#1A5276,#2980B9)">
                <div class="icon"><i class="fas fa-procedures"></i></div>
                <h6 class="text-white-50 mb-1">Total Patients</h6>
                <h2 class="fw-bold text-white"><asp:Literal ID="litTotal" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#884EA0,#A569BD)">
                <div class="icon"><i class="fas fa-prescription"></i></div>
                <h6 class="text-white-50 mb-1">Prescriptions Written</h6>
                <h2 class="fw-bold text-white"><asp:Literal ID="litRx" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#B7950B,#D4AC0D)">
                <div class="icon"><i class="fas fa-check-circle"></i></div>
                <h6 class="text-white-50 mb-1">Completed This Month</h6>
                <h2 class="fw-bold text-white"><asp:Literal ID="litCompleted" runat="server" Text="0"/></h2>
            </div>
        </div>
    </div>

    <!-- Today's Appointments -->
    <div class="card">
        <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
            <span>
                <i class="fas fa-calendar-check me-2"></i>
                Today's Appointments &mdash; <asp:Literal ID="litDate" runat="server"/>
            </span>
            <a href="MyAppointments.aspx" class="btn btn-sm btn-outline-light">All Appointments</a>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvToday" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    EmptyDataText="No appointments scheduled for today.">
                    <Columns>
                        <asp:BoundField DataField="TokenNumber"     HeaderText="Token"/>
                        <%-- ✅ FIXED - removed DataFormatString, time is now a string from SQL --%>
                        <asp:BoundField DataField="AppointmentTime" HeaderText="Time"/>
                        <asp:BoundField DataField="PatientName"     HeaderText="Patient"/>
                        <asp:BoundField DataField="Age"             HeaderText="Age"/>
                        <asp:BoundField DataField="BloodGroup"      HeaderText="Blood"/>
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
                                <a href='AddPrescription.aspx?apptid=<%# Eval("AppointmentID") %>'
                                   class="btn btn-sm btn-outline-success">
                                    <i class="fas fa-prescription me-1"></i>Prescribe
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>