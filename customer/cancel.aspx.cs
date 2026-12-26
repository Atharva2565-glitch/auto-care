using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class customer_cancel : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null) Response.Redirect("~/user/login.aspx");
        if (!IsPostBack)
        {
            string script = @"
                Swal.fire({
                    title: 'Payment Cancelled!',
                    text: 'Your payment was cancelled. No payment confirmation was received.',
                    icon: 'warning',
                    confirmButtonText: 'Try Again',
                    confirmButtonColor: '#dc3545',
                    allowOutsideClick: false,
                    background: '#ffffff'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = 'payment.aspx';
                    }
                });
            ";

            ScriptManager.RegisterStartupScript(
                this,
                this.GetType(),
                "PaymentCancelled",
                script,
                true
            );
        }
    }
}