using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class mybooking : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            var master = (customer)this.Master;
            main m = new main();
            if (!IsPostBack)
            {
                if (Session["regid"] != null)
                {
                    master.PublicMenu.Visible = false;
                    master.CustomerMenu.Visible = true;
                    LogoutMessagePanel.Visible = false;
                    Repeater1.DataSource = m.viewbooking(Session["regid"].ToString());
                    Repeater1.DataBind();
                }
                else
                {
                    master.PublicMenu.Visible = true;
                    master.CustomerMenu.Visible = false;
                    LogoutMessagePanel.Visible = true;
                    Response.Redirect("Login.aspx");
                }
            }
        }
        protected void btncancel_Click(object sender, EventArgs e)
        {
            main m = new main();
            Button bt = new Button();
            bt = (Button)sender;
            string bid = bt.CommandName;


           // 1. Get booking details (hid & qty)
            DataTable dt = m.getBookingById(bid);
            if (dt.Rows.Count > 0)
            {
               string hid = dt.Rows[0]["pid"].ToString();
               int qty = Convert.ToInt32(dt.Rows[0]["quantity"]);
                int tprice = Convert.ToInt32(dt.Rows[0]["total"]);
              Session["refundtprice"] = tprice;
                // 2. Restore stock
                m.addStock(hid, qty);

            }
          m.cancelbooking(bid, DateTime.Now.ToString(("yyyy-MM-dd")));
          int refund = Convert.ToInt32(Session["refundtprice"]);
          Repeater1.DataSource = m.viewbooking(Session["regid"].ToString());
          Repeater1.DataBind();
           ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"Swal.fire('Success!','Cancellation successfull . ₹ {refund} has been refunded','success');", true);
         return;
     }
  }
}