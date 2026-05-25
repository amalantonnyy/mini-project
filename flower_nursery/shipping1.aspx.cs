using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class shipping1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m = new main();
            //DataTable dt = m.viewcarttotal(Session["rid"].ToString());
            //Session["carttotal"] = dt;
            string b = Session["buybid"]?.ToString();
            if (!string.IsNullOrEmpty(b))
            {
                lblSubtotal.Text = "₹" + Session["singlepricebuybid"].ToString();
                lblShipping.Text = "0";
                lblTotal.Text= "₹" + Session["singlepricebuybid"].ToString();
            }
            else
            {

                double cartTotal = m.viewcarttotal(Session["regid"].ToString());
                Session["carttotal"] = cartTotal;
                lblSubtotal.Text = "₹" + Session["carttotal"].ToString();
                lblShipping.Text = "0";
                lblTotal.Text = "₹" + Session["carttotal"].ToString();

            }







        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {


            main m = new main();
            m.insertbilling(txtFirstName.Text, txtLastName.Text, txtStreet.Text, txtApartment.Text, txtCity.Text, txtState.Text, txtPIN.Text, txtPhone.Text);
            // For pages without UpdatePanels or ScriptManager
            string message = "Done.";
            ClientScript.RegisterStartupScript(this.GetType(), "alertKey", "alert('" + message + "');", true);
            Response.Redirect("payment.aspx");

        }
    }
}

        