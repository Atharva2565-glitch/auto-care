<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="editprofile.aspx.cs" Inherits="customer_editprofile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 col-md-10">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Edit Profile</h3>
                            <p>View and update your account details.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="table-responsive">
                                <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="Custid" DataSourceID="SqlDataSource1" CellPadding="6" ForeColor="#1f2d3d" GridLines="Horizontal" CssClass="table table-bordered align-middle w-100">
                                    <EditRowStyle BackColor="#162b45" Font-Bold="True" ForeColor="White" />
                                    <Fields>
                                        <asp:BoundField DataField="Custid" HeaderText="Customer ID" ReadOnly="True" SortExpression="Custid" />
                                        <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                                        <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                                        <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                                        <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                                        <asp:BoundField DataField="Password" HeaderText="Password" SortExpression="Password" />
                                        <asp:CommandField ButtonType="Button" ShowEditButton="True" />
                                    </Fields>
                                    <FooterStyle BackColor="#0f1f33" Font-Bold="True" ForeColor="White" />
                                    <HeaderStyle BackColor="#0f1f33" Font-Bold="True" ForeColor="White" />
                                    <PagerStyle BackColor="#e8eef4" ForeColor="#0f1f33" HorizontalAlign="Center" />
                                    <RowStyle BackColor="White" />
                                </asp:DetailsView>
                            </div>
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Customer]" Updatecommand="update customer set Name=@Name, Address=@Address,Mobile=@Mobile,Email=@Email,Password=@Password where Custid=@Custid"></asp:SqlDataSource>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
