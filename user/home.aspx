<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="user_home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- Hero Carousel -->
    <div class="ac-hero">
        <div id="acHeroCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel">
            <div class="carousel-indicators">
                <button type="button" data-bs-target="#acHeroCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                <button type="button" data-bs-target="#acHeroCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
                <button type="button" data-bs-target="#acHeroCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
            </div>
            <div class="carousel-inner">
                <div class="carousel-item active" data-bs-interval="5000">
                    <img src="../images/car%20painting.jpg" class="d-block w-100" alt="Auto Care service" />
                    <div class="ac-hero-caption">
                        <span class="kicker">Trusted Vehicle Care</span>
                        <h1>Complete Auto Care, <br />Under One Roof</h1>
                        <p>Book reliable maintenance and repair services from verified service centers near you.</p>
                        <a href="registration.aspx" class="btn btn-ac-primary btn-lg me-2">Get Started</a>
                        <a href="servicecenter.aspx" class="btn btn-light btn-lg" style="font-weight:700; border-radius:10px; padding:10px 24px;">Find a Center</a>
                    </div>
                </div>
                <div class="carousel-item" data-bs-interval="5000">
                    <img src="../images/car%20wash%202.jpg" class="d-block w-100" alt="Car wash and detailing" />
                    <div class="ac-hero-caption">
                        <span class="kicker">Professional Detailing</span>
                        <h1>Keep Your Car <br />Looking Its Best</h1>
                        <p>From wash and detailing to complete body care, we help your vehicle shine.</p>
                        <a href="servicecenter.aspx" class="btn btn-ac-primary btn-lg">Explore Services</a>
                    </div>
                </div>
                <div class="carousel-item" data-bs-interval="5000">
                    <img src="../images/car%20engine.jpg" class="d-block w-100" alt="Engine repair service" />
                    <div class="ac-hero-caption">
                        <span class="kicker">Expert Technicians</span>
                        <h1>Quality Repairs <br />You Can Rely On</h1>
                        <p>Skilled mechanics and transparent service for every repair, big or small.</p>
                        <a href="contactus.aspx" class="btn btn-ac-primary btn-lg">Contact Us</a>
                    </div>
                </div>
            </div>
            <button class="carousel-control-prev" type="button" data-bs-target="#acHeroCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#acHeroCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>

    <!-- Services Section -->
    <section class="ac-section">
        <div class="container">
            <div class="text-center mb-2">
                <span class="badge-soft">What We Offer</span>
            </div>
            <h2 class="ac-section-title text-center">Our Services</h2>
            <p class="ac-section-sub text-center mx-auto">Everything your vehicle needs, handled by trusted professionals with care and transparency.</p>
            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="ac-card">
                        <div class="icon">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" fill="currentColor" viewBox="0 0 16 16"><path d="M9.405 1.05c-.413-1.4-2.397-1.4-2.81 0l-.1.34a1.464 1.464 0 0 1-2.105.872l-.31-.17c-1.283-.698-2.686.705-1.987 1.987l.169.311c.446.82.023 1.841-.872 2.105l-.34.1c-1.4.413-1.4 2.397 0 2.81l.34.1a1.464 1.464 0 0 1 .872 2.105l-.17.31c-.698 1.283.705 2.686 1.987 1.987l.311-.169a1.464 1.464 0 0 1 2.105.872l.1.34c.413 1.4 2.397 1.4 2.81 0l.1-.34a1.464 1.464 0 0 1 2.105-.872l.31.17c1.283.698 2.686-.705 1.987-1.987l-.169-.311a1.464 1.464 0 0 1 .872-2.105l.34-.1c1.4-.413 1.4-2.397 0-2.81l-.34-.1a1.464 1.464 0 0 1-.872-2.105l.17-.31c.698-1.283-.705-2.686-1.987-1.987l-.311.169a1.464 1.464 0 0 1-2.105-.872zM8 10.93a2.929 2.929 0 1 1 0-5.86 2.929 2.929 0 0 1 0 5.858z"/></svg>
                        </div>
                        <h5>General Servicing</h5>
                        <p>Routine maintenance, oil changes, and inspections to keep your vehicle running smoothly and safely.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="ac-card">
                        <div class="icon">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" fill="currentColor" viewBox="0 0 16 16"><path d="M8.5 5.5a.5.5 0 0 0-1 0v3.362l-1.429 2.38a.5.5 0 1 0 .858.515l1.5-2.5A.5.5 0 0 0 8.5 9z"/><path d="M6.5 0a.5.5 0 0 0 0 1H7v1.07a7.001 7.001 0 0 0-3.273 12.474l-.602.602a.5.5 0 0 0 .707.708l.746-.746A6.97 6.97 0 0 0 8 16a6.97 6.97 0 0 0 3.422-.892l.746.746a.5.5 0 0 0 .707-.708l-.601-.602A7.001 7.001 0 0 0 9 2.07V1h.5a.5.5 0 0 0 0-1zm1.038 3.018a6 6 0 0 1 .924 0 6 6 0 1 1-.924 0M8 4a5 5 0 1 0 0 10A5 5 0 0 0 8 4"/></svg>
                        </div>
                        <h5>Engine &amp; Diagnostics</h5>
                        <p>Expert engine repairs and advanced diagnostics to identify and fix issues with precision.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="ac-card">
                        <div class="icon">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" fill="currentColor" viewBox="0 0 16 16"><path d="M8 16a2 2 0 0 0 2-2H6a2 2 0 0 0 2 2m.995-14.901a1 1 0 1 0-1.99 0A5 5 0 0 0 3 6c0 1.098-.5 6-2 7h14c-1.5-1-2-5.902-2-7 0-2.42-1.72-4.44-4.005-4.901"/></svg>
                        </div>
                        <h5>Denting &amp; Painting</h5>
                        <p>Professional dent removal and paintwork to restore your vehicle's look and finish.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="ac-card">
                        <div class="icon">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" fill="currentColor" viewBox="0 0 16 16"><path d="M2.5 2A1.5 1.5 0 0 0 1 3.5v1A1.5 1.5 0 0 0 2.5 6h1A1.5 1.5 0 0 0 5 4.5v-1A1.5 1.5 0 0 0 3.5 2zM2.5 8A1.5 1.5 0 0 0 1 9.5v1A1.5 1.5 0 0 0 2.5 12h1A1.5 1.5 0 0 0 5 10.5v-1A1.5 1.5 0 0 0 3.5 8zm7-6A1.5 1.5 0 0 0 8 3.5v1A1.5 1.5 0 0 0 9.5 6h1A1.5 1.5 0 0 0 12 4.5v-1A1.5 1.5 0 0 0 10.5 2zm0 6A1.5 1.5 0 0 0 8 9.5v1a1.5 1.5 0 0 0 1.5 1.5h1a1.5 1.5 0 0 0 1.5-1.5v-1A1.5 1.5 0 0 0 10.5 8z"/></svg>
                        </div>
                        <h5>Car Wash &amp; Detailing</h5>
                        <p>Thorough cleaning, polishing, and detailing to keep your car spotless inside and out.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="ac-card">
                        <div class="icon">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" fill="currentColor" viewBox="0 0 16 16"><path d="M8 1a2 2 0 0 1 2 2v4H6V3a2 2 0 0 1 2-2m3 6V3a3 3 0 0 0-6 0v4a2 2 0 0 0-2 2v5a2 2 0 0 0 2 2h6a2 2 0 0 0 2-2V9a2 2 0 0 0-2-2"/></svg>
                        </div>
                        <h5>Brake &amp; Safety</h5>
                        <p>Brake inspections, repairs, and safety checks to ensure your vehicle is road-ready.</p>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="ac-card">
                        <div class="icon">
                            <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" fill="currentColor" viewBox="0 0 16 16"><path d="M3.5 0a.5.5 0 0 1 .5.5V1h8V.5a.5.5 0 0 1 1 0V1h1a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2h1V.5a.5.5 0 0 1 .5-.5M1 4v10a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V4z"/></svg>
                        </div>
                        <h5>Easy Booking</h5>
                        <p>Schedule service appointments online at your convenience with quick confirmations.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Why Choose Us -->
    <section class="ac-section" style="background:#fff; border-top:1px solid #e9eef4; border-bottom:1px solid #e9eef4;">
        <div class="container">
            <div class="row align-items-center g-4">
                <div class="col-lg-6">
                    <span class="badge-soft">Why Choose Auto Care</span>
                    <h2 class="ac-section-title mt-3">Reliable service you can trust</h2>
                    <p style="color:#5a6a7a; line-height:1.9; margin-bottom:18px;">Auto Care connects vehicle owners with trusted service centers in and around Sangli. We make it simple to find the right service, book appointments, and keep your vehicle in top condition.</p>
                    <ul style="color:#3f4f61; line-height:2; padding-left:18px; margin-bottom:22px;">
                        <li>Verified service centers and skilled technicians</li>
                        <li>Transparent pricing and service details</li>
                        <li>Easy online booking and tracking</li>
                        <li>Customer-first support</li>
                    </ul>
                    <a href="aboutus.aspx" class="btn btn-ac-primary">Learn More About Us</a>
                </div>
                <div class="col-lg-6">
                    <img src="../images/car%20engine.jpg" alt="Auto service" class="img-fluid" style="border-radius:16px; box-shadow:0 10px 30px rgba(15,31,51,.15); width:100%; object-fit:cover; max-height:420px;" />
                </div>
            </div>
        </div>
    </section>

    <!-- CTA -->
    <section class="ac-section">
        <div class="container">
            <div style="background:linear-gradient(135deg, var(--ac-navy) 0%, #254a74 100%); color:#fff; border-radius:18px; padding:44px 36px;" class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                <div>
                    <h2 style="font-weight:800; margin:0 0 8px 0;">Ready to service your vehicle?</h2>
                    <p style="margin:0; color:#d7e6f7; font-size:17px;">Create an account and book your next service in minutes.</p>
                </div>
                <div>
                    <a href="registration.aspx" class="btn btn-ac-primary btn-lg">Register Now</a>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
