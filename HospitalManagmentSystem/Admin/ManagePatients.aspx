<%@ Page Title="Manage Patients" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="ManagePatients.aspx.cs"
    Inherits="Admin_ManagePatients" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Search -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-search me-2"></i>Search Patients
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-9">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                        placeholder="Search by name, CNIC, email or phone..."/>
                </div>
                <div class="col-md-3">
                    <asp:Button ID="btnSearch" runat="server" Text="Search"
                        CssClass="btn btn-primary w-100" OnClick="btnSearch_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Patients Grid -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-procedures me-2"></i>All Patients
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvPatients" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No patients found."
                    GridLines="None"
                    OnRowCommand="gvPatients_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="FullName"  HeaderText="Name"/>
                        <asp:BoundField DataField="CNIC"      HeaderText="CNIC"/>
                        <asp:BoundField DataField="Email"     HeaderText="Email"/>
                        <asp:BoundField DataField="Phone"     HeaderText="Phone"/>
                        <asp:BoundField DataField="Gender"    HeaderText="Gender"/>
                        <asp:BoundField DataField="BloodGroup" HeaderText="Blood"/>
                        <asp:BoundField DataField="Age"       HeaderText="Age"/>
                        <asp:BoundField DataField="City"      HeaderText="City"/>
                        <asp:BoundField DataField="RegDate"   HeaderText="Registered"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge <%# (bool)Eval("IsActive") ? "bg-success" : "bg-danger" %>'>
                                    <%# (bool)Eval("IsActive") ? "Active" : "Inactive" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="ViewDetails"
                                    CommandArgument='<%# Eval("PatientID") %>'
                                    CssClass="btn btn-sm btn-info me-1">
                                    <i class="fas fa-eye"></i>
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="ToggleStatus"
                                    CommandArgument='<%# Eval("PatientID") %>'
                                    CssClass='<%# (bool)Eval("IsActive") ? "btn btn-sm btn-danger" : "btn btn-sm btn-success" %>'
                                    OnClientClick="return confirm('Toggle patient status?');">
                                    <i class='<%# (bool)Eval("IsActive") ? "fas fa-ban" : "fas fa-check" %>'></i>
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
