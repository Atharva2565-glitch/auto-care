<%@ Page Title="" Language="C#" MasterPageFile="~/service center/servicecenter.master" AutoEventWireup="true" CodeFile="addservices.aspx.cs" Inherits="service_center_addservices" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="ac-auth-wrap">
        <div class="container">
            <div class="ac-form-card">
                <div class="ac-form-header">
                    <h3>Add Services</h3>
                    <p>Manage the services offered by your center.</p>
                </div>
                <div class="ac-form-body">
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label">SCID</label>
                            <asp:TextBox ID="txtid" runat="server" Enabled="False" TextMode="Number" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">Service Name</label>
                            <asp:TextBox ID="txtsername" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Enter service name"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Charges (Rs.)</label>
                            <asp:TextBox ID="txtcharges" runat="server" TextMode="Number" CssClass="form-control" placeholder="Enter charges"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Service Center Name</label>
                            <asp:TextBox ID="txtsercenname" runat="server" TextMode="MultiLine" Rows="2" Enabled="False" CssClass="form-control"></asp:TextBox>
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
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="scid" DataSourceID="SqlDataSource2" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" CellPadding="4" ForeColor="#1f2d3d" GridLines="None">
                            <AlternatingRowStyle BackColor="White" />
                            <Columns>
                                <asp:CommandField ShowSelectButton="True" />
                                <asp:BoundField DataField="scid" HeaderText="SCID" ReadOnly="True" SortExpression="scid" />
                                <asp:BoundField DataField="servicename" HeaderText="Service Name" SortExpression="servicename" />
                                <asp:BoundField DataField="charges" HeaderText="Charges (Rs.)" SortExpression="charges" />
                                <asp:BoundField DataField="sercenname" HeaderText="Service Center" SortExpression="sercenname" />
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
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [service] WHERE ([sercenname] = @sercenname)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="txtsercenname" Name="sercenname" PropertyName="Text" Type="String" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
