using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Configuration;

public partial class service_center_processbooking : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/servicelogin.aspx");

    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (GridView1.SelectedRow == null)
            return;

        // Get selected row values
        lblpickupid.Text = GridView1.SelectedRow.Cells[1].Text;
        lblemail.Text = GridView1.SelectedRow.Cells[3].Text;
        DropDownList1.Text = GridView1.SelectedRow.Cells[6].Text;
        lblstatus.Text = GridView1.SelectedRow.Cells[10].Text;
        lbltotalamount.Text = GridView1.SelectedRow.Cells[11].Text;

        // Get customer name
        cn.Open();

        cmd.Parameters.Clear();
        cmd.CommandText = "SELECT Name FROM Customer WHERE Email = @Email";
        cmd.Connection = cn;
        cmd.Parameters.AddWithValue("@Email", lblemail.Text);

        object customerResult = cmd.ExecuteScalar();

        if (customerResult != null && customerResult != DBNull.Value)
        {
            lblcustname.Text = customerResult.ToString();
        }
        else
        {
            lblcustname.Text = "";
        }

        cn.Close();

        // Get Net Amount
        cn.Open();

        cmd.Parameters.Clear();
        cmd.CommandText = "SELECT NetAmount FROM Payment WHERE Payid = @Payid";
        cmd.Connection = cn;
        cmd.Parameters.AddWithValue("@Payid", lblpickupid.Text);

        object netAmountResult = cmd.ExecuteScalar();

        if (netAmountResult != null && netAmountResult != DBNull.Value)
        {
            lblnetamount.Text = netAmountResult.ToString();
        }
        else
        {
            lblnetamount.Text = "0";
        }

        cn.Close();
    }

    protected void btnupdate_Click(object sender, EventArgs e)
    {
        cn.Open();

        cmd.Parameters.Clear();
        cmd.CommandText = "UPDATE pickuprequest SET status = @Status WHERE pickupid = @PickupId";
        cmd.Connection = cn;

        cmd.Parameters.AddWithValue("@Status", DropDownList1.Text);
        cmd.Parameters.AddWithValue("@PickupId", lblpickupid.Text);

        cmd.ExecuteNonQuery();

        cn.Close();

        GridView1.DataBind();

        // SMTP settings
        string smtpUsername;
        string smtpPassword;

        smtpUsername = ConfigurationManager.AppSettings["smtpUsername"];
        smtpPassword = ConfigurationManager.AppSettings["smtpPassword"];

        MailMessage Mail = new MailMessage();

        SmtpClient smtp_client = new SmtpClient(ConfigurationManager.AppSettings["smtpClient"]);

        Mail.From = new MailAddress(smtpUsername);
        Mail.To.Add(lblemail.Text);

        Mail.Subject = "Regarding your Vehicle Service From AutoCare";

        Mail.Body = "Hello " + lblcustname.Text +", Your car service is " + DropDownList1.Text + ".";

        smtp_client.Port = Convert.ToInt32(ConfigurationManager.AppSettings["smtpport"]);

        smtp_client.Credentials = new System.Net.NetworkCredential(smtpUsername, smtpPassword);

        smtp_client.EnableSsl = Convert.ToBoolean(ConfigurationManager.AppSettings["enableSSL"]);

        try { smtp_client.Send(Mail); } catch { /* email optional: keep CHANGE_ME in Web.config to skip */ }

        ClientScript.RegisterStartupScript(Page.GetType(),"save","<script language='javascript'>alert('Status updated successfully.');</script>");
    }
}