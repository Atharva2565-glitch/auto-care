<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="Adminlogin.aspx.cs" Inherits="admin_login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-5 col-md-7">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Admin Login</h3>
                            <p>Sign in to manage centers, categories and reports.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="mb-3">
                                <label class="form-label">Admin Name</label>
                                <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter admin name"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                            </div>
                            <div class="d-grid gap-2 d-sm-flex mt-4">
                                <asp:Button ID="btnlogin" runat="server" OnClick="btnsubmit_Click" Text="Login" CssClass="btn btn-ac-primary" />
                                <asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" CssClass="btn btn-ac-outline" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
