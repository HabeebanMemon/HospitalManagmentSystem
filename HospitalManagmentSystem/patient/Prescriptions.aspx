<%@ Page Title="My Prescriptions" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="Prescriptions.aspx.cs"
    Inherits="Patient_Prescriptions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-4">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-prescription-bottle me-2"></i>My Prescriptions
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvRx" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false" GridLines="None"
                    EmptyDataText="No prescriptions found.">
                    <Columns>
                        <asp:BoundField DataField="PrescriptionDate" HeaderText="Date"           DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="DoctorName"       HeaderText="Doctor"/>
                        <asp:BoundField DataField="Specialization"   HeaderText="Specialization"/>
                        <asp:BoundField DataField="Diagnosis"        HeaderText="Diagnosis"/>
                        <asp:BoundField DataField="Medicines"        HeaderText="Medicines"/>
                        <asp:BoundField DataField="Instructions"     HeaderText="Instructions"/>
                        <asp:BoundField DataField="FollowUpDate"     HeaderText="Follow-Up"      DataFormatString="{0:dd MMM yyyy}"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</div>
</asp:Content>
