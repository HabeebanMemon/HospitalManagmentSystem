<%@ Page Title="Patient Login" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="PatientLogin.aspx.cs" Inherits="Account_PatientLogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card shadow-lg border-0">
                    <div class="card-header bg-primary text-white text-center py-4">
                        <h4 class="mb-0"><i class="fas fa-user me-2"></i>Patient Login</h4>
                    </div>
                    <div class="card-body p-4">
                        <asp:Label ID="lblMsg" runat="server" CssClass="text-danger d-block mb-3"/>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Username or Email</label>
                            <asp:TextBox ID="txtUsername" runat="server"
                                CssClass="form-control" placeholder="Enter username or email"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Password</label>
                            <asp:TextBox ID="txtPassword" runat="server"
                                CssClass="form-control" TextMode="Password" placeholder="Enter password"/>
                        </div>

                        <div class="d-grid">
                            <asp:Button ID="btnLogin" runat="server" Text="Login"
                                CssClass="btn btn-primary btn-lg" OnClick="btnLogin_Click"/>
                        </div>

                        <div class="text-center mt-3">
                            <a href="ForgotPassword.aspx" class="text-decoration-none">Forgot Password?</a>
                            &nbsp;|&nbsp;
                            <a href="PatientRegister.aspx" class="text-decoration-none">Register Now</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
