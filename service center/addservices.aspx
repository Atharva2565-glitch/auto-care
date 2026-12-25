<%@ Page Title="" Language="C#" MasterPageFile="~/service center/servicecenter.master" AutoEventWireup="true" CodeFile="addservices.aspx.cs" Inherits="service_center_addservices" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style3 {
            width: 60%;
            border-style: solid;
            border-width: 1px;
        }
        .auto-style4 {
            color: #FFFFFF;
            background-color: #1A2A3F;
        }
        .auto-style15 {
            background-color: #FFFFFF;
        }
        .auto-style16 {
            color: #000000;
            background-color: #FFFFFF;
        }
        .auto-style17 {
            color: #FFFFFF;
            background-color: #19293E;
        }
        .auto-style18 {
            color: #000000;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <br />
    <table align="center" cellpadding="4" class="auto-style3">
        <tr>
            <td colspan="2" style="font-weight: 700; font-size: x-large; text-align: center; background-color: #B81B1E">Add services</td>
        </tr>
        <tr>
            <td class="auto-style15">SCID</td>
            <td class="auto-style15">
                <asp:TextBox ID="txtid" runat="server" Width="250px" Enabled="False" TextMode="Number"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style15">Services</td>
            <td class="auto-style15">
                <asp:TextBox ID="txtsername" runat="server" Width="250px" TextMode="MultiLine" CssClass="auto-style18"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style15">Charges</td>
            <td class="auto-style15">
                <asp:TextBox ID="txtcharges" runat="server" TextMode="Number" Width="250px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style15">&nbsp;Service center name</td>
            <td class="auto-style15">
                <asp:TextBox ID="txtsercenname" runat="server" TextMode="MultiLine" Width="250px"  CssClass="auto-style18" Enabled="False"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="2" style="text-align: center" class="auto-style15">
                <asp:Button ID="btnadd" runat="server" CssClass="auto-style17" OnClick="btnadd_Click" Text="Add new" Width="150px" />
&nbsp;<asp:Button ID="btnsave" runat="server" CssClass="auto-style17" OnClick="btnsave_Click" Text="Save" Width="150px" />
&nbsp;<asp:Button ID="btnupdate" runat="server" CssClass="auto-style17" OnClick="btnupdate_Click" Text="Update" Width="150px" />
&nbsp;<asp:Button ID="btndelete" runat="server" CssClass="auto-style17" OnClick="btndelete_Click" Text="Delete" Width="150px" />
&nbsp;<asp:Button ID="btncancel" runat="server" CssClass="auto-style17" OnClick="btncancel_Click" Text="Cancel" Width="150px" />
            </td>
        </tr>
        <tr>
            <td colspan="2" class="auto-style15">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="scid" DataSourceID="SqlDataSource2" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" style="text-align: center" CellPadding="4" ForeColor="#333333" GridLines="None" CssClass="auto-style16">
                    <AlternatingRowStyle BackColor="White" />
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="scid" HeaderText="scid" ReadOnly="True" SortExpression="scid" />
                        <asp:BoundField DataField="servicename" HeaderText="servicename" SortExpression="servicename" />
                        <asp:BoundField DataField="charges" HeaderText="charges" SortExpression="charges" />
                        <asp:BoundField DataField="sercenname" HeaderText="sercenname" SortExpression="sercenname" />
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
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [service] WHERE ([sercenname] = @sercenname)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="txtsercenname" Name="sercenname" PropertyName="Text" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

