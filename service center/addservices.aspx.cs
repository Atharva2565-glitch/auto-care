using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class service_center_addservices : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/servicelogin.aspx");
        string username = Session["user"].ToString();
        txtsercenname.Text = username;
           

        cn.Open();
        cmd.CommandText = "select sname from Servicecenter where sname='" + username + "'";
        cmd.Connection = cn;
        txtsercenname.Text = cmd.ExecuteScalar().ToString();
        cn.Close();
    }

    protected void btnadd_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(scid) from Service";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            txtid.Text = "1";

        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(scid) from Service";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtid.Text = y.ToString();
        }
        cn.Close();
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into service values(" + txtid.Text + ",'" + txtsername.Text + "','" + txtsercenname.Text + "','" + txtcharges.Text + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        GridView1.DataBind();
        clear();
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Saved successfully')</script>");
    }
    protected void clear()
    {
        txtid.Text = "";
        txtsername.Text = "";
        txtcharges.Text = "";

       
    }
    protected void btnupdate_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "Update service set servicename='"+txtsername.Text+"',sercenname='"+txtsercenname.Text+"',charges='"+txtcharges.Text+"' where scid='"+txtid.Text+"'";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        GridView1.DataBind();
        cn.Close();
        clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script language='javascript'>alert('Updated successfully...!!!')</script>");

    }

    protected void btndelete_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "delete from service where scid=" + txtid.Text + "";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        GridView1.DataBind();
        cn.Close();
        clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script language='javascript'>alert('Deleted successfully...!!!')</script>");

    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        clear();
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtid.Text = GridView1.SelectedRow.Cells[1].Text;
        txtsername.Text = GridView1.SelectedRow.Cells[2].Text;
        txtsercenname.Text = GridView1.SelectedRow.Cells[3].Text; 
        txtcharges.Text = GridView1.SelectedRow.Cells[4].Text;        
        
    }

    
}