<%@ Page Title="Medical History" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="MedicalHistory.aspx.cs"
    Inherits="Patient_MedicalHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-4">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-history me-2"></i>My Medical History
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvHistory" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false" GridLines="None"
                    EmptyDataText="No completed appointments found.">
                    <Columns>
                        <asp:BoundField DataField="AppointmentDate" HeaderText="Visit Date"    DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="DoctorName"      HeaderText="Doctor"/>
                        <asp:BoundField DataField="DeptName"        HeaderText="Department"/>
                        <asp:BoundField DataField="Reason"          HeaderText="Reason"/>
                        <asp:BoundField DataField="Diagnosis"       HeaderText="Diagnosis"/>
                        <asp:BoundField DataField="Medicines"       HeaderText="Medicines"/>
                        <asp:BoundField DataField="Instructions"    HeaderText="Instructions"/>
                        <asp:BoundField DataField="FollowUpDate"    HeaderText="Follow-Up"     DataFormatString="{0:dd MMM yyyy}"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</div>
</asp:Content>
