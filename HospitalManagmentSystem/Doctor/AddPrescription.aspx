<%@ Page Title="Add Prescription" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="AddPrescription.aspx.cs"
    Inherits="Doctor_AddPrescription" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Patient Info Card -->
    <div class="card mb-4">
        <div class="card-header bg-info text-white">
            <i class="fas fa-user me-2"></i>Patient Information
        </div>
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label text-muted">Patient Name</label>
                    <p class="fw-bold fs-5"><asp:Literal ID="litPatient" runat="server"/></p>
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted">Age / Gender</label>
                    <p class="fw-bold"><asp:Literal ID="litAge" runat="server"/></p>
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted">Blood Group</label>
                    <p class="fw-bold"><asp:Literal ID="litBlood" runat="server"/></p>
                </div>
            </div>
        </div>
    </div>

    <asp:HiddenField ID="hfPatientID" runat="server"/>
    <asp:HiddenField ID="hfApptID"    runat="server"/>

    <!-- Prescription Form -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-prescription me-2"></i>Write Prescription
        </div>
        <div class="card-body">

            <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-3" EnableViewState="false"/>

            <div class="mb-3">
                <label class="form-label fw-semibold">Diagnosis *</label>
                <asp:TextBox ID="txtDiagnosis" runat="server" CssClass="form-control"
                    TextMode="MultiLine" Rows="3" placeholder="Enter diagnosis..."/>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Medicines *</label>
                <asp:TextBox ID="txtMedicines" runat="server" CssClass="form-control"
                    TextMode="MultiLine" Rows="4"
                    placeholder="e.g. Paracetamol 500mg - 1 tablet 3x daily for 5 days&#10;Amoxicillin 250mg - 1 capsule 2x daily"/>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Instructions / Advice</label>
                <asp:TextBox ID="txtInstructions" runat="server" CssClass="form-control"
                    TextMode="MultiLine" Rows="3"
                    placeholder="Rest, diet advice, precautions..."/>
            </div>

            <div class="mb-4">
                <label class="form-label fw-semibold">Follow-Up Date</label>
                <asp:TextBox ID="txtFollowUp" runat="server" CssClass="form-control" TextMode="Date"/>
            </div>

            <div class="d-flex gap-2">
                <asp:Button ID="btnSavePrescription" runat="server"
                    Text="Save Prescription"
                    CssClass="btn btn-primary btn-lg"
                    OnClick="btnSavePrescription_Click"/>
                <a href="DoctorDashboard.aspx" class="btn btn-secondary btn-lg">Cancel</a>
            </div>

        </div>
    </div>

</asp:Content>
