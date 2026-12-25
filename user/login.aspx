<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="user_login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-5 col-md-7">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Customer Login</h3>
                            <p>Sign in to book and manage your vehicle services.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="mb-3">
                                <label class="form-label">Email Address</label>
                                <asp:TextBox ID="txtname" runat="server" TextMode="Email" CssClass="form-control" placeholder="Enter your email"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password"></asp:TextBox>
                            </div>
                            <div class="d-grid gap-2 d-sm-flex mt-4">
                                <asp:Button ID="btnlogin" runat="server" Text="Login" OnClick="btnlogin_Click1" CssClass="btn btn-ac-primary" />
                                <asp:Button ID="btncancel" runat="server" Text="Cancel" OnClick="btncancel_Click" CssClass="btn btn-ac-outline" />
                            </div>
                            <div class="mt-4 text-center" style="color:#5f6f80;">
                                <asp:HyperLink ID="HyperLink8" runat="server" style="text-decoration:none; color:var(--ac-red); font-weight:600;">Forgot password?</asp:HyperLink>
                                <span class="mx-2">|</span>
                                <span>New here? </span>
                                <asp:HyperLink ID="HyperLink7" runat="server" NavigateUrl="~/user/registration.aspx" style="text-decoration:none; color:var(--ac-red); font-weight:600;">Create an account</asp:HyperLink>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
