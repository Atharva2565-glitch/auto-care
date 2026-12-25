<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="dynamicdate.aspx.cs" Inherits="Report_Default" %><%@ Register assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" namespace="CrystalDecisions.Web" tagprefix="CR" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container ac-page-wrap">
        <div class="page-title-bar">
            <h2>Dynamic Date / City Report</h2>
            <p style="color:var(--ac-muted);">Search booking records by date range or by pickup address (city).</p>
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
        <div class="ac-grid-wrap">
            <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" />
        </div>
    </div>
</asp:Content>
