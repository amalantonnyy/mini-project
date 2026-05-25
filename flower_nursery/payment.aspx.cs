using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m = new main();
            //DataTable dt = m.viewcarttotal(Session["rid"].ToString());
            //Session["carttotal"] = dt;
            string b = Session["buybid"]?.ToString();
            if (!string.IsNullOrEmpty(b))
            {
                Label1.Text = "₹" + Session["singlepricebuybid"].ToString();
                Label2.Text = "₹" + Session["singlepricebuybid"].ToString();
            }
            else
            {

                double cartTotal = m.viewcarttotal(Session["regid"].ToString());
                Session["carttotal"] = cartTotal;
                Label1.Text = "₹" + Session["carttotal"].ToString();
                Label2.Text = "₹" + Session["carttotal"].ToString();
                
            }
            
        }
        protected void btnback_Click(object sender, EventArgs e)
        {
            main m = new main();
            //List<int> bids = m.getcartbid();
            // Session["Cartbids"] = bids;
            // m.paymentstatus(rid);

            //if (bids != null)
            //{
            string rid = Session["regid"].ToString();
            string buybid = Session["buybid"]?.ToString();
            if (!string.IsNullOrEmpty(buybid))
            {
                m.deleteinsertnotcart(buybid,rid);
                Session["buybid"] = null;
                Session["singlepricebuybid"] = null;
            }
            Response.Redirect("Home.aspx");
            
        }
        protected void btnpay_Click(object sender, EventArgs e)
        {
            main m = new main();
            //List<int> bids = m.getcartbid();
            // Session["Cartbids"] = bids;
            // m.paymentstatus(rid);

            //if (bids != null)
            //{
            string rid = Session["regid"].ToString();
            string buybid = Session["buybid"]?.ToString();
            string bid = Request.QueryString?["bid"];

            if (!string.IsNullOrEmpty(bid))
            {
                DataRow item = m.getsinglecartitembybid(bid);

                if (item != null)
                {
                    string hid = item["pid"].ToString();
                    int qty = Convert.ToInt32(item["quantity"]);

                    // ✅ Check stock
                    int currentStock = m.getstock(hid);
                    if (qty > currentStock)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",$"Swal.fire('Error!','Insufficient stock {hid}. Requested: {qty}, Available: {currentStock}','error');", true);
                        return;
                    }

                    // ✅ Deduct stock
                    m.updatestock(hid, currentStock - qty);

                    // ✅ Mark booking/payment done
                    //m.updatesinglepaymentstatus(bid, DateTime.Now.ToString("yyyy-MM-dd"), rid);
                    m.updatesinglepaymentstatus(bid, DateTime.Now.ToString("yyyy-MM-dd"),Session["regid"].ToString());

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        "Swal.fire('Success!','Payment completed for single item','success');", true);

                    Response.Redirect("paymentsuccess.aspx");
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "Swal.fire('Error!','Cart item not found','error');", true);
                    return;
                }
            }
            else if(!string.IsNullOrEmpty(buybid))
            {
                //here
                DataRow item = m.getsinglecartitembybid(buybid);

                if (item != null)
                {
                    string hid = item["pid"].ToString();
                    int qty = Convert.ToInt32(item["quantity"]);

                    // ✅ Check stock
                    int currentStock = m.getstock(hid);
                    if (qty > currentStock)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"Swal.fire('Error!','Insufficient stock {hid}. Requested: {qty}, Available: {currentStock}','error');", true);
                        return;
                    }

                    // ✅ Deduct stock
                    m.updatestock(hid, currentStock - qty);

                    // ✅ Mark booking/payment done
                    //m.updatesinglepaymentstatus(bid, DateTime.Now.ToString("yyyy-MM-dd"), rid);
                    m.updatesinglepaymentnotcartstatus(buybid, DateTime.Now.ToString("yyyy-MM-dd"),Session["regid"].ToString());

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert","Swal.fire('Success!','Payment completed for single item','success');", true);
                    
                    Response.Redirect("paymentsuccess.aspx");
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "Swal.fire('Error!','Item not found','error');", true);
                    return;
                }


            }
            else
            {
                if (string.IsNullOrEmpty(rid))
                {
                    // not logged in
                    Response.Redirect("login.aspx");
                    return;
                }

                DataTable cartItems = m.getcartitems(rid); // should return bid,hid,qty

                if (cartItems.Rows.Count == 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "Swal.fire('Error!','Your cart is empty','error');", true);
                    return;
                }

                // Aggregate total qty per hid
                var totalsByHid = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);
                foreach (DataRow r in cartItems.Rows)
                {
                    string hid = r["pid"].ToString();
                    int qty = Convert.ToInt32(r["quantity"]);
                    if (totalsByHid.ContainsKey(hid)) totalsByHid[hid] += qty;
                    else totalsByHid[hid] = qty;
                }

                // Validate totals against stock
                foreach (var kv in totalsByHid)
                {
                    string hid = kv.Key;
                    int requestedTotal = kv.Value;
                    int currentStock = m.getstock(hid);

                    if (requestedTotal > currentStock)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"Swal.fire('Error!','Insufficient stock  {hid}. Requested: {requestedTotal}, Available: {currentStock}','error');", true);
                        return;
                    }
                }
                foreach (var kv in totalsByHid)
                {
                    string hid = kv.Key;
                    int newStock = m.getstock(hid) - kv.Value;
                    m.updatestock(hid, newStock); // make sure this method exists & sets hstock
                }
                m.insertpaymentdate(Session["regid"].ToString(), DateTime.Now.ToString(("yyyy-MM-dd")),Session["regid"].ToString());
                m.updatepaymentstatus(Session["regid"].ToString());
                //Session.Remove("Cartbids");
                Response.Redirect("paymentsuccess.aspx");
                //}

                //Response.Redirect("paymentsuccess.aspx");


                m.updatepaymentstatus(Session["regid"].ToString());
                //Session.Remove("Cartbids");

                Response.Redirect("paymentsuccess.aspx");
                //}

                //Response.Redirect("paymentsuccess.aspx");
            }
        }
    }
}