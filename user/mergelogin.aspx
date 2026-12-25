<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="mergelogin.aspx.cs" Inherits="user_mergelogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="text-center mb-4">
                <h2 style="font-weight:800; color:var(--ac-navy);">Login</h2>
                <p style="color:#5f6f80;">Choose your account type to continue.</p>
            </div>
            <div class="row g-4 justify-content-center">
                <div class="col-lg-5 col-md-6">
                    <div class="ac-form-card h-100">
                        <div class="ac-form-header">
                            <h3>Customer Login</h3>
                            <p>Book and track your vehicle services.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="mb-3">
                                <label class="form-label">Name</label>
                                <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter your name"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                            </div>
                            <div class="d-flex gap-2 mt-4">
                                <asp:Button ID="btnlogin" runat="server" Text="Login" CssClass="btn btn-ac-primary" Width="120px" OnClick="btnlogin_Click" />
                                <asp:Button ID="btncancel" runat="server" Text="Cancel" CssClass="btn btn-ac-outline" Width="120px" OnClick="btncancel_Click" />
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-5 col-md-6">
                    <div class="ac-form-card h-100">
                        <div class="ac-form-header" style="background:linear-gradient(135deg, #0f1f33 0%, #294d73 100%);">
                            <h3>Service Center Login</h3>
                            <p>Manage services and customer bookings.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="mb-3">
                                <label class="form-label">Name</label>
                                <asp:TextBox ID="txtname1" runat="server" CssClass="form-control" placeholder="Enter service center name"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <asp:TextBox ID="txtpass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                            </div>
                            <div class="d-flex gap-2 mt-4">
                                <asp:Button ID="btnslogin" runat="server" Text="Login" CssClass="btn btn-ac-primary" Width="120px" OnClick="btnslogin_Click" />
                                <asp:Button ID="Button4" runat="server" Text="Cancel" CssClass="btn btn-ac-outline" Width="120px" OnClick="Button4_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
