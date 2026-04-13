<%@ Page Title="Financial Reports" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="FinancialReports.aspx.cs"
    Inherits="Admin_FinancialReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Filter -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-filter me-2"></i>Filter by Period
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Month</label>
                    <asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-select">
                        <asp:ListItem Value="1">January</asp:ListItem>
                        <asp:ListItem Value="2">February</asp:ListItem>
                        <asp:ListItem Value="3">March</asp:ListItem>
                        <asp:ListItem Value="4">April</asp:ListItem>
                        <asp:ListItem Value="5">May</asp:ListItem>
                        <asp:ListItem Value="6">June</asp:ListItem>
                        <asp:ListItem Value="7">July</asp:ListItem>
                        <asp:ListItem Value="8">August</asp:ListItem>
                        <asp:ListItem Value="9">September</asp:ListItem>
                        <asp:ListItem Value="10">October</asp:ListItem>
                        <asp:ListItem Value="11">November</asp:ListItem>
                        <asp:ListItem Value="12">December</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Year</label>
                    <asp:TextBox ID="txtYear" runat="server" CssClass="form-control" placeholder="e.g. 2025"/>
                </div>
                <div class="col-md-4">
                    <asp:Button ID="btnFilter" runat="server" Text="Generate Report"
                        CssClass="btn btn-primary w-100" OnClick="btnFilter_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Summary Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#1A5276,#2980B9)">
                <div class="icon"><i class="fas fa-dollar-sign"></i></div>
                <h6 class="text-white-50 mb-1">Gross Revenue</h6>
                <h2 class="fw-bold text-white mb-0">Rs. <asp:Literal ID="litGross" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#148F77,#1ABC9C)">
                <div class="icon"><i class="fas fa-check-circle"></i></div>
                <h6 class="text-white-50 mb-1">Collected</h6>
                <h2 class="fw-bold text-white mb-0">Rs. <asp:Literal ID="litCollected" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#922B21,#E74C3C)">
                <div class="icon"><i class="fas fa-clock"></i></div>
                <h6 class="text-white-50 mb-1">Pending</h6>
                <h2 class="fw-bold text-white mb-0">Rs. <asp:Literal ID="litPending" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#7D6608,#D4AC0D)">
                <div class="icon"><i class="fas fa-tags"></i></div>
                <h6 class="text-white-50 mb-1">Total Discount</h6>
                <h2 class="fw-bold text-white mb-0">Rs. <asp:Literal ID="litDiscount" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card" style="background:linear-gradient(135deg,#4A235A,#8E44AD)">
                <div class="icon"><i class="fas fa-file-invoice"></i></div>
                <h6 class="text-white-50 mb-1">Total Bills</h6>
                <h2 class="fw-bold text-white mb-0"><asp:Literal ID="litBillCount" runat="server" Text="0"/></h2>
            </div>
        </div>
    </div>

    <!-- Revenue by Department -->
    <div class="card mb-4">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-building me-2"></i>Revenue by Department
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvByDept" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No data for selected period."
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="DeptName" HeaderText="Department"/>
                        <asp:BoundField DataField="Bills"    HeaderText="Total Bills"/>
                        <asp:BoundField DataField="Revenue"  HeaderText="Revenue (Rs.)" DataFormatString="{0:N0}"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Revenue by Doctor -->
    <div class="card">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-user-md me-2"></i>Revenue by Doctor
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvByDoc" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false"
                    EmptyDataText="No data for selected period."
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="DoctorName"     HeaderText="Doctor"/>
                        <asp:BoundField DataField="Specialization" HeaderText="Specialization"/>
                        <asp:BoundField DataField="Patients"       HeaderText="Patients Seen"/>
                        <asp:BoundField DataField="Revenue"        HeaderText="Revenue (Rs.)" DataFormatString="{0:N0}"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
