<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="services.aspx.cs" Inherits="customer_services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style13 {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style13">
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:DataList ID="DataList1" runat="server" DataKeyField="scid" DataSourceID="SqlDataSource1">
                    <ItemTemplate>
                        <table class="auto-style13">
                            <tr>
                                <td>
                                    <table class="auto-style13">
                                        <tr>
                                            <td rowspan="4">
                                                <asp:Image ID="Image2" runat="server" ImageUrl='<%# Eval("image") %>' Width="100px" />
                                            </td>
                                            <td>Name:<asp:Label ID="lblname" runat="server" Text='<%# Eval("sname") %>' Width="100px"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Address:<asp:Label ID="Label3" runat="server" Text='<%# Eval("saddress") %>'></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Time:<asp:Label ID="Label4" runat="server" Text='<%# Eval("stime") %>'></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Mobile:<asp:Label ID="Label5" runat="server" Text='<%# Eval("smobile") %>'></asp:Label>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td style="text-align: center">
                                    <asp:DataList ID="DataList2" runat="server" DataKeyField="scid" DataSourceID="SqlDataSource2">
                                        <ItemTemplate>
                                            <table class="w-100">
                                                <tr>
                                                    <td>Service name:<asp:Label ID="Label6" runat="server" Text='<%# Eval("servicename") %>'></asp:Label>
                                                    </td>
                                                    <td>Charges:<asp:Label ID="Label7" runat="server" Text='<%# Eval("charges") %>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <asp:Button ID="btnadd" runat="server"  Text="Add to cart" CommandArgument='<%# Eval("scid") %>' OnClick="btnadd_Click1" />
                                                    </td>
                                                </tr>
                                            </table>
                                            <br />
                                        </ItemTemplate>
                                    </asp:DataList>
                                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [service] WHERE ([sercenname] = @sercenname)">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="lblname" Name="sercenname" PropertyName="Text" Type="String" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </td>
                            </tr>
                        </table>
                    </ItemTemplate>
                </asp:DataList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Servicecenter] WHERE ([scid] = @scid)">
                    <SelectParameters>
                        <asp:SessionParameter Name="scid" SessionField="ssinfo" Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

