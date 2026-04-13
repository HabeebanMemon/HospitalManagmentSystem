<%@ Page Title="Billing Report" Language="C#"
    MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeFile="BillingReport.aspx.cs"
    Inherits="Admin_BillingReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Summary Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-6">
            <div class="stat-card" style="background:linear-gradient(135deg,#1A5276,#2980B9)">
                <div class="icon"><i class="fas fa-file-invoice-dollar"></i></div>
                <h6 class="text-white-50 mb-1">Total Billed</h6>
                <h2 class="fw-bold text-white mb-0">Rs. <asp:Literal ID="litTotal" runat="server" Text="0"/></h2>
            </div>
        </div>
        <div class="col-md-6">
            <div class="stat-card" style="background:linear-gradient(135deg,#148F77,#1ABC9C)">
                <div class="icon"><i class="fas fa-check-circle"></i></div>
                <h6 class="text-white-50 mb-1">Amount Collected</h6>
                <h2 class="fw-bold text-white mb-0">Rs. <asp:Literal ID="litCollected" runat="server" Text="0"/></h2>
            </div>
        </div>
    </div>

    <!-- Generate Bill Card -->
    <div class="card mb-4">
        <div class="card-header bg-success text-white">
            <i class="fas fa-plus-circle me-2"></i>Generate New Bill
        </div>
        <div class="card-body">
            <asp:Label ID="lblMsg" runat="server" CssClass="alert alert-success d-none mb-3" EnableViewState="false"/>
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Patient</label>
                    <asp:DropDownList ID="ddlPatient" runat="server" CssClass="form-select"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Appointment</label>
                    <asp:DropDownList ID="ddlAppt" runat="server" CssClass="form-select"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Payment Method</label>
                    <asp:DropDownList ID="ddlPayMethod" runat="server" CssClass="form-select">
                        <asp:ListItem>Cash</asp:ListItem>
                        <asp:ListItem>Card</asp:ListItem>
                        <asp:ListItem>Online</asp:ListItem>
                        <asp:ListItem>Insurance</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Consult Fee</label>
                    <asp:TextBox ID="txtConsultFee" runat="server" CssClass="form-control" Text="0"/>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Medicine Fee</label>
                    <asp:TextBox ID="txtMedFee" runat="server" CssClass="form-control" Text="0"/>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Room Fee</label>
                    <asp:TextBox ID="txtRoomFee" runat="server" CssClass="form-control" Text="0"/>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Other Charges</label>
                    <asp:TextBox ID="txtOtherFee" runat="server" CssClass="form-control" Text="0"/>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Discount</label>
                    <asp:TextBox ID="txtDiscount" runat="server" CssClass="form-control" Text="0"/>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <asp:Button ID="btnGenerateBill" runat="server" Text="Generate Bill"
                        CssClass="btn btn-success w-100" OnClick="btnGenerateBill_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter & List -->
    <div class="card">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <span><i class="fas fa-list me-2"></i>Billing Records</span>
        </div>
        <div class="card-body">
            <div class="row g-3 mb-3 align-items-end">
                <div class="col-md-3">
                    <label class="form-label fw-semibold">From Date</label>
                    <asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" TextMode="Date"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">To Date</label>
                    <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" TextMode="Date"/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Payment Status</label>
                    <asp:DropDownList ID="ddlPayStatus" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">All</asp:ListItem>
                        <asp:ListItem>Paid</asp:ListItem>
                        <asp:ListItem>Unpaid</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-3">
                    <asp:Button ID="btnSearch" runat="server" Text="Search"
                        CssClass="btn btn-primary w-100" OnClick="btnSearch_Click"/>
                </div>
            </div>

            <asp:HiddenField ID="hfBillID" runat="server"/>

            <div class="table-responsive">
                <asp:GridView ID="gvBills" runat="server"
                    CssClass="table table-hover align-middle mb-0"
                    AutoGenerateColumns="false"
                    EmptyDataText="No billing records found."
                    GridLines="None"
                    OnRowCommand="gvBills_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="BillID"        HeaderText="#"/>
                        <asp:BoundField DataField="BillDate"      HeaderText="Date" DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="PatientName"   HeaderText="Patient"/>
                        <asp:BoundField DataField="CNIC"          HeaderText="CNIC"/>
                        <asp:BoundField DataField="TotalAmount"   HeaderText="Total" DataFormatString="{0:N0}"/>
                        <asp:BoundField DataField="Discount"      HeaderText="Discount" DataFormatString="{0:N0}"/>
                        <asp:BoundField DataField="PaymentStatus" HeaderText="Status"/>
                        <asp:BoundField DataField="PaymentMethod" HeaderText="Method"/>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="MarkPaid"
                                    CommandArgument='<%# Eval("BillID") %>'
                                    CssClass="btn btn-sm btn-success"
                                    Visible='<%# Eval("PaymentStatus").ToString() == "Unpaid" %>'
                                    OnClientClick="return confirm('Mark as Paid?');">
                                    Mark Paid
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>
