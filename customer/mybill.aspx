<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="mybill.aspx.cs" Inherits="customer_mybill" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="ac-form-card">
                <div class="ac-form-header">
                    <h3>My Bill</h3>
                    <p>Bills are generated only after payment is completed.</p>
                </div>
                <div class="ac-form-body">
                    <asp:Label ID="lblmsg" runat="server" CssClass="d-block mb-3" Visible="False"></asp:Label>
                    <div class="ac-grid-wrap">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" ForeColor="#1f2d3d" GridLines="None">
                            <AlternatingRowStyle BackColor="White" />
                            <Columns>
                                <asp:BoundField DataField="pickupid" HeaderText="Bill No" SortExpression="pickupid" />
                                <asp:BoundField DataField="custname" HeaderText="Customer" SortExpression="custname" />
                                <asp:BoundField DataField="servicecentername" HeaderText="Service Center" SortExpression="servicecentername" />
                                <asp:BoundField DataField="pickupdate" HeaderText="Pickup Date" SortExpression="pickupdate" />
                                <asp:BoundField DataField="total" HeaderText="Total (Rs.)" SortExpression="total" />
                            </Columns>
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
                    <p class="mt-3" style="color:var(--ac-muted); font-size:14px;">Only bookings with a completed payment appear here. Unpaid bookings do not generate a bill.</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
