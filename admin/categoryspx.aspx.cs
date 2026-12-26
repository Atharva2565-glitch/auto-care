using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class admin_categoryspx : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["admin"] == null) Response.Redirect("~/admin/Adminlogin.aspx");
    }

    protected void btnupload_Click(object sender, EventArgs e)
    {
        if(FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("~/images/" + FileUpload1.FileName));
            Image2.ImageUrl = "~/images/" + FileUpload1.FileName;
        }else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script language='javascript'>alert('upload the image first...!!!')</script>");
        }
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtid.Text = GridView1.SelectedRow.Cells[1].Text;
        txtname.Text = GridView1.SelectedRow.Cells[2].Text;
        Image2.ImageUrl = GridView1.SelectedRow.Cells[3].Text;
    }

    protected void btnadd_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(id) from category";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n==0)
        {
            txtid.Text = "1";

        }else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(id) from category";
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
        cmd.CommandText = "insert into category values(" + txtid.Text + ",'" + txtname.Text + "','" + Image2.ImageUrl + "')";
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        GridView1.DataBind();
        cn.Close();
        clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script language='javascript'>alert('Saved successfully...!!!')</script>");

    }
    protected void clear()
    {
        txtid.Text = "";
        txtname.Text = "";
        Image2.ImageUrl = "";
    }

    protected void btnupdate_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "Update category set name='" + txtname.Text + "',image='" + Image2.ImageUrl + "'";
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
        cmd.CommandText = "delete from category where id="+txtid.Text+"";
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
}