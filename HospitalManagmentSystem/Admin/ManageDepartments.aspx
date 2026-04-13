<%@ Page Title="Manage Departments" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="ManageDepartments.aspx.cs"
    Inherits="Admin_ManageDepartments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-3" EnableViewState="false"/>
    <asp:HiddenField ID="hfDeptID" runat="server"/>

    <!-- Add/Edit Form -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-building me-2"></i>Add / Edit Department
        </div>
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Department Name *</label>
                    <asp:TextBox ID="txtDeptName" runat="server" CssClass="form-control" placeholder="e.g. Cardiology"/>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" placeholder="Brief description"/>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <asp:Button ID="btnSave" runat="server" Text="Save"
                        CssClass="btn btn-primary w-100" OnClick="btnSave_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Departments Grid -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-list me-2"></i>All Departments
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvDepts" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No departments found."
                    GridLines="None"
                    OnRowCommand="gvDepts_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="DeptName"    HeaderText="Department"/>
                        <asp:BoundField DataField="Description" HeaderText="Description"/>
                        <asp:BoundField DataField="HeadDoctor"  HeaderText="Head Doctor"/>
                        <asp:BoundField DataField="DoctorCount" HeaderText="Doctors"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge <%# (bool)Eval("IsActive") ? "bg-success" : "bg-secondary" %>'>
                                    <%# (bool)Eval("IsActive") ? "Active" : "Inactive" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="EditDept"
                                    CommandArgument='<%# Eval("DepartmentID") %>'
                                    CssClass="btn btn-sm btn-warning me-1">
                                    <i class="fas fa-edit"></i>
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="ToggleStatus"
                                    CommandArgument='<%# Eval("DepartmentID") %>'
                                    CssClass='<%# (bool)Eval("IsActive") ? "btn btn-sm btn-danger" : "btn btn-sm btn-success" %>'
                                    OnClientClick="return confirm('Toggle department status?');">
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
