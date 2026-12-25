<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="success.aspx.cs" Inherits="customer_success" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style13 {
            width: 60%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style13">
        <tr>
            <td>
                <asp:Label ID="lblmessage" runat="server"></asp:Label>
            </td>
        </tr>
    </table>
</asp:Content>

