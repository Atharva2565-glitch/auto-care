<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="categoryspx.aspx.cs" Inherits="admin_categoryspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table cellpadding="4" cellspacing="1" class="auto-style1">
        <tr>
            <td colspan="3" style="font-weight: 700; font-size: x-large; text-align: center; background-color: #BA1A1D;">Manage Category</td>
        </tr>
        <tr>
            <td>ID</td>
            <td>
                <asp:TextBox ID="txtid" runat="server"></asp:TextBox>
            </td>
            <td rowspan="2">
                <asp:Image ID="Image2" runat="server" />
                <br />
                <br />
                <asp:FileUpload ID="FileUpload1" runat="server" />
                <br />
                <asp:Button ID="btnupload" runat="server" BackColor="#19293E" ForeColor="White" OnClick="btnupload_Click" Text="Upload" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="3" style="text-align: center">
                <asp:Button ID="btnadd" runat="server" BackColor="#19293E" ForeColor="White" OnClick="btnadd_Click" Text="Add new" Width="150px" />
&nbsp;
                <asp:Button ID="btnsave" runat="server" BackColor="#19293E" ForeColor="White" OnClick="btnsave_Click" Text="Save" Width="150px" />
&nbsp;
                <asp:Button ID="btnupdate" runat="server" BackColor="#19293E" ForeColor="White" OnClick="btnupdate_Click" Text="Update" Width="150px" />
&nbsp;
                <asp:Button ID="btndelete" runat="server" BackColor="#19293E" ForeColor="White" OnClick="btndelete_Click" Text="Delete" Width="150px" />
&nbsp;
                <asp:Button ID="btncancel" runat="server" BackColor="#19293E" ForeColor="White" OnClick="btncancel_Click" Text="Cancel" Width="150px" />
            </td>
        </tr>
        <tr>
            <td colspan="3">
                &nbsp;<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Id" DataSourceID="SqlDataSource2" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <AlternatingRowStyle BackColor="White" />
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="True" SortExpression="Id" />
                        <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                        <asp:BoundField DataField="image" HeaderText="image" SortExpression="image" />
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
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [category]"></asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

