<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="manageadmin.aspx.cs" Inherits="admin_manageadmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style3 {
            width: 60%;
            border-style: solid;
            border-width: 1px;
        }
        .auto-style4 {
            color: #FFFFFF;
            background-color: #19293E;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="4" cellspacing="1" class="auto-style3">
        <tr>
            <td colspan="2" style="font-weight: 700; font-size: x-large; text-align: center">Manage Admin</td>
        </tr>
        <tr>
            <td>AdminID</td>
            <td>
                <asp:TextBox ID="txtid" runat="server" Width="250px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname" runat="server" Width="250px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Password</td>
            <td>
                <asp:TextBox ID="txtpass" runat="server" Width="250px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="2" style="text-align: center">
                <asp:Button ID="btnadd" runat="server" CssClass="auto-style4" OnClick="btnadd_Click" Text="Add new" Width="150px" />
&nbsp;
                <asp:Button ID="btnsave" runat="server" CssClass="auto-style4" OnClick="btnsave_Click" Text="Save" Width="150px" />
&nbsp;
                <asp:Button ID="btnupdate" runat="server" CssClass="auto-style4" OnClick="btnupdate_Click" Text="Update" Width="150px" />
&nbsp;
                <asp:Button ID="btndelete" runat="server" CssClass="auto-style4" OnClick="btndelete_Click" Text="Dalete" Width="150px" />
&nbsp;
                
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Adminid" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <AlternatingRowStyle BackColor="White" />
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="Adminid" HeaderText="Adminid" ReadOnly="True" SortExpression="Adminid" />
                        <asp:BoundField DataField="Adminname" HeaderText="Adminname" SortExpression="Adminname" />
                        <asp:BoundField DataField="Password" HeaderText="Password" SortExpression="Password" />
                    </Columns>
                    <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
                    <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                    <SortedAscendingCellStyle BackColor="#FDF5AC" />
                    <SortedAscendingHeaderStyle BackColor="#4D0000" />
                    <SortedDescendingCellStyle BackColor="#FCF6C0" />
                    <SortedDescendingHeaderStyle BackColor="#820000" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Admin]"></asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

