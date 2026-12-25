<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="cancel.aspx.cs" Inherits="customer_cancel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
     <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="text-align:center; padding:50px;">

        <h2>Payment Cancelled</h2>

        <p>Your payment process was cancelled.</p>

        <p>Please try again to complete your booking.</p>

        <a href="payment.aspx"
           style="background:#dc3545; color:white; padding:12px 30px;
           text-decoration:none; border-radius:6px;">
           Try Again
        </a>

    </div>
</asp:Content>

