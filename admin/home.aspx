<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="admin_home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container ac-page-wrap">
        <div class="page-title-bar">
            <h2>Admin Dashboard</h2>
            <p style="color:var(--ac-muted);">Platform overview — users, centers, services and feedback from the database.</p>
        </div>
        <div class="row g-4 mb-4">
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="dashboard-card">
                    <div class="stat-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" fill="currentColor" viewBox="0 0 16 16"><path d="M7 14s-1 0-1-1 1-4 5-4 5 3 5 4-1 1-1 1zm4-6a3 3 0 1 0 0-6 3 3 0 0 0 0 6m-5.784 6A2.24 2.24 0 0 1 5 13c0-1.355.68-2.75 1.936-3.72A6.3 6.3 0 0 0 5 9c-4 0-5 3-5 4s1 1 1 1zM4.5 8a2.5 2.5 0 1 0 0-5 2.5 2.5 0 0 0 0 5"/></svg>
                    </div>
                    <h5>Users</h5>
                    <asp:Label runat="server" ID="lblusers" CssClass="stat-value d-block"></asp:Label>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="dashboard-card">
                    <div class="stat-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" fill="currentColor" viewBox="0 0 16 16"><path d="M14.763.075A.5.5 0 0 1 15 .5v15a.5.5 0 0 1-.5.5h-3a.5.5 0 0 1-.5-.5V14h-1v1.5a.5.5 0 0 1-.5.5h-9a.5.5 0 0 1-.5-.5V10a.5.5 0 0 1 .342-.474L6 7.64V4.5a.5.5 0 0 1 .276-.447l8-4a.5.5 0 0 1 .487.022M6 8.694 1 10.36V15h5zM7 15h2v-1.5a.5.5 0 0 1 .5-.5h2a.5.5 0 0 1 .5.5V15h2V1.309l-7 3.5z"/></svg>
                    </div>
                    <h5>Service Centers</h5>
                    <asp:Label runat="server" ID="lblsercen" CssClass="stat-value d-block"></asp:Label>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="dashboard-card">
                    <div class="stat-icon">
                        <asp:Image ID="Image2" runat="server" ImageUrl="~/images/services icon.png" Width="34px" />
                    </div>
                    <h5>Services</h5>
                    <asp:Label runat="server" ID="lblservices" CssClass="stat-value d-block"></asp:Label>
                </div>
            </div>
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="dashboard-card">
                    <div class="stat-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" fill="currentColor" viewBox="0 0 16 16"><path d="M3.612 15.443c-.386.198-.824-.149-.746-.592l.83-4.73L.173 6.765c-.329-.314-.158-.888.283-.95l4.898-.696L7.538.792c.197-.39.73-.39.927 0l2.184 4.327 4.898.696c.441.062.612.636.282.95-3.522 3.356.83 4.73c.078.443-.36.79-.746.592L8 13.187l-4.389 2.256z"/></svg>
                    </div>
                    <h5>Feedback</h5>
                    <asp:Label runat="server" ID="lblfeedback" CssClass="stat-value d-block"></asp:Label>
                </div>
            </div>
        </div>

        <h3 style="color:var(--ac-navy); font-weight:800;" class="mb-3">Quick Links</h3>
        <div class="row g-4 mb-4">
            <div class="col-lg-4 col-md-6">
                <a href="../Report/BookingReport.aspx" style="text-decoration:none;">
                    <div class="ac-card h-100 text-center">
                        <div class="icon mx-auto"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M14 14V4.5L8.5 8 14 11.5zM3.5 2a.5.5 0 0 0-.5.5v11a.5.5 0 0 0 .5.5H17a.5.5 0 0 0 .5-.5v-11a.5.5 0 0 0-.5-.5zM16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0"/></svg></div>
                        <h5>Reports</h5>
                        <p>Booking, payment, customer and other record reports (printable).</p>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6">
                <a href="categoryspx.aspx" style="text-decoration:none;">
                    <div class="ac-card h-100 text-center">
                        <div class="icon mx-auto"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M1 3.5A1.5 1.5 0 0 1 2.5 2h11A1.5 1.5 0 0 1 15 3.5v9a1.5 1.5 0 0 1-1.5 1.5h-11A1.5 1.5 0 0 1 1 12.5zm1.5-.5a.5.5 0 0 0-.5.5v9a.5.5 0 0 0 .5.5h11a.5.5 0 0 0 .5-.5v-9a.5.5 0 0 0-.5-.5zM8 5.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5M6 8a2 2 0 1 1 4 0 2 2 0 0 1-4 0"/></svg></div>
                        <h5>Manage Categories</h5>
                        <p>Add, update or delete service categories with images.</p>
                    </div>
                </a>
            </div>
            <div class="col-lg-4 col-md-6">
                <a href="manageadmin.aspx" style="text-decoration:none;">
                    <div class="ac-card h-100 text-center">
                        <div class="icon mx-auto"><svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16"><path d="M8 8a3 3 0 1 0 0-6 3 3 0 0 0 0 6m2-3a2 2 0 1 1-4 0 2 2 0 0 1 4 0m4 8c0 1-1 1-1 1H3s-1 0-1-1 1-4 6-4 6 3 6 4m-1 1h-6v-1h6z"/></svg></div>
                        <h5>Manage Admins</h5>
                        <p>Create or remove admin accounts for the panel.</p>
                    </div>
                </a>
            </div>
        </div>
    </div>
</asp:Content>
