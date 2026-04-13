<%@ Page Title="My Dashboard" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="PatientDashboard.aspx.cs"
    Inherits="Patient_PatientDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-4">

    <!-- Welcome -->
    <div class="alert alert-primary d-flex align-items-center mb-4">
        <i class="fas fa-user-circle me-3" style="font-size:2rem;"></i>
        <div>
            <h5 class="mb-0 fw-bold">Welcome, <asp:Literal ID="litPatientName" runat="server"/>!</h5>
            <small>Here is your health summary at a glance.</small>
        </div>
    </div>

    <!-- Quick Stats -->
    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#1A5276,#2980B9)">
                <div class="icon"><i class="fas fa-calendar-check"></i></div>
                <h6 class="text-white-50 mb-1">Upcoming Appointments</h6>
                <h2 class="fw-bold text-white mb-0"><asp:Literal ID="litApptCount" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#148F77,#1ABC9C)">
                <div class="icon"><i class="fas fa-prescription"></i></div>
                <h6 class="text-white-50 mb-1">My Prescriptions</h6>
                <h2 class="fw-bold text-white mb-0"><asp:Literal ID="litRxCount" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#922B21,#E74C3C)">
                <div class="icon"><i class="fas fa-file-invoice-dollar"></i></div>
                <h6 class="text-white-50 mb-1">Pending Bills</h6>
                <h2 class="fw-bold text-white mb-0"><asp:Literal ID="litBillCount" runat="server" Text="0"/></h2>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="row g-3 mb-4">
        <div class="col-md-3">
            <a href="BookAppointment.aspx" class="btn btn-primary w-100 py-3">
                <i class="fas fa-calendar-plus d-block mb-1" style="font-size:1.5rem;"></i>
                Book Appointment
            </a>
        </div>
        <div class="col-md-3">
            <a href="MyAppointments.aspx" class="btn btn-outline-primary w-100 py-3">
                <i class="fas fa-calendar-alt d-block mb-1" style="font-size:1.5rem;"></i>
                My Appointments
            </a>
        </div>
        <div class="col-md-3">
            <a href="Prescriptions.aspx" class="btn btn-outline-success w-100 py-3">
                <i class="fas fa-prescription-bottle d-block mb-1" style="font-size:1.5rem;"></i>
                My Prescriptions
            </a>
        </div>
        <div class="col-md-3">
            <a href="BillingHistory.aspx" class="btn btn-outline-warning w-100 py-3">
                <i class="fas fa-receipt d-block mb-1" style="font-size:1.5rem;"></i>
                Billing History
            </a>
        </div>
    </div>

    <!-- Upcoming Appointments -->
    <div class="card">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <span><i class="fas fa-calendar-check me-2"></i>Upcoming Appointments</span>
            <a href="BookAppointment.aspx" class="btn btn-sm btn-warning text-dark fw-bold">
                <i class="fas fa-plus me-1"></i>Book New
            </a>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvUpcoming" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    EmptyDataText="No upcoming appointments. Book one now!">
                    <Columns>
                        <asp:BoundField DataField="AppointmentDate" HeaderText="Date"    DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="AppointmentTime" HeaderText="Time"    DataFormatString="{0:hh\:mm tt}"/>
                        <asp:BoundField DataField="TokenNumber"     HeaderText="Token"/>
                        <asp:BoundField DataField="DoctorName"      HeaderText="Doctor"/>
                        <asp:BoundField DataField="DeptName"        HeaderText="Department"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge bg-<%# (string)Eval("Status") == "Confirmed" ? "success" : "warning" %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</div>
</asp:Content>
