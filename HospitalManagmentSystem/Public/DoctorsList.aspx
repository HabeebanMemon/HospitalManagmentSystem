<%@ Page Title="Our Doctors" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="DoctorsList.aspx.cs"
    Inherits="Public_DoctorsList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container py-5">
    <h2 class="text-center fw-bold text-primary mb-2">Our Medical Specialists</h2>
    <p class="text-center text-muted mb-4">Find the right doctor and book an appointment online</p>

    <div class="row g-2 mb-4 justify-content-center">
        <div class="col-md-4">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-lg"
                placeholder="Search by name or specialization..."/>
        </div>
        <div class="col-md-3">
            <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select form-select-lg"
                AutoPostBack="true" OnSelectedIndexChanged="ddlDept_Changed"/>
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnSearch" runat="server" Text="Search"
                CssClass="btn btn-primary btn-lg w-100" OnClick="btnSearch_Click"/>
        </div>
    </div>

    <div class="row g-4">
        <asp:Repeater ID="rptDoctors" runat="server">
            <ItemTemplate>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100" style="border-radius:12px;overflow:hidden;">
                        <div class="card-body text-center p-4">
                            <div class="rounded-circle d-inline-flex align-items-center justify-content-center mb-3"
                                 style="width:90px;height:90px;background:#D6EAF8;font-size:2.2rem;color:#1A5276;">
                                <i class="fas fa-user-md"></i>
                            </div>
                            <h5 class="fw-bold mb-1">Dr. <%# Eval("FirstName") %> <%# Eval("LastName") %></h5>
                            <p class="text-primary fw-semibold mb-1"><%# Eval("Specialization") %></p>
                            <p class="text-muted small mb-1"><%# Eval("DeptName") %></p>
                            <p class="mb-2">
                                <span class="badge bg-light text-dark border"><%# Eval("Qualification") %></span>
                            </p>
                            <p class="text-success fw-semibold mb-3">
                                <i class="fas fa-rupee-sign me-1"></i><%# Eval("ConsultationFee") %> / Visit
                            </p>
                            <a href="~/Account/PatientLogin.aspx" runat="server"
                               class="btn btn-primary btn-sm w-100">
                                <i class="fas fa-calendar-check me-1"></i>Book Appointment
                            </a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</div>
</asp:Content>
