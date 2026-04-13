<%@ Page Title="Admin Dashboard" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs"
    Inherits="Admin_AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Stat Cards Row -->
    <div class="row g-4 mb-4">

        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#1A5276,#2980B9)">
                <div class="icon"><i class="fas fa-procedures"></i></div>
                <h6 class="text-white-50 mb-1">Total Patients</h6>
                <h2 class="fw-bold text-white mb-0">
                    <asp:Literal ID="litPatients" runat="server" Text="0"/>
                </h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#148F77,#1ABC9C)">
                <div class="icon"><i class="fas fa-user-md"></i></div>
                <h6 class="text-white-50 mb-1">Total Doctors</h6>
                <h2 class="fw-bold text-white mb-0">
                    <asp:Literal ID="litDoctors" runat="server" Text="0"/>
                </h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#884EA0,#A569BD)">
                <div class="icon"><i class="fas fa-calendar-check"></i></div>
                <h6 class="text-white-50 mb-1">Today's Appointments</h6>
                <h2 class="fw-bold text-white mb-0">
                    <asp:Literal ID="litAppts" runat="server" Text="0"/>
                </h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card" style="background:linear-gradient(135deg,#B7950B,#D4AC0D)">
                <div class="icon"><i class="fas fa-rupee-sign"></i></div>
                <h6 class="text-white-50 mb-1">Monthly Revenue</h6>
                <h2 class="fw-bold text-white mb-0">Rs.
                    <asp:Literal ID="litRevenue" runat="server" Text="0"/>
                </h2>
            </div>
        </div>

    </div>

    <!-- Recent Appointments Table -->
    <div class="card">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <span><i class="fas fa-list me-2"></i>Recent Appointments</span>
            <a href="ManageAppointments.aspx" class="btn btn-sm btn-outline-light">View All</a>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvRecentAppts" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No appointments found."
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="AppointmentDate" HeaderText="Date"
                            DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="PatientName" HeaderText="Patient"/>
                        <asp:BoundField DataField="DoctorName"  HeaderText="Doctor"/>
                        <asp:BoundField DataField="DeptName"    HeaderText="Department"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge bg-<%# GetBadgeColor(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
