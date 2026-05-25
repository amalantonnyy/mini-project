using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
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
                }
            }

            main m = new main();

            DataList1.DataSource = m.gethomehimage(Label2.Text);
            DataList1.DataBind();

            DataList2.DataSource = m.gethomehimage(Label3.Text);
            DataList2.DataBind();

            DataList3.DataSource = m.gethomehimage(Label4.Text);
            DataList3.DataBind();

            if (Session["email"] != null)
            {
                String email = Session["email"].ToString();
                DataTable Dt = new DataTable();
                Dt = m.getrid_name(email);
                if (Dt.Rows.Count > 0)
                {
                    string regid = Dt.Rows[0]["regid"].ToString();
                    string full_name = Dt.Rows[0]["fullname"].ToString();
                    Session["regid"] = regid;
                    int cartTotal = m.viewcarttotal(regid);
                    Session["carttotal"] = cartTotal;
                    Session["fullname"] = full_name;
                    Label1.Text = Session["fullname"].ToString();
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            main m = new main();
            if (Session["regid"] != null)
            {
                DataTable Dt = new DataTable();
                Dt = m.viewhidhome(Label2.Text);
                if (Dt.Rows.Count > 0)
                {
                    string homehid = Dt.Rows[0]["pid"].ToString();
                    string price = Dt.Rows[0]["price"].ToString();

                    int quantity = 1;

                    m.insertcart(Session["regid"].ToString(), homehid, price, quantity.ToString(), price, DateTime.Now.ToString(("yyyy-MM-dd")));

                    // ✅ SweetAlert success message
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "addedToCart1",
                        "Swal.fire({ icon: 'success', title: 'Added to Cart', text: 'The item has been added to your cart successfully!', confirmButtonColor: '#28a745'});", true);
                }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            main m = new main();
            if (Session["regid"] != null)
            {
                DataTable Dt = new DataTable();
                Dt = m.viewhidhome(Label3.Text);
                if (Dt.Rows.Count > 0)
                {
                    string homehid = Dt.Rows[0]["pid"].ToString();
                    string price = Dt.Rows[0]["price"].ToString();

                    int quantity = 1;

                    m.insertcart(Session["regid"].ToString(), homehid, price, quantity.ToString(), price, DateTime.Now.ToString(("yyyy-MM-dd")));

                    // ✅ SweetAlert success message
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "addedToCart2",
                        "Swal.fire({ icon: 'success', title: 'Added to Cart', text: 'The item has been added to your cart successfully!', confirmButtonColor: '#28a745'});", true);
                }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            main m = new main();
            if (Session["regid"] != null)
            {
                DataTable Dt = new DataTable();
                Dt = m.viewhidhome(Label4.Text);
                if (Dt.Rows.Count > 0)
                {
                    string homehid = Dt.Rows[0]["pid"].ToString();
                    string price = Dt.Rows[0]["price"].ToString();

                    int quantity = 1;

                    m.insertcart(Session["regid"].ToString(), homehid, price, quantity.ToString(), price, DateTime.Now.ToString(("yyyy-MM-dd")));

                    // ✅ SweetAlert success message
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "addedToCart3",
                        "Swal.fire({ icon: 'success', title: 'Added to Cart', text: 'The item has been added to your cart successfully!', confirmButtonColor: '#28a745'});", true);
                }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }
    }
}
