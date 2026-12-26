using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class customer_searchservices : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/login.aspx");

    }

    protected void btnview_Click(object sender, EventArgs e)
    {
        Button btn = sender as Button;
        Session["ssinfo"] = btn.CommandArgument;
        Response.Redirect("~/customer/services.aspx");
    }
}