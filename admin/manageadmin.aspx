<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="manageadmin.aspx.cs" Inherits="admin_manageadmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="ac-form-card">
                <div class="ac-form-header">
                    <h3>Manage Admin</h3>
                    <p>Add, update or delete admin accounts.</p>
                </div>
                <div class="ac-form-body">
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label">Admin ID</label>
                            <asp:TextBox ID="txtid" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Name</label>
                            <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Admin name"></asp:TextBox>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">Password</label>
                            <asp:TextBox ID="txtpass" runat="server" CssClass="form-control" placeholder="Password"></asp:TextBox>
                        </div>
                    </div>
                    <div class="d-flex gap-2 flex-wrap mt-4">
                        <asp:Button ID="btnadd" runat="server" OnClick="btnadd_Click" Text="Add New" CssClass="btn btn-ac-primary" />
                        <asp:Button ID="btnsave" runat="server" OnClick="btnsave_Click" Text="Save" CssClass="btn btn-ac-primary" />
                        <asp:Button ID="btnupdate" runat="server" OnClick="btnupdate_Click" Text="Update" CssClass="btn btn-ac-outline" />
                        <asp:Button ID="btndelete" runat="server" OnClick="btndelete_Click" Text="Delete" CssClass="btn btn-danger" />
                    </div>
                    <div class="ac-grid-wrap mt-4">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Adminid" DataSourceID="SqlDataSource1" ForeColor="#1f2d3d" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                            <AlternatingRowStyle BackColor="White" />
                            <Columns>
                                <asp:CommandField ShowSelectButton="True" />
                                <asp:BoundField DataField="Adminid" HeaderText="Admin ID" ReadOnly="True" SortExpression="Adminid" />
                                <asp:BoundField DataField="Adminname" HeaderText="Admin Name" SortExpression="Adminname" />
                                <asp:BoundField DataField="Password" HeaderText="Password" SortExpression="Password" />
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
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Admin]"></asp:SqlDataSource>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
