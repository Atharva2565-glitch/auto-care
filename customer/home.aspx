<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="customer_home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-hero">
        <div id="acCustomerCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel">
            <div class="carousel-indicators">
                <button type="button" data-bs-target="#acCustomerCarousel" data-bs-slide-to="0" class="active" aria-current="true"></button>
                <button type="button" data-bs-target="#acCustomerCarousel" data-bs-slide-to="1"></button>
                <button type="button" data-bs-target="#acCustomerCarousel" data-bs-slide-to="2"></button>
            </div>
            <div class="carousel-inner">
                <div class="carousel-item active" data-bs-interval="5000">
                    <img src="../images/car%20painting.jpg" class="d-block w-100" alt="Auto Care" />
                    <div class="ac-hero-caption">
                        <span class="kicker">Welcome Back</span>
                        <h1>Your Vehicle,<br />Our Priority</h1>
                        <p>Book services, track appointments, and manage everything in one place.</p>
                        <a href="booking.aspx" class="btn btn-ac-primary btn-lg me-2">Book a Service</a>
                        <a href="searchservices.aspx" class="btn btn-light btn-lg" style="font-weight:700; border-radius:10px; padding:10px 24px;">Find Centers</a>
                    </div>
                </div>
                <div class="carousel-item" data-bs-interval="5000">
                    <img src="../images/car%20wash%202.jpg" class="d-block w-100" alt="Car wash" />
                    <div class="ac-hero-caption">
                        <span class="kicker">Professional Care</span>
                        <h1>Quality Service,<br />Every Time</h1>
                        <p>Choose from trusted service centers and get the care your car deserves.</p>
                        <a href="searchservices.aspx" class="btn btn-ac-primary btn-lg">Explore Services</a>
                    </div>
                </div>
                <div class="carousel-item" data-bs-interval="5000">
                    <img src="../images/car%20engine.jpg" class="d-block w-100" alt="Engine service" />
                    <div class="ac-hero-caption">
                        <span class="kicker">Expert Technicians</span>
                        <h1>Reliable Repairs,<br />Real Peace of Mind</h1>
                        <p>From routine maintenance to major repairs, we've got you covered.</p>
                        <a href="booking.aspx" class="btn btn-ac-primary btn-lg">Book Now</a>
                    </div>
                </div>
            </div>
            <button class="carousel-control-prev" type="button" data-bs-target="#acCustomerCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#acCustomerCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>

    <section class="ac-section">
        <div class="container">
            <div class="text-center mb-2"><span class="badge-soft">Quick Actions</span></div>
            <h2 class="ac-section-title text-center">What would you like to do?</h2>
            <p class="ac-section-sub text-center mx-auto">Manage your vehicle services quickly from your dashboard.</p>
            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <a href="searchservices.aspx" style="text-decoration:none;">
                        <div class="ac-card h-100">
                            <div class="icon"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001q.044.06.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1 1 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0"/></svg></div>
                            <h5>Find a Service Center</h5>
                            <p>Browse trusted service centers and view details, timings, and contact info.</p>
                        </div>
                    </a>
                </div>
                <div class="col-lg-4 col-md-6">
                    <a href="booking.aspx" style="text-decoration:none;">
                        <div class="ac-card h-100">
                            <div class="icon"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M3.5 0a.5.5 0 0 1 .5.5V1h8V.5a.5.5 0 0 1 1 0V1h1a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2h1V.5a.5.5 0 0 1 .5-.5M1 4v10a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V4z"/></svg></div>
                            <h5>Book a Service</h5>
                            <p>Schedule a pickup or appointment with your preferred service center.</p>
                        </div>
                    </a>
                </div>
                <div class="col-lg-4 col-md-6">
                    <a href="mybill.aspx" style="text-decoration:none;">
                        <div class="ac-card h-100">
                            <div class="icon"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M1.5 0A1.5 1.5 0 0 0 0 1.5v2A1.5 1.5 0 0 0 1.5 5h13A1.5 1.5 0 0 0 16 3.5v-2A1.5 1.5 0 0 0 14.5 0zm1 2h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1m9.927.427A.25.25 0 0 1 12.604 2h.792a.25.25 0 0 1 .177.427l-.396.396a.25.25 0 0 1-.354 0zM0 8a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2z"/></svg></div>
                            <h5>View My Bills</h5>
                            <p>Check your service history and billing details in one place.</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
