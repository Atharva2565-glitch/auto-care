<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="services.aspx.cs" Inherits="customer_services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container ac-page-wrap">
        <div class="page-title-bar">
            <h2>Center Services</h2>
            <p style="color:var(--ac-muted);">Choose a service and add it to your cart, then book your appointment.</p>
        </div>
        <asp:DataList ID="DataList1" runat="server" DataKeyField="scid" DataSourceID="SqlDataSource1" RepeatDirection="Horizontal" RepeatColumns="1">
            <ItemTemplate>
                <div class="ac-list-card">
                    <asp:Image ID="Image2" runat="server" ImageUrl='<%# Eval("image") %>' />
                    <div class="meta">
                        <h5><asp:Label ID="lblname" runat="server" Text='<%# Eval("sname") %>'></asp:Label></h5>
                        <p><span class="label">Address:</span> <asp:Label ID="Label3" runat="server" Text='<%# Eval("saddress") %>'></asp:Label></p>
                        <p><span class="label">Time:</span> <asp:Label ID="Label4" runat="server" Text='<%# Eval("stime") %>'></asp:Label></p>
                        <p><span class="label">Mobile:</span> <asp:Label ID="Label5" runat="server" Text='<%# Eval("smobile") %>'></asp:Label></p>
                    </div>
                </div>
                <div class="ac-grid-wrap mb-4">
                    <asp:DataList ID="DataList2" runat="server" DataKeyField="scid" DataSourceID="SqlDataSource2">
                        <ItemTemplate>
                            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 py-2 px-2" style="border-bottom:1px solid #edf1f5;">
                                <span><b><asp:Label ID="Label6" runat="server" Text='<%# Eval("servicename") %>'></asp:Label></b></span>
                                <span>Charges: <b>Rs. <asp:Label ID="Label7" runat="server" Text='<%# Eval("charges") %>'></asp:Label></b></span>
                                <asp:Button ID="btnadd" runat="server" Text="Add to Cart" CommandArgument='<%# Eval("scid") %>' OnClick="btnadd_Click1" CssClass="btn btn-ac-primary btn-sm" />
                            </div>
                        </ItemTemplate>
                    </asp:DataList>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [service] WHERE ([sercenname] = @sercenname)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="lblname" Name="sercenname" PropertyName="Text" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </div>
            </ItemTemplate>
        </asp:DataList>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Servicecenter] WHERE ([scid] = @scid)">
            <SelectParameters>
                <asp:SessionParameter Name="scid" SessionField="ssinfo" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
