<%@ Page Title="View Prescriptions" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="ViewPrescriptions.aspx.cs"
    Inherits="Doctor_ViewPrescriptions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="card">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <span><i class="fas fa-file-medical me-2"></i>My Prescriptions</span>
        </div>
        <div class="card-body">
            <div class="row g-2 mb-4">
                <div class="col-md-6">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                        placeholder="Search by patient name or diagnosis..."/>
                </div>
                <div class="col-md-2">
                    <asp:Button ID="btnSearch" runat="server" Text="Search"
                        CssClass="btn btn-primary w-100" OnClick="btnSearch_Click"/>
                </div>
            </div>
            <div class="table-responsive">
                <asp:GridView ID="gvRx" runat="server"
                    CssClass="table table-hover align-middle"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    EmptyDataText="No prescriptions found.">
                    <Columns>
                        <asp:BoundField DataField="PrescriptionID"   HeaderText="#"/>
                        <asp:BoundField DataField="PrescriptionDate" HeaderText="Date"
                            DataFormatString="{0:dd MMM yyyy}" HtmlEncode="false"/>
                        <asp:BoundField DataField="PatientName"      HeaderText="Patient"/>
                        <asp:BoundField DataField="CNIC"             HeaderText="CNIC"/>
                        <asp:BoundField DataField="Diagnosis"        HeaderText="Diagnosis"/>
                        <asp:BoundField DataField="Medicines"        HeaderText="Medicines"/>
                        <asp:BoundField DataField="Instructions"     HeaderText="Instructions"/>
                        <asp:BoundField DataField="FollowUpDate"     HeaderText="Follow-Up"
                            DataFormatString="{0:dd MMM yyyy}" HtmlEncode="false"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>