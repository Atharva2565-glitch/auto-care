using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class customer_services : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/login.aspx");

    }    

    

    protected void btnadd_Click1(object sender, EventArgs e)
    {
        Button btn = sender as Button;
        Session["ssid"] = btn.CommandArgument;

        cn.Open();
        cmd.CommandText = "select servicename from service where scid=" + btn.CommandArgument + "";
        cmd.Connection = cn;
        string servicename = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select sercenname from service where scid=" + btn.CommandArgument + "";
        cmd.Connection = cn;
        string servicecenname = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select charges from service where scid=" + btn.CommandArgument + "";
        cmd.Connection = cn;
        string charges = cmd.ExecuteScalar().ToString();
        cn.Close();

        string username = Session["user"].ToString();

        cn.Open();
        cmd.CommandText = "insert into cart values('" + username + "'," + btn.CommandArgument + ",'" + servicename + "','" + charges + "','" + servicecenname + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script language='javascript'>alert('Added to cart successfully...!!!')</script>");

    }
}