<%@ Page Title="" Language="C#" MasterPageFile="~/service center/servicecenter.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="service_center_home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-page-hero">
        <div class="container">
            <span class="kicker" style="background:var(--ac-red); color:#fff;">Service Center Panel</span>
            <h1 class="mt-3">Welcome to your workshop dashboard</h1>
            <p>Manage your services and customer bookings from one place.</p>
        </div>
    </div>
    <section class="ac-section">
        <div class="container">
            <div class="text-center mb-2"><span class="badge-soft">Quick Actions</span></div>
            <h2 class="ac-section-title text-center">What would you like to do?</h2>
            <p class="ac-section-sub text-center mx-auto">Add new services for customers, or process and update booking status.</p>
            <div class="row g-4 justify-content-center">
                <div class="col-lg-4 col-md-6">
                    <a href="addservices.aspx" style="text-decoration:none;">
                        <div class="ac-card h-100 text-center">
                            <div class="icon mx-auto"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M6 1a1 1 0 0 0-1 1v1H4a2 2 0 0 0-2 2v3m6-6a1 1 0 0 0-1 1v1h6V2a1 1 0 0 0-1-1zM0 13a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V6l-3-4H5a1 1 0 0 0-1 1v3H2a2 2 0 0 0-2 2zm4-1a1 1 0 1 1 2 0 1 1 0 0 1-2 0m5 0a1 1 0 1 1 2 0 1 1 0 0 1-2 0"/></svg></div>
                            <h5>Manage Services</h5>
                            <p>Add new services, update charges, or remove old services offered by your center.</p>
                        </div>
                    </a>
                </div>
                <div class="col-lg-4 col-md-6">
                    <a href="processbooking.aspx" style="text-decoration:none;">
                        <div class="ac-card h-100 text-center">
                            <div class="icon mx-auto"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M3.5 0a.5.5 0 0 1 .5.5V1h8V.5a.5.5 0 0 1 1 0V1h1a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V3a2 2 0 0 1-2-2h1V.5a.5.5 0 0 1 .5-.5M1 4v10a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V4z"/></svg></div>
                            <h5>Process Bookings</h5>
                            <p>View customer pickup requests and update the booking status (In Process / Completed).</p>
                        </div>
                    </a>
                </div>
                <div class="col-lg-4 col-md-6">
                    <a href="contactus.aspx" style="text-decoration:none;">
                        <div class="ac-card h-100 text-center">
                            <div class="icon mx-auto"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M1.5 0A1.5 1.5 0 0 0 0 1.5v2A1.5 1.5 0 0 0 1.5 5h13A1.5 1.5 0 0 0 16 3.5v-2A1.5 1.5 0 0 0 14.5 0zM0 8a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2zm1 2v3a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1v-3H1"/></svg></div>
                            <h5>Contact &amp; Support</h5>
                            <p>Address and contact details shown to customers on your center page.</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
