<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="payment.aspx.cs" Inherits="customer_payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style13 {
            font-weight: normal;
            font-size: x-large;
            text-align: left;
        }
        .auto-style14 {
            font-weight: normal;
            font-size: x-large;
        }
        .auto-style16 {
            font-weight: normal;
            text-align: center;
        }
        .auto-style17 {
            text-align: left;
            font-weight: normal;
        }
        .auto-style18 {
            font-weight: normal;
        }
        .auto-style19 {
            text-align: left;
            font-weight: normal;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="4" cellspacing="1" class="auto-style9">
        <tr>
            <td colspan="2">Payment Details</td>
        </tr>
        <tr>
            <td class="auto-style13">Payment ID:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <br />
                Payment Date:&nbsp;&nbsp; &nbsp;&nbsp;
                <br />
                Customer Name:&nbsp;
                </td>
            <td class="auto-style13">
                <asp:Label ID="lblpayid" runat="server"></asp:Label>
                <br />
                <asp:Label ID="lbldate" runat="server"></asp:Label>
                <br />
                <asp:Label ID="lblcustname" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td colspan="2">Billing Details</td>
        </tr>
        <tr>
            <td class="auto-style19">&nbsp;Service Price:&nbsp;
            </td>
            <td class="auto-style17">
                <asp:Label ID="lblserprice" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style19">&nbsp;GST:&nbsp;
            </td>
            <td class="auto-style17">
                <asp:Label ID="lblgst" runat="server" Text="18"></asp:Label>
                %</td>
        </tr>
        <tr>
            <td class="auto-style19">&nbsp;Discount:&nbsp;
            </td>
            <td class="auto-style17">
                <asp:Label ID="lbldiscount" runat="server" Text="5"></asp:Label>
                %</td>
        </tr>
        <tr>
            <td class="auto-style19">Shipping Charges<br />
                (2% of service price):&nbsp;
            </td>
            <td class="auto-style17">
                <asp:Label ID="lblship" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-start"><span class="auto-style16">Total</span><span class="auto-style18">:</span>&nbsp;
                </td>
            <td class="text-center">
                <asp:Label ID="lbltotal" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-start"><span class="auto-style16">Net Amount:&nbsp; </span>
            </td>
            <td class="text-center"><span class="auto-style16">Rs.</span><asp:Label ID="lblnet" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-start" colspan="2"><span class="auto-style14">Select Payment Mode:<asp:Label ID="lbltid" runat="server" Visible="False"></asp:Label>
                <br />
                <asp:RadioButton ID="rdCOD" runat="server" Text="COD(Cash On Delivery)" AutoPostBack="True" GroupName="a" OnCheckedChanged="rdCOD_CheckedChanged" />
                <asp:RadioButton ID="rdUPI" runat="server" Text="UPI" AutoPostBack="True" GroupName="a" OnCheckedChanged="rdUPI_CheckedChanged" />
                &nbsp;
                </span>
                <asp:RadioButton ID="rdcard" runat="server" OnCheckedChanged="rdcard_CheckedChanged" Text="Card" GroupName="a" />
                <br />
                <asp:Image ID="Image2" runat="server" ImageUrl="~/images/QR code.jpeg" Width="150px" />
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:Button ID="btnpay" runat="server"  Text="Make a Payment" Width="250px" OnClick="btnpay_Click1"  />
            </td>
        </tr>
    </table>
</asp:Content>

