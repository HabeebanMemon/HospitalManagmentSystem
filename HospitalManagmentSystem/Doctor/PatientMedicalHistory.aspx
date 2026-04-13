<%@ Page Title="Patient Medical History" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="PatientMedicalHistory.aspx.cs"
    Inherits="Doctor_PatientMedicalHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Patient Info Card -->
    <div class="card mb-4">
        <div class="card-header bg-info text-white d-flex justify-content-between align-items-center">
            <span><i class="fas fa-user me-2"></i>Patient Information</span>
            <a href="PatientRecords.aspx" class="btn btn-sm btn-outline-light">
                <i class="fas fa-arrow-left me-1"></i>Back
            </a>
        </div>
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label text-muted">Full Name</label>
                    <p class="fw-bold fs-5"><asp:Literal ID="litName" runat="server"/></p>
                </div>
                <div class="col-md-3">
                    <label class="form-label text-muted">CNIC</label>
                    <p class="fw-bold"><asp:Literal ID="litCNIC" runat="server"/></p>
                </div>
                <div class="col-md-2">
                    <label class="form-label text-muted">Age / Gender</label>
                    <p class="fw-bold"><asp:Literal ID="litAge" runat="server"/></p>
                </div>
                <div class="col-md-2">
                    <label class="form-label text-muted">Blood Group</label>
                    <p class="fw-bold text-danger"><asp:Literal ID="litBlood" runat="server"/></p>
                </div>
                <div class="col-md-2">
                    <label class="form-label text-muted">Phone</label>
                    <p class="fw-bold"><asp:Literal ID="litPhone" runat="server"/></p>
                </div>
                <div class="col-12">
                    <label class="form-label text-muted">Address</label>
                    <p class="fw-bold"><asp:Literal ID="litAddress" runat="server"/></p>
                </div>
            </div>
        </div>
    </div>

    <!-- Medical History Grid -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-history me-2"></i>Appointment & Prescription History
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvHistory" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    EmptyDataText="No history found for this patient.">
                    <Columns>
                        <asp:BoundField DataField="AppointmentDate"  HeaderText="Visit Date"    DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="Status"           HeaderText="Status"/>
                        <asp:BoundField DataField="Reason"           HeaderText="Reason"/>
                        <asp:BoundField DataField="Notes"            HeaderText="Notes"/>
                        <asp:BoundField DataField="Diagnosis"        HeaderText="Diagnosis"/>
                        <asp:BoundField DataField="Medicines"        HeaderText="Medicines"/>
                        <asp:BoundField DataField="Instructions"     HeaderText="Instructions"/>
                        <asp:BoundField DataField="FollowUpDate"     HeaderText="Follow-Up"     DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="PrescriptionDate" HeaderText="Rx Date"       DataFormatString="{0:dd MMM yyyy}"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
