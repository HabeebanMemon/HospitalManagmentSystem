<%@ Page Title="Change Password" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs"
    Inherits="Patient_ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-lg border-0">
                <div class="card-header bg-warning text-dark py-3">
                    <h5 class="mb-0"><i class="fas fa-key me-2"></i>Change Password</h5>
                </div>
                <div class="card-body p-4">

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="alert d-none mb-3" EnableViewState="false"/>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Current Password</label>
                        <asp:TextBox ID="txtOldPwd" runat="server"
                            CssClass="form-control" TextMode="Password"
                            placeholder="Enter current password"/>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">New Password</label>
                        <asp:TextBox ID="txtNewPwd" runat="server"
                            CssClass="form-control" TextMode="Password"
                            placeholder="Min 6 characters"/>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Confirm New Password</label>
                        <asp:TextBox ID="txtConfirm" runat="server"
                            CssClass="form-control" TextMode="Password"
                            placeholder="Re-enter new password"/>
                    </div>

                    <div class="d-grid">
                        <asp:Button ID="btnChange" runat="server"
                            Text="Change Password"
                            CssClass="btn btn-warning btn-lg"
                            OnClick="btnChange_Click"/>
                    </div>

                    <div class="text-center mt-3">
                        <a href="PatientDashboard.aspx" class="text-decoration-none small">
                            <i class="fas fa-arrow-left me-1"></i>Back to Dashboard
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>
</asp:Content>
