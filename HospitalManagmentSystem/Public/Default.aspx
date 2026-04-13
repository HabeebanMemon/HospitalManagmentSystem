<%@ Page Title="Welcome" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="Default.aspx.cs"
    Inherits="Public_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- HERO -->
    <div class="hero-section">
        <div class="container text-center">
            <h1 class="display-4 fw-bold mb-3">Your Health, Our Priority</h1>
            <p class="lead mb-4">Expert medical care with compassion and commitment.</p>
            <a href="~/Account/PatientLogin.aspx" runat="server" class="btn btn-warning btn-lg me-3 text-dark fw-bold">
                <i class="fas fa-calendar-check me-2"></i>Book Appointment
            </a>
            <a href="~/Account/PatientRegister.aspx" runat="server" class="btn btn-outline-light btn-lg">
                <i class="fas fa-user-plus me-2"></i>Register Now
            </a>
        </div>
    </div>

    <!-- STATS -->
    <div class="bg-white py-4 shadow-sm">
        <div class="container">
            <div class="row text-center">
                <div class="col-md-3">
                    <h3 class="fw-bold text-primary"><asp:Literal ID="litDocCount" runat="server" Text="0"/><span>+</span></h3>
                    <p class="text-muted mb-0">Expert Doctors</p>
                </div>
                <div class="col-md-3">
                    <h3 class="fw-bold text-success"><asp:Literal ID="litPatCount" runat="server" Text="0"/><span>+</span></h3>
                    <p class="text-muted mb-0">Patients Served</p>
                </div>
                <div class="col-md-3">
                    <h3 class="fw-bold text-warning">10+</h3>
                    <p class="text-muted mb-0">Departments</p>
                </div>
                <div class="col-md-3">
                    <h3 class="fw-bold text-danger">24/7</h3>
                    <p class="text-muted mb-0">Emergency Care</p>
                </div>
            </div>
        </div>
    </div>

    <!-- FEATURED DOCTORS -->
    <div class="container py-5">
        <h2 class="text-center fw-bold text-primary mb-4">Our Specialists</h2>
        <div class="row g-4">
            <asp:Repeater ID="rptDoctors" runat="server">
                <ItemTemplate>
                    <div class="col-md-4">
                        <div class="card text-center shadow-sm border-0 h-100">
                            <div class="card-body p-4">
                                <div class="rounded-circle bg-primary text-white d-inline-flex align-items-center justify-content-center mb-3" style="width:80px;height:80px;font-size:2rem">
                                    <i class="fas fa-user-md"></i>
                                </div>
                                <h5 class="fw-bold">Dr. <%# Eval("FirstName") %> <%# Eval("LastName") %></h5>
                                <p class="text-primary mb-1"><%# Eval("Specialization") %></p>
                                <p class="text-muted small"><%# Eval("DeptName") %></p>
                                <p class="fw-semibold text-success">Rs. <%# Eval("ConsultationFee") %></p>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div class="text-center mt-4">
            <a href="~/Public/DoctorsList.aspx" runat="server" class="btn btn-primary btn-lg">
                <i class="fas fa-user-md me-2"></i>View All Doctors
            </a>
        </div>
    </div>

</asp:Content>
