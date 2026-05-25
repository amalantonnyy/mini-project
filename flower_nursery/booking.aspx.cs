using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class booking : System.Web.UI.Page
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

                String pid = Request.QueryString["pid"].ToString();
                main cls = new main();

                DataTable Dt = cls.getplantdetailss(pid);
                Image1.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["image"], 0, ((byte[])Dt.Rows[0]["image"]).Length);
                Label2.Text = Dt.Rows[0]["pname"].ToString();
                Label3.Text = Dt.Rows[0]["price"].ToString();
                Label6.Text = Dt.Rows[0]["stock"].ToString();
                Label4.Text = Dt.Rows[0]["description"].ToString();
                int stock = Convert.ToInt32(Label6.Text);
                Session["stock"] = stock;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            var master = (customer)this.Master;
            if (Session["regid"] != null && !string.IsNullOrEmpty(Session["regid"].ToString()))
            {
                master.PublicMenu.Visible = false;
                master.CustomerMenu.Visible = true;

                main m = new main();
                String pid = Request.QueryString["pid"].ToString();
                int price = Convert.ToInt32(Label3.Text);
                int quantity = Convert.ToInt32(TextBox1.Text);
                String date = DateTime.Now.ToString("yyyy-MM-dd");

                if (!string.IsNullOrEmpty(TextBox1.Text) && TextBox1.Text != "0")
                {
                    if (Convert.ToInt32(Label6.Text) < Convert.ToInt32(TextBox1.Text))
                    {
                        Label7.Text = "Enter a quantity less than available stock(" + Label6.Text + ")";
                        Button1.Enabled = false;
                        return;
                    }

                    int totalprice = price * quantity;
                    m.insertcart(Session["regid"].ToString(), pid, price.ToString(), quantity.ToString(), totalprice.ToString(), date);

                    // ✅ Show SweetAlert popup instead of direct redirect
                    string script = @"
                        <script>
                        Swal.fire({
                            title: 'Added to Cart!',
                            text: 'Your plant has been added to the cart.',
                            icon: 'success',
                            showCancelButton: true,
                            confirmButtonText: 'Go to Cart',
                            cancelButtonText: 'Continue Shopping',
                            reverseButtons: true
                        }).then((result) => {
                            if (result.isConfirmed) {
                                window.location.href = 'viewcart.aspx?pid=" + pid + @"';
                            }
                        });
                        </script>";

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "CartAlert", script, false);
                }
                else
                {
                    if (quantity <= 0)
                    {
                        Label7.Text = "Enter a quantity greater than 0";
                    }
                    else
                    {
                        Label7.Text = "";
                    }
                }
            }
            else
            {
                master.PublicMenu.Visible = true;
                master.CustomerMenu.Visible = false;
                Response.Redirect("login.aspx");
            }
        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {
            int price = Convert.ToInt32(Label3.Text);
            int stock = Convert.ToInt32(Label6.Text);

            if (string.IsNullOrEmpty(TextBox1.Text))
            {
                Label5.Text = "₹0";
                Button1.Enabled = false;
                Button2.Enabled = false;

                ScriptManager.RegisterStartupScript(this, this.GetType(), "swal",
                    "Swal.fire('Invalid Quantity','Enter a quantity greater than 0','warning');", true);
                return;
            }

            int quantity = Convert.ToInt32(TextBox1.Text);

            if (quantity <= 0)
            {
                Button1.Enabled = false;
                Button2.Enabled = false;

                ScriptManager.RegisterStartupScript(this, this.GetType(), "swal",
                    "Swal.fire('Invalid Quantity','Enter a quantity greater than 0','error');", true);
            }
            else if (quantity > stock)
            {
                Button1.Enabled = false;
                Button2.Enabled = false;

                ScriptManager.RegisterStartupScript(this, this.GetType(), "swal",
                    $"Swal.fire('Stock Limit','Enter a quantity less than available stock ({stock})','error');", true);
            }
            else
            {
                int totalprice = price * quantity;
                Label5.Text = "₹" + totalprice.ToString();

                Button1.Enabled = true;
                Button2.Enabled = true;
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            var master = (customer)this.Master;
            if (Session["regid"] != null && !string.IsNullOrEmpty(Session["regid"].ToString()))
            {
                master.PublicMenu.Visible = false;
                master.CustomerMenu.Visible = true;

                main m = new main();
                String pid = Request.QueryString["pid"].ToString();
                int price = Convert.ToInt32(Label3.Text);
                int quantity = Convert.ToInt32(TextBox1.Text);
                String date = DateTime.Now.ToString("yyyy-MM-dd");

                if (!string.IsNullOrEmpty(TextBox1.Text) && TextBox1.Text != "0")
                {
                    int totalprice = price * quantity;
                    m.insertnotcart(Session["regid"].ToString(), pid, price.ToString(), quantity.ToString(), totalprice.ToString(), date);
                    Session["singlepricebuybid"] = totalprice;
                    int buybid = m.forminsertnotcart(Session["regid"].ToString());
                    Session["buybid"] = buybid;
                    Response.Redirect("shipping1.aspx");
                }
                else if (Convert.ToInt32(Label6.Text) < Convert.ToInt32(TextBox1.Text))
                {
                    Label7.Text = "Enter a quantity less than available stock(" + Label6.Text + ")";
                }
                else
                {
                    if (quantity <= 0)
                    {
                        Label7.Text = "Enter a quantity greater than 0";
                    }
                    else
                    {
                        Label7.Text = "";
                    }
                }
            }
            else
            {
                master.PublicMenu.Visible = true;
                master.CustomerMenu.Visible = false;
                Response.Redirect("login.aspx");
            }
        }
    }
}
