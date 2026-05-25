using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class viewcart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m = new main();
            //String pid = Session["pid"].ToString();
            //string hid = Request.QueryString["hid"].ToString();
            if (!IsPostBack)
            {
                var master = (customer)this.Master;
                if (!IsPostBack)
                {
                    if (Session["email"] == null)
                    {
                        master.PublicMenu.Visible = true;
                        master.CustomerMenu.Visible = false;
                    }
                    else
                    {
                        master.PublicMenu.Visible = false;
                        master.CustomerMenu.Visible = true;
                        Repeater1.DataSource = m.viewcart(Session["regid"].ToString());
                        Repeater1.DataBind();
                    }
                }
                if (Session["regid"]!=null)
                {
                    Repeater1.DataSource = m.viewcart(Session["regid"].ToString());
                    Repeater1.DataBind();
                }
                else
                {
                    Response.Redirect("login.aspx");
                }
            }
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {


        }
        protected void btnremove_Click(object sender, EventArgs e)
        {
            main m = new main();
            Button bt = new Button();
            bt = (Button)sender;
            m.deletecart(bt.CommandName);
            Repeater1.DataSource = m.viewcart(Session["regid"].ToString());
            Repeater1.DataBind();
        }
        protected void btnbuy_Click(object sender, EventArgs e)
        {
            main m = new main();
            string rid = Session["regid"].ToString();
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
                string pid = r["pid"].ToString();
                int quantity = Convert.ToInt32(r["quantity"]);
                if (totalsByHid.ContainsKey(pid)) totalsByHid[pid] += quantity;
                else totalsByHid[pid] = quantity;
            }

            // Validate totals against stock
            foreach (var kv in totalsByHid)
            {
                string pid = kv.Key;
                int requestedTotal = kv.Value;
                int currentStock = m.getstock(pid);

                if (requestedTotal > currentStock)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"Swal.fire('Error!','Insufficient stock {pid}. Requested: {requestedTotal}, Available: {currentStock}','error');", true);
                    return;
                }
            }

            // All good -> go to payment page (do actual stock update on payment)


            Response.Redirect("shipping1.aspx");
        }

        protected void btncontinue_Click(object sender, EventArgs e)
        {
            main m = new main();
            Response.Redirect("categoryview.aspx");
        }
    }
    }
