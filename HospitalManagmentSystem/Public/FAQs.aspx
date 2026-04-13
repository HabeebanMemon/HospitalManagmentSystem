<%@ Page Title="FAQs" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="FAQs.aspx.cs"
    Inherits="Public_FAQs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container py-5">
    <h2 class="text-center fw-bold text-primary mb-2">Frequently Asked Questions</h2>
    <p class="text-center text-muted mb-5">Find answers to the most common questions about our services.</p>

    <div class="accordion" id="faqAccordion">
        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">
                    How do I book an appointment?
                </button>
            </h2>
            <div id="faq1" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                <div class="accordion-body text-muted">
                    Register or login as a patient, then go to <strong>Book Appointment</strong>. Select your department, doctor, date and time slot, enter your reason for visit and confirm.
                </div>
            </div>
        </div>
        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">
                    What are the hospital working hours?
                </button>
            </h2>
            <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                <div class="accordion-body text-muted">
                    Our OPD is open <strong>Monday to Saturday, 8:00 AM to 10:00 PM</strong>. Emergency services are available <strong>24 hours a day, 7 days a week</strong>.
                </div>
            </div>
        </div>
        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">
                    Can I cancel my appointment?
                </button>
            </h2>
            <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                <div class="accordion-body text-muted">
                    Yes. Login to your patient account, go to <strong>My Appointments</strong>, and click the Cancel button next to any pending appointment.
                </div>
            </div>
        </div>
        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq4">
                    How do I view my prescriptions?
                </button>
            </h2>
            <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                <div class="accordion-body text-muted">
                    After logging in as a patient, go to <strong>My Prescriptions</strong> from the sidebar. All prescriptions written by your doctors will be listed there.
                </div>
            </div>
        </div>
        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq5">
                    How do I reset my password?
                </button>
            </h2>
            <div id="faq5" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                <div class="accordion-body text-muted">
                    On the Patient Login page, click <strong>Forgot Password?</strong>. Enter your registered email, answer your security question, and set a new password.
                </div>
            </div>
        </div>
        <div class="accordion-item border-0 shadow-sm mb-3 rounded">
            <h2 class="accordion-header">
                <button class="accordion-button collapsed fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq6">
                    What payment methods are accepted?
                </button>
            </h2>
            <div id="faq6" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                <div class="accordion-body text-muted">
                    We accept <strong>Cash, Debit/Credit Card, Online Transfer, and Insurance</strong>. Payment is processed at the billing counter after your consultation.
                </div>
            </div>
        </div>
    </div>
</div>
</asp:Content>
