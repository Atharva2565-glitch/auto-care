<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="registration.aspx.cs" Inherits="user_registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-7 col-md-9">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Customer Registration</h3>
                            <p>Create your account to book and manage vehicle services.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Customer ID</label>
                                    <asp:TextBox ID="txtid" runat="server" CssClass="form-control" placeholder="Enter ID"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Full Name</label>
                                    <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter your name"></asp:TextBox>
                                </div>
                                <div class="col-12">
                                    <label class="form-label">Address</label>
                                    <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Enter your address"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Mobile Number</label>
                                    <asp:TextBox ID="txtmobile" runat="server" TextMode="Number" CssClass="form-control" placeholder="Enter mobile number"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Email Address</label>
                                    <asp:TextBox ID="txtemail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Enter email address"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Password</label>
                                    <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Create a password"></asp:TextBox>
                                </div>
                            </div>
                            <div class="d-flex gap-2 mt-4">
                                <asp:Button ID="btnsumit" runat="server" CssClass="btn btn-ac-primary" OnClick="btnsumit_Click" Text="Register" />
                                <asp:Button ID="btncancel" runat="server" CssClass="btn btn-ac-outline" OnClick="btncancel_Click" Text="Cancel" />
                            </div>
                            <div class="mt-4" style="color:#5f6f80;">
                                Already have an account?
                                <a href="login.aspx" style="color:var(--ac-red); font-weight:600; text-decoration:none;">Login here</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
