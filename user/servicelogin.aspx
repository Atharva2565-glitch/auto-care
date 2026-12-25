<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="servicelogin.aspx.cs" Inherits="user_servicelogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-5 col-md-7">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Service Center Login</h3>
                            <p>Sign in to manage your services and bookings.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="mb-3">
                                <label class="form-label">Name</label>
                                <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter service center name"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <asp:TextBox ID="txtpass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password"></asp:TextBox>
                            </div>
                            <div class="d-grid gap-2 d-sm-flex mt-4">
                                <asp:Button ID="btnlogin" runat="server" OnClick="Button1_Click" Text="Login" CssClass="btn btn-ac-primary" />
                                <asp:Button ID="btncancel" runat="server" Text="Cancel" OnClick="btncancel_Click" CssClass="btn btn-ac-outline" />
                            </div>
                            <div class="mt-4 text-center" style="color:#5f6f80;">
                                New service center?
                                <a href="serviceregistration.aspx" style="color:var(--ac-red); font-weight:600; text-decoration:none;">Register here</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
