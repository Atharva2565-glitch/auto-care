using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class customer_editprofile : System.Web.UI.Page
{
       protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/login.aspx");

    }
   

   
}