<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="dynamicdate.aspx.cs" Inherits="Report_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container ac-page-wrap">
        <div class="page-title-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <h2>Dynamic Date / City Report</h2>
                <p style="color:var(--ac-muted);">Search booking records by date range or by pickup address (city).</p>
            </div>
            <input type="button" value="Print Report" onclick="window.print()" class="btn btn-ac-primary no-print" />
        </div>

        <div class="row g-3 mb-4">
            <div class="col-md-6">
                <div class="ac-form-card h-100">
                    <div class="ac-form-body">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">From Date</label>
                                <asp:TextBox ID="txtfrom" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">To Date</label>
                                <asp:TextBox ID="TextBox3" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <asp:Button ID="btndate" runat="server" OnClick="btndate_Click" Text="Search by Date" CssClass="btn btn-ac-primary mt-3" />
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="ac-form-card h-100">
                    <div class="ac-form-body">
                        <label class="form-label">Pickup Address / City</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1" DataTextField="address" DataValueField="address" CssClass="form-select"></asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [address] FROM [pickuprequest]"></asp:SqlDataSource>
                        <asp:Button ID="btncitysearch" runat="server" OnClick="btncitysearch_Click" Text="Search by City" CssClass="btn btn-ac-primary mt-3" />
                    </div>
                </div>
            </div>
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
    </div>
</asp:Content>
