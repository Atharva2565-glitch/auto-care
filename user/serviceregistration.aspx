<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="serviceregistration.aspx.cs" Inherits="user_serviceregistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-9 col-md-11">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Service Center Registration</h3>
                            <p>Register your service center to receive bookings and manage services.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="row g-4">
                                <div class="col-lg-8">
                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label class="form-label">Service Center ID</label>
                                            <asp:TextBox ID="txtid" runat="server" TextMode="Number" CssClass="form-control" placeholder="Enter ID"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Name</label>
                                            <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Service center name"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Password</label>
                                            <asp:TextBox ID="txtpass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Create password"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Mobile</label>
                                            <asp:TextBox ID="txtmobile" runat="server" TextMode="Number" CssClass="form-control" placeholder="Mobile number"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Location</label>
                                            <asp:TextBox ID="txtlocation" runat="server" CssClass="form-control" placeholder="City / area"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Email</label>
                                            <asp:TextBox ID="txtemail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Email address"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Opening Time</label>
                                            <asp:TextBox ID="txttime" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Closing Time</label>
                                            <asp:TextBox ID="txttime2" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Services Offered</label>
                                            <asp:TextBox ID="txtservice" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Describe services"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">Address</label>
                                            <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Full address"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4">
                                    <div class="p-3" style="background:#f7f9fc; border:1px solid #e6ebf2; border-radius:12px;">
                                        <label class="form-label">Service Center Image</label>
                                        <div class="mb-3 text-center" style="background:#fff; border:1px dashed #cfd8e3; border-radius:10px; padding:14px; min-height:180px; display:flex; align-items:center; justify-content:center;">
                                            <asp:Image ID="Image3" runat="server" CssClass="img-fluid" style="max-height:180px; border-radius:8px;" />
                                        </div>
                                        <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control mb-3" />
                                        <asp:Button ID="btnupload" runat="server" OnClick="btnupload_Click" Text="Upload Image" CssClass="btn btn-ac-outline w-100" />
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex gap-2 mt-4">
                                <asp:Button ID="btnsubmit" runat="server" OnClick="btnsubmit_Click" Text="Register" CssClass="btn btn-ac-primary" />
                                <asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" CssClass="btn btn-ac-outline" />
                            </div>
                            <div class="mt-4" style="color:#5f6f80;">
                                Already have an account?
                                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/user/servicelogin.aspx" style="color:var(--ac-red); font-weight:600; text-decoration:none;">Login here</asp:HyperLink>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
