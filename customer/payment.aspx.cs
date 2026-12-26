using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class customer_payment : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/login.aspx");
        // Payment ID: reuse the booking (pickupid) when available, else next Payment id.
        if (Session["pickupid"] != null)
        {
            lblpayid.Text = Session["pickupid"].ToString();
        }
        else
        {
            cn.Open();
            cmd.CommandText = "select count(payid) from payment";
            cmd.Connection = cn;
            int n = Convert.ToInt32(cmd.ExecuteScalar());
            if (n == 0)
            {
                lblpayid.Text = "1";
            }
            else
            {
                cmd.CommandText = "select max(payid) from payment";
                lblpayid.Text = (Convert.ToInt32(cmd.ExecuteScalar()) + 1).ToString();
            }
            cn.Close();
        }

        lbltotal.Text = Session["totalamount"] != null ? Session["totalamount"].ToString() : "0";
        lblserprice.Text = lbltotal.Text;
        lbldate.Text = DateTime.Now.ToLongDateString();
        lblcustname.Text = Session["user"] != null ? Session["user"].ToString() : "";

        double total = Convert.ToDouble(lbltotal.Text);
        double discount = Convert.ToDouble(lbldiscount.Text);   // 5 (%)
        double gst = Convert.ToDouble(lblgst.Text);              // 18 (%)
        double discountamt = total * discount / 100;
        double taxable = total - discountamt;
        double gstamt = taxable * gst / 100;
        double ship = taxable * 2 / 100;                         // 2% shipping/service charge
        lblship.Text = ship.ToString("0.00");
        lblnet.Text = (taxable + gstamt + ship).ToString("0.00");

        // QR scanner stays hidden on every load; only rdUPI_CheckedChanged shows it for UPI.
        Image2.Visible = false;
    }

    // Simple payment for diploma project: COD / UPI / Card (demo) — record + confirm.
    // No real money gateway is used; see README.
    protected void btnpay_Click1(object sender, EventArgs e)
    {
        string paymentmode = "";
        string tid = "-";
        if (rdCOD.Checked)
        {
            paymentmode = "COD";
        }
        else if (rdUPI.Checked)
        {
            paymentmode = "UPI";
            tid = "UPI" + lblpayid.Text;
        }
        else if (rdcard.Checked)
        {
            paymentmode = "Card";
            tid = "CARD" + lblpayid.Text;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script>alert('Please select a payment mode...!!!')</script>");
            return;
        }

        cn.Open();
        cmd.Parameters.Clear();
        cmd.CommandText = "insert into Payment values(@Payid,@CustName,@Gst,@Total,@Mode,@Discount,@Net,@Tid)";
        cmd.Parameters.AddWithValue("@Payid", Convert.ToInt32(lblpayid.Text));
        cmd.Parameters.AddWithValue("@CustName", lblcustname.Text);
        cmd.Parameters.AddWithValue("@Gst", Convert.ToInt32(lblgst.Text));
        cmd.Parameters.AddWithValue("@Total", Convert.ToInt32(lbltotal.Text));
        cmd.Parameters.AddWithValue("@Mode", paymentmode);
        cmd.Parameters.AddWithValue("@Discount", Convert.ToInt32(lbldiscount.Text));
        cmd.Parameters.AddWithValue("@Net", Convert.ToDecimal(lblnet.Text));
        cmd.Parameters.AddWithValue("@Tid", tid);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();

        Session["paidbook"] = lblpayid.Text;
        Response.Redirect("~/customer/success.aspx");
    }

    protected void rdCOD_CheckedChanged(object sender, EventArgs e)
    {
        Image2.Visible = false;
    }

    protected void rdUPI_CheckedChanged(object sender, EventArgs e)
    {
        Image2.Visible = rdUPI.Checked;
    }

    protected void rdcard_CheckedChanged(object sender, EventArgs e)
    {
        Image2.Visible = false;
    }
}
