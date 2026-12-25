using System;
using System.Web.UI;

public partial class customer_success : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        lblmessage.Text = "<b style='font-size:x-large; color:green;'>Payment Successful!</b><br/><br/>Your booking is confirmed. Thank you for using Auto Care.<br/><br/><a href='mybill.aspx'>View My Bill</a> | <a href='home.aspx'>Go to Home</a>";
    }
}
