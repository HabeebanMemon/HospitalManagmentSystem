<%@ Page Title="Patient Registration" Language="C#"
   MasterPageFile="~/Site.Master"
   AutoEventWireup="true" CodeFile="PatientRegister.aspx.cs"
   Inherits="Account_PatientRegister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-5">
  <div class="row justify-content-center">
    <div class="col-md-8">
      <div class="card shadow-lg border-0">
        <div class="card-header bg-primary text-white py-3">
          <h5 class="mb-0"><i class="fas fa-user-plus me-2"></i>Patient Registration</h5>
        </div>
        <div class="card-body p-4">
          <asp:Label ID="lblMsg" runat="server" CssClass="alert alert-danger d-none" EnableViewState="false"/>
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label">First Name *</label>
              <asp:TextBox ID="txtFName" runat="server" CssClass="form-control" placeholder="First Name"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">Last Name *</label>
              <asp:TextBox ID="txtLName" runat="server" CssClass="form-control" placeholder="Last Name"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">CNIC * (e.g. 42101-1234567-1)</label>
              <asp:TextBox ID="txtCNIC" runat="server" CssClass="form-control"
                placeholder="XXXXX-XXXXXXX-X" MaxLength="15"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">Date of Birth *</label>
              <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"/>
            </div>
            <div class="col-md-4">
              <label class="form-label">Gender *</label>
              <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
                <asp:ListItem Value="">-- Select --</asp:ListItem>
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
                <asp:ListItem>Other</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="col-md-4">
              <label class="form-label">Blood Group</label>
              <asp:DropDownList ID="ddlBlood" runat="server" CssClass="form-select">
                <asp:ListItem Value="">-- Select --</asp:ListItem>
                <asp:ListItem>A+</asp:ListItem><asp:ListItem>A-</asp:ListItem>
                <asp:ListItem>B+</asp:ListItem><asp:ListItem>B-</asp:ListItem>
                <asp:ListItem>AB+</asp:ListItem><asp:ListItem>AB-</asp:ListItem>
                <asp:ListItem>O+</asp:ListItem><asp:ListItem>O-</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="col-md-4">
              <label class="form-label">Phone Number *</label>
              <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"
                placeholder="03XX-XXXXXXX"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">Emergency Contact</label>
              <asp:TextBox ID="txtEmergPhone" runat="server" CssClass="form-control"
                placeholder="03XX-XXXXXXX"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">Email Address *</label>
              <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                TextMode="Email" placeholder="you@example.com"/>
            </div>
            <div class="col-12">
              <label class="form-label">Address *</label>
              <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"
                TextMode="MultiLine" Rows="2" placeholder="Full postal address"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">City</label>
              <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">Province</label>
              <asp:DropDownList ID="ddlProvince" runat="server" CssClass="form-select">
                <asp:ListItem Value="">-- Select --</asp:ListItem>
                <asp:ListItem>Sindh</asp:ListItem>
                <asp:ListItem>Punjab</asp:ListItem>
                <asp:ListItem>KPK</asp:ListItem>
                <asp:ListItem>Balochistan</asp:ListItem>
                <asp:ListItem>AJK</asp:ListItem>
                <asp:ListItem>Gilgit-Baltistan</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="col-md-6">
              <label class="form-label">Username *</label>
              <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"
                placeholder="Unique username"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">Password *</label>
              <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                TextMode="Password" placeholder="Min 6 characters"/>
            </div>
            <div class="col-md-6">
              <label class="form-label">Security Question</label>
              <asp:DropDownList ID="ddlSecQ" runat="server" CssClass="form-select">
                <asp:ListItem>What is your mother's maiden name?</asp:ListItem>
                <asp:ListItem>What was your first school name?</asp:ListItem>
                <asp:ListItem>What is your pet's name?</asp:ListItem>
                <asp:ListItem>What city were you born in?</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="col-md-6">
              <label class="form-label">Security Answer</label>
              <asp:TextBox ID="txtSecAnswer" runat="server" CssClass="form-control"/>
            </div>
          </div>
          <div class="d-grid mt-4">
            <asp:Button ID="btnRegister" runat="server" Text="Create Account"
              CssClass="btn btn-primary btn-lg" OnClick="btnRegister_Click"/>
          </div>
          <p class="text-center mt-3">Already have an account?
            <a href="PatientLogin.aspx">Login here</a></p>
        </div>
      </div>
    </div>
  </div>
</div>
</asp:Content>
