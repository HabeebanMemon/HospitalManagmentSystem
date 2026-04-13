<%@ Page Title="Billing History" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="BillingHistory.aspx.cs"
    Inherits="Patient_BillingHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-4">
    <!-- Pending Due Banner -->
    <div class="alert alert-warning d-flex justify-content-between align-items-center mb-4">
        <span><i class="fas fa-exclamation-circle me-2"></i>Total Pending Amount:</span>
        <strong class="fs-5"><asp:Literal ID="litDue" runat="server" Text="Rs. 0"/></strong>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <i class="fas fa-receipt me-2"></i>My Billing Records
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvBills" runat="server"
                    CssClass="table table-hover mb-0 align-middle"
                    AutoGenerateColumns="false" GridLines="None"
                    EmptyDataText="No billing records found.">
                    <Columns>
                        <asp:BoundField DataField="BillID"          HeaderText="#"/>
                        <asp:BoundField DataField="BillDate"        HeaderText="Date"         DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="ConsultationFee" HeaderText="Consult Fee"  DataFormatString="{0:N0}"/>
                        <asp:BoundField DataField="MedicineFee"     HeaderText="Medicine Fee" DataFormatString="{0:N0}"/>
                        <asp:BoundField DataField="RoomFee"         HeaderText="Room Fee"     DataFormatString="{0:N0}"/>
                        <asp:BoundField DataField="Discount"        HeaderText="Discount"     DataFormatString="{0:N0}"/>
                        <asp:BoundField DataField="TotalAmount"     HeaderText="Total (Rs.)"  DataFormatString="{0:N0}"/>
                        <asp:BoundField DataField="PaymentMethod"   HeaderText="Method"/>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge <%# Eval("PaymentStatus").ToString() == "Paid" ? "bg-success" : "bg-danger" %>'>
                                    <%# Eval("PaymentStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="PaidDate" HeaderText="Paid On" DataFormatString="{0:dd MMM yyyy}"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</div>
</asp:Content>
