<%@ Page Title="Manage Rooms" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="ManageRooms.aspx.cs"
    Inherits="Admin_ManageRooms" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Stats -->
    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#1A5276,#2980B9)">
                <div class="icon"><i class="fas fa-bed"></i></div>
                <h6 class="text-white-50 mb-1">Total Rooms</h6>
                <h2 class="fw-bold text-white mb-0"><asp:Literal ID="litTotal" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#148F77,#1ABC9C)">
                <div class="icon"><i class="fas fa-check-circle"></i></div>
                <h6 class="text-white-50 mb-1">Available</h6>
                <h2 class="fw-bold text-white mb-0"><asp:Literal ID="litAvail" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#922B21,#E74C3C)">
                <div class="icon"><i class="fas fa-door-closed"></i></div>
                <h6 class="text-white-50 mb-1">Occupied</h6>
                <h2 class="fw-bold text-white mb-0"><asp:Literal ID="litOccupied" runat="server" Text="0"/></h2>
            </div>
        </div>
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-3" EnableViewState="false"/>
    <asp:HiddenField ID="hfRoomID" runat="server"/>

    <!-- Add/Edit Form -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-plus-circle me-2"></i>Add / Edit Room
        </div>
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Room Number *</label>
                    <asp:TextBox ID="txtRoomNo" runat="server" CssClass="form-control" placeholder="e.g. R-101"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Room Type</label>
                    <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select">
                        <asp:ListItem>General</asp:ListItem>
                        <asp:ListItem>Private</asp:ListItem>
                        <asp:ListItem>ICU</asp:ListItem>
                        <asp:ListItem>Operation</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Department</label>
                    <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Capacity</label>
                    <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-control" Text="1"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Price Per Day (Rs.)</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" Text="0"/>
                </div>
                <div class="col-md-3 d-flex align-items-end">
                    <asp:Button ID="btnSave" runat="server" Text="Save Room"
                        CssClass="btn btn-primary w-100" OnClick="btnSave_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Rooms Grid -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-list me-2"></i>All Rooms
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvRooms" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No rooms found."
                    GridLines="None"
                    OnRowCommand="gvRooms_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="RoomNumber"  HeaderText="Room #"/>
                        <asp:BoundField DataField="RoomType"    HeaderText="Type"/>
                        <asp:BoundField DataField="DeptName"    HeaderText="Department"/>
                        <asp:BoundField DataField="Capacity"    HeaderText="Capacity"/>
                        <asp:BoundField DataField="PricePerDay" HeaderText="Price/Day" DataFormatString="{0:N0}"/>
                        <asp:TemplateField HeaderText="Occupancy">
                            <ItemTemplate>
                                <span class='badge <%# (bool)Eval("IsOccupied") ? "bg-danger" : "bg-success" %>'>
                                    <%# (bool)Eval("IsOccupied") ? "Occupied" : "Available" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="ToggleOccupy"
                                    CommandArgument='<%# Eval("RoomID") %>'
                                    CssClass="btn btn-sm btn-warning me-1"
                                    OnClientClick="return confirm('Toggle occupancy?');">
                                    <i class="fas fa-exchange-alt"></i>
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="ToggleActive"
                                    CommandArgument='<%# Eval("RoomID") %>'
                                    CssClass='<%# (bool)Eval("IsActive") ? "btn btn-sm btn-danger" : "btn btn-sm btn-success" %>'
                                    OnClientClick="return confirm('Toggle room status?');">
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
