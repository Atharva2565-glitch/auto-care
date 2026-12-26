<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="PickuprequestReport.aspx.cs" Inherits="Report_PickuprequestReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container ac-page-wrap">
        <div class="page-title-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <h2>Pickup Request Report</h2>
            <input type="button" value="Print Report" onclick="window.print()" class="btn btn-ac-primary no-print" />
        </div>
        <asp:Label ID="lblmsg" runat="server" CssClass="d-block mb-3" Visible="False"></asp:Label>
        <div class="ac-grid-wrap">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" CellPadding="4" ForeColor="#1f2d3d" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <FooterStyle BackColor="#0f1f33" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#0f1f33" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#e8eef4" ForeColor="#0f1f33" HorizontalAlign="Center" />
                <RowStyle BackColor="#f8fafc" ForeColor="#1f2d3d" />
                <SelectedRowStyle BackColor="#ffe1e6" Font-Bold="True" ForeColor="Navy" />
                <SortedAscendingCellStyle BackColor="#eef3f9" />
                <SortedAscendingHeaderStyle BackColor="#0f1f33" />
                <SortedDescendingCellStyle BackColor="#eef3f9" />
                <SortedDescendingHeaderStyle BackColor="#0f1f33" />
            </asp:GridView>
        </div>
        <p class="mt-3" style="color:var(--ac-muted); font-size:14px;">Report generated from the <b>Pickuprequest</b> table. Use Print Report to save/print this page.</p>
    </div>
</asp:Content>