<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="payment.aspx.cs" Inherits="customer_payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-7 col-md-9">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Payment Details</h3>
                            <p>Select a payment mode to confirm your booking.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label class="form-label">Payment ID</label>
                                    <asp:Label ID="lblpayid" runat="server" CssClass="form-control-plaintext fw-bold"></asp:Label>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Payment Date</label>
                                    <asp:Label ID="lbldate" runat="server" CssClass="form-control-plaintext"></asp:Label>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Customer Name</label>
                                    <asp:Label ID="lblcustname" runat="server" CssClass="form-control-plaintext"></asp:Label>
                                </div>
                            </div>

                            <hr class="my-4" />
                            <h5 style="color:var(--ac-navy); font-weight:700;">Payment Summary</h5>
                            <div class="table-responsive mt-3">
                                <table class="table table-bordered align-middle mb-0">
                                    <tr>
                                        <td>Service Price</td>
                                        <td class="text-end fw-bold">Rs. <asp:Label ID="lblserprice" runat="server"></asp:Label></td>
                                    </tr>
                                    <tr>
                                        <td>GST</td>
                                        <td class="text-end"><asp:Label ID="lblgst" runat="server" Text="18"></asp:Label> %</td>
                                    </tr>
                                    <tr>
                                        <td>Discount</td>
                                        <td class="text-end"><asp:Label ID="lbldiscount" runat="server" Text="5"></asp:Label> %</td>
                                    </tr>
                                    <tr>
                                        <td>Shipping Charges (2% of service price)</td>
                                        <td class="text-end">Rs. <asp:Label ID="lblship" runat="server"></asp:Label></td>
                                    </tr>
                                    <tr>
                                        <td>Total</td>
                                        <td class="text-end fw-bold">Rs. <asp:Label ID="lbltotal" runat="server"></asp:Label></td>
                                    </tr>
                                    <tr class="table-active">
                                        <td><b>Net Amount</b></td>
                                        <td class="text-end"><b>Rs. <asp:Label ID="lblnet" runat="server"></asp:Label></b></td>
                                    </tr>
                                </table>
                            </div>

                            <div class="mt-4">
                                <label class="form-label">Select Payment Mode</label>
                                <asp:Label ID="lbltid" runat="server" Visible="False"></asp:Label>
                                <div class="form-check mb-2">
                                    <asp:RadioButton ID="rdCOD" runat="server" Text="COD (Cash On Delivery)" AutoPostBack="True" GroupName="a" OnCheckedChanged="rdCOD_CheckedChanged" />
                                </div>
                                <div class="form-check mb-2">
                                    <asp:RadioButton ID="rdUPI" runat="server" Text="UPI" AutoPostBack="True" GroupName="a" OnCheckedChanged="rdUPI_CheckedChanged" />
                                </div>
                                <div class="form-check mb-3">
                                    <asp:RadioButton ID="rdcard" runat="server" OnCheckedChanged="rdcard_CheckedChanged" Text="Card" GroupName="a" />
                                </div>
                                <asp:Image ID="Image2" runat="server" ImageUrl="~/images/QR code.jpeg" Width="150px" CssClass="img-thumbnail" Visible="False" />
                                <p class="mt-2" style="color:var(--ac-muted); font-size:14px;">Scan the QR code above for UPI payment (demo).</p>
                            </div>

                            <div class="mt-4">
                                <asp:Button ID="btnpay" runat="server" Text="Make a Payment" CssClass="btn btn-ac-primary" OnClick="btnpay_Click1" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
