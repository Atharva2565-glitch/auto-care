<%@ Page Title="" Language="C#" MasterPageFile="~/service center/servicecenter.master" AutoEventWireup="true" CodeFile="processbooking.aspx.cs" Inherits="service_center_processbooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="5" class="w-100">
        <tr>
            <td style="font-weight: 700; text-align: center; font-size: x-large">Process Booking</td>
        </tr>
        <tr>
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="pickupid" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="pickupid" HeaderText="pickupid" ReadOnly="True" SortExpression="pickupid" />
                        <asp:BoundField DataField="custname" HeaderText="custname" SortExpression="custname" />
                        <asp:BoundField DataField="email" HeaderText="email" SortExpression="email" />
                        <asp:BoundField DataField="address" HeaderText="address" SortExpression="address" />
                        <asp:BoundField DataField="contact" HeaderText="contact" SortExpression="contact" />
                        <asp:BoundField DataField="extradetails" HeaderText="extradetails" SortExpression="extradetails" />
                        <asp:BoundField DataField="servicecentername" HeaderText="servicecentername" SortExpression="servicecentername" />
                        <asp:BoundField DataField="pickupdate" HeaderText="pickupdate" SortExpression="pickupdate" />
                        <asp:BoundField DataField="pickuptime" HeaderText="pickuptime" SortExpression="pickuptime" />
                        <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                        <asp:BoundField DataField="total" HeaderText="total" SortExpression="total" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [pickuprequest]"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="text-start">PIckup ID:<asp:Label ID="lblpickupid" runat="server"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Total Amount:<asp:Label ID="lbltotalamount" runat="server"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Status:<asp:Label ID="lblstatus" runat="server"></asp:Label>
&nbsp;&nbsp; Details:<asp:DropDownList ID="DropDownList1" runat="server">
                    <asp:ListItem>In process</asp:ListItem>
                    <asp:ListItem>Pending</asp:ListItem>
                    <asp:ListItem>Complete</asp:ListItem>
                    <asp:ListItem>Confirmed</asp:ListItem>
                </asp:DropDownList>
&nbsp;&nbsp;
                <asp:Button ID="btnupdate" runat="server"  Text="Update" OnClick="btnupdate_Click" />
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblcustname" runat="server" Visible="False"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="lblemail" runat="server" Visible="False"></asp:Label>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="lblpstatus" runat="server" Visible="False"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="lblnetamount" runat="server" Visible="False"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="lblpayid" runat="server" Visible="False"></asp:Label>
            </td>
        </tr>
    </table>
</asp:Content>

