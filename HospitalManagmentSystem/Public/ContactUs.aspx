<%@ Page Title="Contact Us" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="ContactUs.aspx.cs"
    Inherits="Public_ContactUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container py-5">
    <h2 class="text-center fw-bold text-primary mb-4">Contact Us</h2>
    <div class="row g-4">
        <div class="col-md-5">
            <div class="card border-0 shadow-sm p-4 h-100">
                <h5 class="fw-bold text-primary mb-4"><i class="fas fa-map-marker-alt me-2"></i>Hospital Information</h5>
                <p><i class="fas fa-location-dot me-2 text-primary"></i><strong>Address:</strong> 123 Main Boulevard, Karachi, Sindh</p>
                <p><i class="fas fa-phone me-2 text-success"></i><strong>Phone:</strong> +92-21-12345678</p>
                <p><i class="fas fa-envelope me-2 text-warning"></i><strong>Email:</strong> admin@hospital.com</p>
                <p><i class="fas fa-clock me-2 text-info"></i><strong>Hours:</strong> Mon–Sat: 8:00 AM – 10:00 PM</p>
                <p><i class="fas fa-ambulance me-2 text-danger"></i><strong>Emergency:</strong> 24/7 Available</p>
            </div>
        </div>
        <div class="col-md-7">
            <div class="card border-0 shadow-sm p-4">
                <h5 class="fw-bold mb-4">Send Us a Message</h5>
                <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none mb-3" EnableViewState="false"/>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Your Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Full Name"/>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@example.com"/>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Subject</label>
                    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="How can we help?"/>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Your message..."/>
                </div>
                <asp:Button ID="btnSend" runat="server" Text="Send Message"
                    CssClass="btn btn-primary" OnClick="btnSend_Click"/>
            </div>
        </div>
    </div>
</div>
</asp:Content>
