using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class paymentsuccess : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string b = Session["buybid"]?.ToString();
            if (!string.IsNullOrEmpty(b))
            {
                Label1.Text = "₹" + Session["singlepricebuybid"].ToString() + " Paid ";
                Label2.Text = Session["fullname"].ToString();
            }
            else
            {
                Label1.Text = "₹" + Session["carttotal"].ToString() + " Paid ";
                Label2.Text = Session["fullname"].ToString();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Session["singlepricebuybid"] = null;
            Session["buybid"] = null;
            Session["carttotal"] = null;
            Response.Redirect("Home.aspx");
        }
    }
}