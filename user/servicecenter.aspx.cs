using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class user_servicecenter : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnview_Click(object sender, EventArgs e)
    {
        Button btn = sender as Button;
        Session["ssinfo"] = btn.CommandArgument;
        Response.Redirect("~/user/login.aspx");
    }
}