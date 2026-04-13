<%@ Page Title="Patient Records" Language="C#"
    MasterPageFile="~/DoctorMaster.Master"
    AutoEventWireup="true" CodeFile="PatientRecords.aspx.cs"
    Inherits="Doctor_PatientRecords" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-folder-open me-2"></i>Patient Records
        </div>
        <div class="card-body">

            <!-- Search Bar -->
            <div class="row g-2 mb-4">
                <div class="col-md-6">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                        placeholder="Search by name, CNIC or phone..."/>
                </div>
                <div class="col-md-2">
                    <asp:Button ID="btnSearch" runat="server" Text="Search"
                        CssClass="btn btn-primary w-100" OnClick="btnSearch_Click"/>
                </div>
            </div>

            <!-- Patients Grid -->
            <div class="table-responsive">
                <asp:GridView ID="gvPatients" runat="server"
                    CssClass="table table-hover align-middle"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    OnRowCommand="gvPatients_RowCommand"
                    EmptyDataText="No patients found. Search to find patients you have treated.">
                    <Columns>
                        <asp:BoundField DataField="PatientID"  HeaderText="ID"/>
                        <asp:BoundField DataField="FullName"   HeaderText="Patient Name"/>
                        <asp:BoundField DataField="CNIC"       HeaderText="CNIC"/>
                        <asp:BoundField DataField="Age"        HeaderText="Age"/>
                        <asp:BoundField DataField="BloodGroup" HeaderText="Blood"/>
                        <asp:BoundField DataField="Phone"      HeaderText="Phone"/>
                        <asp:BoundField DataField="LastVisit"  HeaderText="Last Visit"
                            DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <a href='PatientMedicalHistory.aspx?pid=<%# Eval("PatientID") %>'
                                   class="btn btn-sm btn-outline-primary me-1">
                                    <i class="fas fa-history"></i> History
                                </a>
                                <a href='AddPrescription.aspx?pid=<%# Eval("PatientID") %>'
                                   class="btn btn-sm btn-outline-success">
                                    <i class="fas fa-prescription"></i>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

        </div>
    </div>

</asp:Content>
