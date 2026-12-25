<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="feedback.aspx.cs" Inherits="customer_feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-page-hero">
        <div class="container">
            <h1>Feedback</h1>
            <p>Share your experience and help us improve our service.</p>
        </div>
    </div>
    <section class="ac-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-7 col-md-9">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Feedback Form</h3>
                            <p>We value your feedback.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="mb-3">
                                <label class="form-label">Name</label>
                                <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Your name"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Email</label>
                                <asp:TextBox ID="txtemail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Your email"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Mobile</label>
                                <asp:TextBox ID="txtmobile" runat="server" TextMode="Number" CssClass="form-control" placeholder="Your mobile number"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label class="form-label d-block">Rating</label>
                                <div class="d-flex align-items-center gap-2">
                                    <asp:ImageButton ID="imgbtn1" runat="server" ImageUrl="~/images/emptystar.png" OnClick="imgbtn1_Click" Width="28px" AlternateText="1 star" />
                                    <asp:ImageButton ID="imgbtn2" runat="server" ImageUrl="~/images/emptystar.png" OnClick="imgbtn2_Click" Width="28px" AlternateText="2 stars" />
                                    <asp:ImageButton ID="imgbtn3" runat="server" ImageUrl="~/images/emptystar.png" OnClick="imgbtn3_Click" Width="28px" AlternateText="3 stars" />
                                    <asp:ImageButton ID="imgbtn4" runat="server" ImageUrl="~/images/emptystar.png" OnClick="imgbtn4_Click" Width="28px" AlternateText="4 stars" />
                                    <asp:ImageButton ID="imgbtn5" runat="server" ImageUrl="~/images/emptystar.png" OnClick="imgbtn5_Click" Width="28px" AlternateText="5 stars" />
                                    <asp:Label ID="Label2" runat="server" Text="Label" Visible="False"></asp:Label>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Message</label>
                                <asp:TextBox ID="txtmessage" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Write your feedback..."></asp:TextBox>
                            </div>
                            <div class="d-flex gap-2">
                                <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-ac-primary" OnClick="btnsubmit_Click" Text="Submit" />
                                <asp:Button ID="btnreset" runat="server" CssClass="btn btn-ac-outline" OnClick="btnreset_Click" Text="Reset" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
