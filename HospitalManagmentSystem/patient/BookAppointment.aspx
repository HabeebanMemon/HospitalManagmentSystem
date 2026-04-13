<%@ Page Title="Book Appointment" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="BookAppointment.aspx.cs"
    Inherits="Patient_BookAppointment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container my-4">
    <div class="card shadow-sm border-0">
        <div class="card-header bg-primary text-white py-3">
            <h5 class="mb-0"><i class="fas fa-calendar-plus me-2"></i>Book an Appointment</h5>
        </div>
        <div class="card-body p-4">

            <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-3" EnableViewState="false"/>

            <!-- Step 1: Department -->
            <div class="mb-4">
                <label class="form-label fw-semibold fs-6">Step 1 — Select Department</label>
                <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select form-select-lg"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlDept_SelectedIndexChanged"/>
            </div>

            <!-- Step 2: Doctor -->
            <asp:Panel ID="pnlDoctor" runat="server" Visible="false">
                <div class="mb-4">
                    <label class="form-label fw-semibold fs-6">Step 2 — Select Doctor</label>
                    <asp:DropDownList ID="ddlDoctor" runat="server" CssClass="form-select form-select-lg"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlDoctor_SelectedIndexChanged"/>
                </div>
            </asp:Panel>

            <!-- Step 3: Schedule + Date -->
            <asp:Panel ID="pnlSchedule" runat="server" Visible="false">
                <div class="card bg-light mb-4 p-3">
                    <h6 class="fw-bold text-primary mb-3">
                        <i class="fas fa-clock me-2"></i>Doctor's Available Schedule
                    </h6>
                    <asp:GridView ID="gvSchedule" runat="server"
                        CssClass="table table-sm mb-0"
                        AutoGenerateColumns="false"
                        GridLines="None"
                        EmptyDataText="No schedule available for this doctor.">
                        <Columns>
                            <asp:BoundField DataField="DayOfWeek" HeaderText="Day"/>
                            <asp:BoundField DataField="StartTime" HeaderText="From"/>
                            <asp:BoundField DataField="EndTime"   HeaderText="To"/>
                        </Columns>
                    </asp:GridView>
                </div>

                <div class="row g-3 mb-4 align-items-end">
                    <div class="col-md-3">
                        <label class="form-label fw-semibold">Consultation Fee</label>
                        <p class="fs-5 fw-bold text-success mb-0">
                            <asp:Literal ID="litFee" runat="server"/>
                        </p>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-semibold">Appointment Date *</label>
                        <asp:TextBox ID="txtApptDate" runat="server" CssClass="form-control" TextMode="Date"/>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-semibold">Preferred Time *</label>
                        <asp:DropDownList ID="ddlTime" runat="server" CssClass="form-select">
                            <asp:ListItem Value="08:00">08:00 AM</asp:ListItem>
                            <asp:ListItem Value="09:00">09:00 AM</asp:ListItem>
                            <asp:ListItem Value="10:00">10:00 AM</asp:ListItem>
                            <asp:ListItem Value="11:00">11:00 AM</asp:ListItem>
                            <asp:ListItem Value="12:00">12:00 PM</asp:ListItem>
                            <asp:ListItem Value="14:00">02:00 PM</asp:ListItem>
                            <asp:ListItem Value="15:00">03:00 PM</asp:ListItem>
                            <asp:ListItem Value="16:00">04:00 PM</asp:ListItem>
                            <asp:ListItem Value="17:00">05:00 PM</asp:ListItem>
                            <asp:ListItem Value="18:00">06:00 PM</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-semibold">Reason for Visit *</label>
                        <asp:TextBox ID="txtReason" runat="server" CssClass="form-control" placeholder="Brief reason..."/>
                    </div>
                </div>

                <asp:Button ID="btnBook" runat="server" Text="Confirm Appointment"
                    CssClass="btn btn-primary btn-lg" OnClick="btnBook_Click"/>
            </asp:Panel>

        </div>
    </div>
</div>
</asp:Content>
