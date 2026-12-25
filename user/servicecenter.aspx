<%@ Page Title="" Language="C#" MasterPageFile="~/user/user.master" AutoEventWireup="true" CodeFile="servicecenter.aspx.cs" Inherits="user_servicecenter" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-page-hero">
        <div class="container">
            <h1>Service Centers</h1>
            <p>Find trusted vehicle service centers near you.</p>
        </div>
    </div>
    <section class="ac-section">
        <div class="container">
            <div class="row g-4">
                <div class="col-12">
                    <asp:DataList ID="DataList1" runat="server" DataKeyField="scid" DataSourceID="SqlDataSource1" RepeatLayout="Flow" Width="100%">
                        <ItemTemplate>
                            <div class="ac-list-card">
                                <asp:Image ID="Image3" runat="server" ImageUrl='<%# Eval("image") %>' AlternateText="Service center" />
                                <div class="meta">
                                    <h5><asp:Label ID="lblname" runat="server" Text='<%# Eval("sname") %>'></asp:Label></h5>
                                    <p><span class="label">Address:</span> <asp:Label ID="Label2" runat="server" Text='<%# Eval("saddress") %>'></asp:Label></p>
                                    <p><span class="label">Time:</span> <asp:Label ID="Label3" runat="server" Text='<%# Eval("stime") %>'></asp:Label></p>
                                    <p class="mb-0"><span class="label">Mobile:</span> <asp:Label ID="Label4" runat="server" Text='<%# Eval("smobile") %>'></asp:Label></p>
                                </div>
                                <div>
                                    <asp:Button ID="btnview" runat="server" Text="View More" CssClass="btn btn-ac-primary" CommandArgument='<%# Eval("image") %>' OnClick="btnview_Click" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:DataList>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Servicecenter]"></asp:SqlDataSource>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
