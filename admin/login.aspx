<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="admin_login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
            border-style: solid;
            border-width: 1px;
        }
        .auto-style2 {
            color: #FFFFFF;
            background-color: #003366;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <table align="center" cellpadding="4" cellspacing="1" class="auto-style1">
            <tr>
                <td colspan="2" style="font-weight: 700; font-size: x-large; text-align: center; background-color: #990000">Admin Login</td>
            </tr>
            <tr>
                <td>Name</td>
                <td>
                    <asp:TextBox ID="txtname" runat="server" Width="250px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Password</td>
                <td>
                    <asp:TextBox ID="txtpass" runat="server" TextMode="Password" Width="250px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; background-color: #FFFFFF">
                    <asp:Button ID="btnlogin" runat="server" Text="Login" Width="150px" CssClass="auto-style2" />
&nbsp;
                    <asp:Button ID="btncancel" runat="server" Text="Cancel" Width="150px" CssClass="auto-style2" />
                </td>
            </tr>
        </table>
    
    </div>
    </form>
</body>
</html>
