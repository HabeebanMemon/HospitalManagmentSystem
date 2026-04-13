<%@ Page Title="About Us" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="About.aspx.cs"
    Inherits="Public_About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container py-5">
    <div class="row align-items-center mb-5">
        <div class="col-md-6">
            <h2 class="fw-bold text-primary mb-3">About City General Hospital</h2>
            <p class="lead text-muted">We are committed to delivering world-class healthcare to every patient with compassion, integrity and excellence.</p>
            <p>Established in 2005, City General Hospital has grown to become one of Karachi's most trusted medical institutions. With over 50 specialists, state-of-the-art equipment, and a dedicated nursing staff, we serve thousands of patients every year.</p>
            <p>Our multi-specialty facility covers Cardiology, Neurology, Orthopedics, Pediatrics, Gynecology, Oncology, and many more departments — all under one roof.</p>
        </div>
        <div class="col-md-6 text-center">
            <div class="bg-primary text-white rounded p-5">
                <i class="fas fa-hospital-alt" style="font-size:6rem;opacity:.3;"></i>
                <h3 class="fw-bold mt-3">City General Hospital</h3>
                <p class="mb-0">Your trusted healthcare partner since 2005</p>
            </div>
        </div>
    </div>

    <!-- Mission & Vision -->
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100 text-center p-4">
                <i class="fas fa-bullseye text-primary mb-3" style="font-size:2.5rem;"></i>
                <h5 class="fw-bold">Our Mission</h5>
                <p class="text-muted">To provide accessible, affordable, and high-quality healthcare services to all members of our community.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100 text-center p-4">
                <i class="fas fa-eye text-success mb-3" style="font-size:2.5rem;"></i>
                <h5 class="fw-bold">Our Vision</h5>
                <p class="text-muted">To be the leading healthcare provider in Pakistan, known for clinical excellence and patient-centered care.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100 text-center p-4">
                <i class="fas fa-heart text-danger mb-3" style="font-size:2.5rem;"></i>
                <h5 class="fw-bold">Our Values</h5>
                <p class="text-muted">Compassion, Integrity, Excellence, Respect, and Teamwork guide everything we do.</p>
            </div>
        </div>
    </div>

    <!-- Stats -->
    <div class="row g-4 text-center">
        <div class="col-md-3">
            <div class="card border-0 bg-primary text-white p-4">
                <h2 class="fw-bold">50+</h2>
                <p class="mb-0">Specialist Doctors</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card border-0 bg-success text-white p-4">
                <h2 class="fw-bold">10+</h2>
                <p class="mb-0">Departments</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card border-0 bg-warning text-dark p-4">
                <h2 class="fw-bold">100+</h2>
                <p class="mb-0">Beds Available</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card border-0 bg-danger text-white p-4">
                <h2 class="fw-bold">24/7</h2>
                <p class="mb-0">Emergency Services</p>
            </div>
        </div>
    </div>
</div>
</asp:Content>
