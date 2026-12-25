<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="contactus.aspx.cs" Inherits="user_contactus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-page-hero">
        <div class="container">
            <h1>Contact Us</h1>
            <p>We're here to help. Reach out for service, support, or inquiries.</p>
        </div>
    </div>

    <section class="ac-section">
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-5">
                    <div class="ac-card h-100">
                        <span class="badge-soft">Get In Touch</span>
                        <h3 class="mt-3" style="font-weight:800; color:var(--ac-navy);">Let's talk about your vehicle</h3>
                        <p style="color:#5f6f80; line-height:1.8;">Have a question about our services or need help booking an appointment? Contact us using the details below or visit our service center.</p>

                        <div class="d-flex align-items-start mb-3 mt-4">
                            <div class="icon" style="width:46px; height:46px; min-width:46px; border-radius:10px; background:rgba(200,16,46,.1); color:var(--ac-red); display:flex; align-items:center; justify-content:center; margin-right:14px;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" viewBox="0 0 16 16"><path d="M8 16s6-5.686 6-10A6 6 0 0 0 2 6c0 4.314 6 10 6 10m0-7a3 3 0 1 1 0-6 3 3 0 0 1 0 6"/></svg>
                            </div>
                            <div>
                                <div style="font-weight:700; color:var(--ac-navy);">Address</div>
                                <div style="color:#5f6f80;">Vishrambag, Sangli<br />Taluka: Miraj, District: Sangli, Maharashtra</div>
                            </div>
                        </div>

                        <div class="d-flex align-items-start mb-3">
                            <div class="icon" style="width:46px; height:46px; min-width:46px; border-radius:10px; background:rgba(200,16,46,.1); color:var(--ac-red); display:flex; align-items:center; justify-content:center; margin-right:14px;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" viewBox="0 0 16 16"><path fill-rule="evenodd" d="M1.885.511a1.745 1.745 0 0 1 2.61.163L6.29 2.98c.329.423.445.974.315 1.494l-.547 2.19a.68.68 0 0 0 .178.643l2.457 2.457a.68.68 0 0 0 .644.178l2.189-.547a1.75 1.75 0 0 1 1.494.315l2.306 1.794c.829.645.905 1.87.163 2.611l-1.034 1.034c-.74.74-1.846 1.065-2.877.702a18.6 18.6 0 0 1-7.01-4.42 18.6 18.6 0 0 1-4.42-7.009c-.362-1.03-.037-2.137.703-2.877z"/></svg>
                            </div>
                            <div>
                                <div style="font-weight:700; color:var(--ac-navy);">Phone</div>
                                <div style="color:#5f6f80;">+91 00000 00000</div>
                            </div>
                        </div>

                        <div class="d-flex align-items-start mb-3">
                            <div class="icon" style="width:46px; height:46px; min-width:46px; border-radius:10px; background:rgba(200,16,46,.1); color:var(--ac-red); display:flex; align-items:center; justify-content:center; margin-right:14px;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" viewBox="0 0 16 16"><path d="M0 4a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2zm2-1a1 1 0 0 0-1 1v.217l7 4.2 7-4.2V4a1 1 0 0 0-1-1zm13 2.383-4.708 2.825L15 11.105zm-.034 6.876-5.64-3.471L8 9.583l-1.326-.795-5.64 3.47A1 1 0 0 0 2 13h12a1 1 0 0 0 .966-.741M1 11.105l4.708-2.897L1 5.383z"/></svg>
                            </div>
                            <div>
                                <div style="font-weight:700; color:var(--ac-navy);">Email</div>
                                <div style="color:#5f6f80;">support@autocare.com</div>
                            </div>
                        </div>

                        <div class="d-flex align-items-start">
                            <div class="icon" style="width:46px; height:46px; min-width:46px; border-radius:10px; background:rgba(200,16,46,.1); color:var(--ac-red); display:flex; align-items:center; justify-content:center; margin-right:14px;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" viewBox="0 0 16 16"><path d="M8 3.5a.5.5 0 0 0-1 0V9a.5.5 0 0 0 .252.434l3.5 2a.5.5 0 0 0 .496-.868L8 8.71z"/><path d="M8 16A8 8 0 1 0 8 0a8 8 0 0 0 0 16m7-8A7 7 0 1 1 1 8a7 7 0 0 1 14 0"/></svg>
                            </div>
                            <div>
                                <div style="font-weight:700; color:var(--ac-navy);">Working Hours</div>
                                <div style="color:#5f6f80;">Monday - Saturday: 9:00 AM - 8:00 PM<br />Sunday: Closed</div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-7">
                    <div class="ac-card h-100 p-0" style="overflow:hidden;">
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3818.2799318768407!2d74.57540259999999!3d16.862041400000003!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bc11926a4c0fced%3A0x7cdf205e0ed11e1!2sCOMPCARE%20IT%20SOLUTION!5e0!3m2!1sen!2sin!4v1784006975716!5m2!1sen!2sin" width="100%" height="100%" style="border:0; min-height:480px;" allowfullscreen="" loading="lazy" referrerpolicy="strict-origin-when-cross-origin"></iframe>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
