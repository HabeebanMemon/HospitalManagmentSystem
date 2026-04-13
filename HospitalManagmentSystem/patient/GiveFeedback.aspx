<%@ Page Title="Give Feedback" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="GiveFeedback.aspx.cs"
    Inherits="Patient_GiveFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-lg border-0">
                <div class="card-header bg-primary text-white py-3">
                    <h5 class="mb-0"><i class="fas fa-star me-2"></i>Rate Your Doctor</h5>
                </div>
                <div class="card-body p-4">

                    <asp:Label ID="lblMsg" runat="server"
                        CssClass="alert d-none mb-3" EnableViewState="false"/>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Select Doctor *</label>
                        <asp:DropDownList ID="ddlDoctor" runat="server" CssClass="form-select"/>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Your Rating *</label>
                        <asp:RadioButtonList ID="rblRating" runat="server"
                            RepeatDirection="Horizontal"
                            CssClass="d-flex gap-4 mt-1">
                            <asp:ListItem Value="5">⭐⭐⭐⭐⭐ Excellent</asp:ListItem>
                            <asp:ListItem Value="4">⭐⭐⭐⭐ Good</asp:ListItem>
                            <asp:ListItem Value="3">⭐⭐⭐ Average</asp:ListItem>
                            <asp:ListItem Value="2">⭐⭐ Below Average</asp:ListItem>
                            <asp:ListItem Value="1">⭐ Poor</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Comments</label>
                        <asp:TextBox ID="txtComments" runat="server"
                            CssClass="form-control" TextMode="MultiLine" Rows="4"
                            placeholder="Share your experience with this doctor..."/>
                    </div>

                    <div class="d-grid">
                        <asp:Button ID="btnSubmit" runat="server"
                            Text="Submit Feedback"
                            CssClass="btn btn-primary btn-lg"
                            OnClick="btnSubmit_Click"/>
                    </div>

                    <div class="text-center mt-3">
                        <a href="PatientDashboard.aspx" class="text-decoration-none small">
                            <i class="fas fa-arrow-left me-1"></i>Back to Dashboard
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>
</asp:Content>
