using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class customer_feedback : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    string rating;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/login.aspx");
        string username = Session["user"].ToString();
        txtemail.Text = username;

        cn.Open();
        cmd.CommandText = "select name from Customer where email='" + username + "'";
        cmd.Connection = cn;
        txtname.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select mobile from Customer where email='" + username + "'";
        cmd.Connection = cn;
        txtmobile.Text = cmd.ExecuteScalar().ToString();
        cn.Close();
    }
    protected void clear()
    {
        txtmessage.Text = "";
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into Feedback values ('" + txtname.Text + "','" + txtemail.Text + "','" + txtmobile.Text + "','"+Label2.Text+"','" + txtmessage.Text + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script language='javascript'>alert('Submitted successfully...!!!')</script>");

    }

    protected void btnreset_Click(object sender, EventArgs e)
    {
        clear();
    }



    protected void imgbtn1_Click(object sender, ImageClickEventArgs e)
    {
        imgbtn1.ImageUrl = "~/images/star rating.png";
        imgbtn2.ImageUrl = "~/images/emptystar.png";
        imgbtn3.ImageUrl = "~/images/emptystar.png";
        imgbtn4.ImageUrl = "~/images/emptystar.png";
        imgbtn5.ImageUrl = "~/images/emptystar.png";
        rating = "1 star";
    }

    protected void imgbtn2_Click(object sender, ImageClickEventArgs e)
    {
        imgbtn1.ImageUrl = "~/images/star rating.png";
        imgbtn2.ImageUrl = "~/images/star rating.png";
        imgbtn3.ImageUrl = "~/images/emptystar.png";
        imgbtn4.ImageUrl = "~/images/emptystar.png";
        imgbtn5.ImageUrl = "~/images/emptystar.png";
        rating = "2 star";
    }

    protected void imgbtn3_Click(object sender, ImageClickEventArgs e)
    {
        imgbtn1.ImageUrl = "~/images/star rating.png";
        imgbtn2.ImageUrl = "~/images/star rating.png";
        imgbtn3.ImageUrl = "~/images/star rating.png";
        imgbtn4.ImageUrl = "~/images/emptystar.png";
        imgbtn5.ImageUrl = "~/images/emptystar.png";
        rating = "3 star";
    }

    protected void imgbtn4_Click(object sender, ImageClickEventArgs e)
    {
        imgbtn1.ImageUrl = "~/images/star rating.png";
        imgbtn2.ImageUrl = "~/images/star rating.png";
        imgbtn3.ImageUrl = "~/images/star rating.png";
        imgbtn4.ImageUrl = "~/images/star rating.png";
        imgbtn5.ImageUrl = "~/images/emptystar.png";
        rating = "4 star";
    }

    protected void imgbtn5_Click(object sender, ImageClickEventArgs e)
    {
        imgbtn1.ImageUrl = "~/images/star rating.png";
        imgbtn2.ImageUrl = "~/images/star rating.png";
        imgbtn3.ImageUrl = "~/images/star rating.png";
        imgbtn4.ImageUrl = "~/images/star rating.png";
        imgbtn5.ImageUrl = "~/images/star rating.png";
        rating = "5 star";
    }
}