<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="categoryspx.aspx.cs" Inherits="admin_categoryspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="ac-form-card">
                <div class="ac-form-header">
                    <h3>Manage Category</h3>
                    <p>Add, update or delete service categories.</p>
                </div>
                <div class="ac-form-body">
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label">ID</label>
                            <asp:TextBox ID="txtid" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Name</label>
                            <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Category name"></asp:TextBox>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">Image</label>
                            <asp:Image ID="Image2" runat="server" CssClass="img-thumbnail mb-2" Width="120px" />
                            <div class="d-flex gap-2 flex-wrap align-items-center">
                                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control w-auto" />
                                <asp:Button ID="btnupload" runat="server" OnClick="btnupload_Click" Text="Upload" CssClass="btn btn-ac-outline" />
                            </div>
                        </div>
                    </div>
                    <div class="d-flex gap-2 flex-wrap mt-4">
                        <asp:Button ID="btnadd" runat="server" OnClick="btnadd_Click" Text="Add New" CssClass="btn btn-ac-primary" />
                        <asp:Button ID="btnsave" runat="server" OnClick="btnsave_Click" Text="Save" CssClass="btn btn-ac-primary" />
                        <asp:Button ID="btnupdate" runat="server" OnClick="btnupdate_Click" Text="Update" CssClass="btn btn-ac-outline" />
                        <asp:Button ID="btndelete" runat="server" OnClick="btndelete_Click" Text="Delete" CssClass="btn btn-danger" />
                        <asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" CssClass="btn btn-ac-outline" />
                    </div>
                    <div class="ac-grid-wrap mt-4">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Id" DataSourceID="SqlDataSource2" ForeColor="#1f2d3d" GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                            <AlternatingRowStyle BackColor="White" />
                            <Columns>
                                <asp:CommandField ShowSelectButton="True" />
                                <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="True" SortExpression="Id" />
                                <asp:BoundField DataField="name" HeaderText="Name" SortExpression="name" />
                                <asp:BoundField DataField="image" HeaderText="Image" SortExpression="image" />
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
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [category]"></asp:SqlDataSource>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
