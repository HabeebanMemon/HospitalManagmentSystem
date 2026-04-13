<%@ Page Title="My Profile" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="DoctorProfile.aspx.cs"
    Inherits="Doctor_DoctorProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-4" EnableViewState="false"/>

    <div class="row g-4">

        <!-- Profile Info -->
        <div class="col-md-8">
            <div class="card">
                <div class="card-header bg-primary text-white">
                    <i class="fas fa-id-card me-2"></i>Profile Information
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
                            <label class="form-label fw-semibold">Qualification</label>
                            <asp:TextBox ID="txtQualification" runat="server" CssClass="form-control"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Specialization</label>
                            <asp:TextBox ID="txtSpecialization" runat="server" CssClass="form-control"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-muted">Consultation Fee</label>
                            <p class="form-control-plaintext fw-bold">Rs. <asp:Literal ID="litFee" runat="server"/></p>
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

        <!-- Right Panel -->
        <div class="col-md-4">
            <!-- Joining Info -->
            <div class="card mb-4">
                <div class="card-header bg-success text-white">
                    <i class="fas fa-calendar me-2"></i>Joining Date
                </div>
                <div class="card-body text-center">
                    <h5 class="fw-bold text-success"><asp:Literal ID="litJoinDate" runat="server"/></h5>
                </div>
            </div>

            <!-- Change Password -->
            <div class="card">
                <div class="card-header bg-warning text-dark">
                    <i class="fas fa-key me-2"></i>Change Password
                </div>
                <div class="card-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Old Password</label>
                        <asp:TextBox ID="txtOldPwd" runat="server" CssClass="form-control" TextMode="Password"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">New Password</label>
                        <asp:TextBox ID="txtNewPwd" runat="server" CssClass="form-control" TextMode="Password" placeholder="Min 6 characters"/>
                    </div>
                    <asp:Button ID="btnChangePwd" runat="server" Text="Change Password"
                        CssClass="btn btn-warning w-100" OnClick="btnChangePwd_Click"/>
                </div>
            </div>
        </div>

    </div>

</asp:Content>
