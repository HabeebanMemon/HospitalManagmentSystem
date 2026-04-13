<%@ Page Title="Manage Doctors" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="ManageDoctors.aspx.cs"
    Inherits="Admin_ManageDoctors" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-3" EnableViewState="false"/>
    <asp:HiddenField ID="hfDoctorID" runat="server"/>

    <!-- Add/Edit Doctor Form -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-user-md me-2"></i>Add / Edit Doctor
        </div>
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label">First Name *</label>
                    <asp:TextBox ID="txtFName" runat="server" CssClass="form-control" placeholder="First Name"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Last Name *</label>
                    <asp:TextBox ID="txtLName" runat="server" CssClass="form-control" placeholder="Last Name"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label">CNIC *</label>
                    <asp:TextBox ID="txtCNIC" runat="server" CssClass="form-control" placeholder="XXXXX-XXXXXXX-X"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Email *</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Phone *</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="03XX-XXXXXXX"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Gender</label>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">-- Select --</asp:ListItem>
                        <asp:ListItem>Male</asp:ListItem>
                        <asp:ListItem>Female</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Department *</label>
                    <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Joining Date</label>
                    <asp:TextBox ID="txtJoinDate" runat="server" CssClass="form-control" TextMode="Date"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Qualification</label>
                    <asp:TextBox ID="txtQualification" runat="server" CssClass="form-control" placeholder="e.g. MBBS, MD"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Specialization *</label>
                    <asp:TextBox ID="txtSpecialization" runat="server" CssClass="form-control" placeholder="e.g. Cardiologist"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Consultation Fee (Rs.)</label>
                    <asp:TextBox ID="txtFee" runat="server" CssClass="form-control" Text="0"/>
                </div>
                <div class="col-12">
                    <label class="form-label">Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Username *</label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Password *</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Min 6 characters"/>
                </div>
                <div class="col-md-4 d-flex align-items-end">
                    <asp:Button ID="btnSave" runat="server" Text="Save Doctor"
                        CssClass="btn btn-primary w-100" OnClick="btnSave_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Search + Grid -->
    <div class="card">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <span><i class="fas fa-list me-2"></i>All Doctors</span>
            <div class="d-flex gap-2">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-sm" placeholder="Search..."/>
                <asp:Button ID="btnSearch" runat="server" Text="Search"
                    CssClass="btn btn-sm btn-light" OnClick="btnSearch_Click"/>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvDoctors" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No doctors found."
                    GridLines="None"
                    OnRowCommand="gvDoctors_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="FullName"        HeaderText="Name"/>
                        <asp:BoundField DataField="CNIC"            HeaderText="CNIC"/>
                        <asp:BoundField DataField="Email"           HeaderText="Email"/>
                        <asp:BoundField DataField="Phone"           HeaderText="Phone"/>
                        <asp:BoundField DataField="Specialization"  HeaderText="Specialization"/>
                        <asp:BoundField DataField="DeptName"        HeaderText="Department"/>
                        <asp:BoundField DataField="ConsultationFee" HeaderText="Fee" DataFormatString="{0:N0}"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge <%# (bool)Eval("IsActive") ? "bg-success" : "bg-danger" %>'>
                                    <%# (bool)Eval("IsActive") ? "Active" : "Inactive" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="EditDoc"
                                    CommandArgument='<%# Eval("DoctorID") %>'
                                    CssClass="btn btn-sm btn-warning me-1">
                                    <i class="fas fa-edit"></i>
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="ToggleStatus"
                                    CommandArgument='<%# Eval("DoctorID") %>'
                                    CssClass='<%# (bool)Eval("IsActive") ? "btn btn-sm btn-danger" : "btn btn-sm btn-success" %>'
                                    OnClientClick="return confirm('Toggle doctor status?');">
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
