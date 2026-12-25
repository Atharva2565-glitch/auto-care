<%@ Page Title="" Language="C#" MasterPageFile="~/customer/customer.master" AutoEventWireup="true" CodeFile="booking.aspx.cs" Inherits="customer_booking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-9 col-md-11">
                    <div class="ac-form-card">
                        <div class="ac-form-header">
                            <h3>Book a Service</h3>
                            <p>Confirm your cart services, pickup details and preferred service center.</p>
                        </div>
                        <div class="ac-form-body">
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label class="form-label">Title</label>
                                    <asp:DropDownList ID="DropDownList3" runat="server" CssClass="form-select">
                                        <asp:ListItem>Mr.</asp:ListItem>
                                        <asp:ListItem>Mrs.</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Name</label>
                                    <asp:TextBox ID="txtname" runat="server" Enabled="False" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Pickup ID</label>
                                    <asp:TextBox ID="txtpid" runat="server" Enabled="False" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Preferred Email</label>
                                    <asp:TextBox ID="txtemail" runat="server" TextMode="Email" Enabled="False" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Preferred Contact Number</label>
                                    <asp:TextBox ID="txtnumber" runat="server" TextMode="Number" Enabled="False" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Preferred Address</label>
                                    <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Enter pickup address"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Extra Details</label>
                                    <asp:TextBox ID="txtdetails" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Any specific issue with the vehicle?"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Preferred Service Center</label>
                                    <asp:DropDownList ID="DropDownList4" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="servicecenter" DataValueField="servicecenter" OnSelectedIndexChanged="DropDownList4_SelectedIndexChanged" CssClass="form-select"></asp:DropDownList>
                                    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [servicecenter] FROM [cart] WHERE ([Name] = @Name)">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="Name" SessionField="user" Type="String" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">Pickup Date</label>
                                    <asp:TextBox ID="txtdate" runat="server" Enabled="False" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">Pickup Time</label>
                                    <asp:TextBox ID="txttime" runat="server" Enabled="False" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="ac-grid-wrap mt-4">
                                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Name" DataSourceID="SqlDataSource1" ForeColor="#1f2d3d" GridLines="None">
                                    <AlternatingRowStyle BackColor="White" />
                                    <Columns>
                                        <asp:BoundField DataField="Name" HeaderText="Name" ReadOnly="True" SortExpression="Name" />
                                        <asp:BoundField DataField="scid" HeaderText="scid" SortExpression="scid" />
                                        <asp:BoundField DataField="servicename" HeaderText="Service Name" SortExpression="servicename" />
                                        <asp:BoundField DataField="charges" HeaderText="Charges (Rs.)" SortExpression="charges" />
                                        <asp:BoundField DataField="servicecenter" HeaderText="Service Center" SortExpression="servicecenter" />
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
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [cart] WHERE (([Name] = @Name) AND ([servicecenter] = @servicecenter))">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="Name" SessionField="user" Type="String" />
                                        <asp:SessionParameter Name="servicecenter" SessionField="SCName" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>

                            <div class="d-flex align-items-center gap-3 mt-4 flex-wrap">
                                <span style="font-size:18px; font-weight:700; color:var(--ac-navy);">Total: <asp:Label ID="lbltotal" runat="server" Text="Label"></asp:Label></span>
                                <asp:Button ID="btnbook" runat="server" OnClick="btnbook_Click" Text="Book Appointment" CssClass="btn btn-ac-primary" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
