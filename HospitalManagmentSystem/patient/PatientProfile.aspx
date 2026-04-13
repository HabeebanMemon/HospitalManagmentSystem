<%@ Page Title="My Profile" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="PatientProfile.aspx.cs"
    Inherits="Patient_PatientProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-4">
    <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-4" EnableViewState="false"/>
    <div class="row g-4">
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <i class="fas fa-user-edit me-2"></i>My Profile
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">First Name</label>
                            <asp:TextBox ID="txtFName" runat="server" CssClass="form-control"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Last Name</label>
                            <asp:TextBox ID="txtLName" runat="server" CssClass="form-control"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-muted">CNIC (read-only)</label>
                            <p class="form-control-plaintext fw-bold"><asp:Literal ID="litCNIC" runat="server"/></p>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-muted">Email (read-only)</label>
                            <p class="form-control-plaintext fw-bold"><asp:Literal ID="litEmail" runat="server"/></p>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Phone</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Emergency Phone</label>
                            <asp:TextBox ID="txtEmPhone" runat="server" CssClass="form-control"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">City</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"/>
                        </div>
                        <div class="col-12">
                            <label class="form-label fw-semibold">Address</label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"/>
                        </div>
                        <div class="col-12">
                            <asp:Button ID="btnUpdate" runat="server" Text="Update Profile"
                                CssClass="btn btn-primary" OnClick="btnUpdate_Click"/>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-info text-white">
                    <i class="fas fa-id-card me-2"></i>Account Info
                </div>
                <div class="card-body">
                    <p><strong>Gender:</strong> <asp:Literal ID="litGender" runat="server"/></p>
                    <p><strong>Blood Group:</strong> <asp:Literal ID="litBlood" runat="server"/></p>
                    <p><strong>Date of Birth:</strong> <asp:Literal ID="litDOB" runat="server"/></p>
                    <p><strong>Registered:</strong> <asp:Literal ID="litJoined" runat="server"/></p>
                </div>
            </div>
        </div>
    </div>
</div>
</asp:Content>
