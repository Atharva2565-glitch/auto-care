using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class customer_booking : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    float total;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/login.aspx");
        cn.Open();
        cmd.CommandText = "select count(pickupid) from pickuprequest";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            txtpid.Text = "1";
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max (pickupid) from pickuprequest";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++; ;
            txtpid.Text = y.ToString();
            cn.Close();
        }
        cn.Close();

        txtdate.Text = System.DateTime.Now.ToLongDateString();
        txttime.Text = System.DateTime.Now.ToShortTimeString();

        string username = Session["user"].ToString();
        txtemail.Text = username;

        cn.Open();
        cmd.Parameters.Clear();
        cmd.CommandText = "select Name from Customer where Email=@Email";
        cmd.Parameters.AddWithValue("@Email", username);
        cmd.Connection = cn;
        object nameObj = cmd.ExecuteScalar();
        txtname.Text = nameObj == null ? "" : nameObj.ToString();
        cn.Close();

        cn.Open();
        cmd.Parameters.Clear();
        cmd.CommandText = "select Mobile from Customer where Email=@Email";
        cmd.Parameters.AddWithValue("@Email", username);
        cmd.Connection = cn;
        object mobileObj = cmd.ExecuteScalar();
        txtnumber.Text = mobileObj == null ? "" : mobileObj.ToString();
        cn.Close();

        // Cart total AFTER name is loaded; SUM is NULL when cart is empty, so show 0.
        cn.Open();
        cmd.Parameters.Clear();
        cmd.CommandText = "select sum(charges) from cart where Name=@Name";
        cmd.Parameters.AddWithValue("@Name", txtname.Text);
        cmd.Connection = cn;
        object sumObj = cmd.ExecuteScalar();
        lbltotal.Text = (sumObj == null || sumObj == DBNull.Value) ? "0" : sumObj.ToString();
        cn.Close();
    }

    protected void btnbook_Click(object sender, EventArgs e)
    {
        for(int i = 0; i < GridView1.Rows.Count; i++)
        {
            
            string Name = GridView1.Rows[i].Cells[0].Text;
            int scid = Convert.ToInt32(GridView1.Rows[i].Cells[1].Text);
            string servicename = GridView1.Rows[i].Cells[2].Text;
            string charges = GridView1.Rows[i].Cells[3].Text;
            string servicecenter = GridView1.Rows[i].Cells[4].Text;

            total += Convert.ToInt32(GridView1.Rows[i].Cells[3].Text);           

            cn.Open();
            cmd.CommandText = "insert into pickupreqdetails values("+txtpid.Text+",'"+servicename+"','"+servicecenter+"','"+txtname.Text+"',"+charges+")";
            cmd.Connection = cn;
            cmd.ExecuteNonQuery();
            cn.Close();
        }

        string status = "In process";
        lbltotal.Text = total.ToString();

        cn.Open();
        cmd.CommandText = "insert into pickuprequest values("+txtpid.Text+",'"+txtname.Text+"','"+txtemail.Text+"','"+txtaddress.Text+"','"+txtnumber.Text+"','"+txtdetails.Text+"','"+DropDownList4.Text+ "','" + txtdate.Text+"','"+txttime.Text+ "','"+status+"','" + lbltotal.Text + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        Session["pickupid"] = txtpid.Text;
        Session["totalamount"] = lbltotal.Text; 
        Response.Redirect("~/customer/payment.aspx");
    }



    protected void DropDownList4_SelectedIndexChanged(object sender, EventArgs e)
    {
        Session["SCName"] = null;
        Session["SCName"] = DropDownList4.Text;

        cn.Open();
        cmd.CommandText = "select sum(charges) from cart where Name='"+txtname.Text+"'";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
    }
}