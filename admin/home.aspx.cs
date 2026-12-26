using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class admin_home : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["admin"] == null) Response.Redirect("~/admin/Adminlogin.aspx");
        cn.Open();
        cmd.CommandText = "select count(Custid) from Customer";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        lblusers.Text = n.ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(sname) from Servicecenter";
        cmd.Connection = cn;
        int y = Convert.ToInt32(cmd.ExecuteScalar());
        lblsercen.Text = y.ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(servicename) from service";
        cmd.Connection = cn;
        int x = Convert.ToInt32(cmd.ExecuteScalar());
        lblservices.Text = x.ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(name) from Feedback";
        cmd.Connection = cn;
        int a = Convert.ToInt32(cmd.ExecuteScalar());
        lblfeedback.Text = a.ToString();
        cn.Close();
    }
}