<%@ Page Title="System Settings" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="SystemSettings.aspx.cs"
    Inherits="Admin_SystemSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-cog me-2"></i>Hospital System Settings
        </div>
        <div class="card-body">

            <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-4" EnableViewState="false"/>

            <div class="row g-4">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Hospital Name</label>
                    <asp:TextBox ID="txtHospitalName" runat="server" CssClass="form-control"/>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Hospital Phone</label>
                    <asp:TextBox ID="txtHospitalPhone" runat="server" CssClass="form-control"/>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Hospital Email</label>
                    <asp:TextBox ID="txtHospitalEmail" runat="server" CssClass="form-control" TextMode="Email"/>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Appointment Fee (Rs.)</label>
                    <asp:TextBox ID="txtAppointmentFee" runat="server" CssClass="form-control"/>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Working Hours</label>
                    <asp:TextBox ID="txtWorkingHours" runat="server" CssClass="form-control" placeholder="e.g. 8:00 AM - 10:00 PM"/>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Max Appointments Per Day</label>
                    <asp:TextBox ID="txtMaxAppointments" runat="server" CssClass="form-control"/>
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold">Hospital Address</label>
                    <asp:TextBox ID="txtHospitalAddress" runat="server" CssClass="form-control"
                        TextMode="MultiLine" Rows="2"/>
                </div>
                <div class="col-12">
                    <asp:Button ID="btnSave" runat="server" Text="Save Settings"
                        CssClass="btn btn-primary btn-lg" OnClick="btnSave_Click"/>
                </div>
            </div>

        </div>
    </div>

</asp:Content>
