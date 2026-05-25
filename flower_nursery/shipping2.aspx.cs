using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class shipping2 : System.Web.UI.Page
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
            string regid = Session["regid"].ToString();

            DataTable Dt = new DataTable();
            Dt = m.cartt(regid);
            //    Dt = m.cartt(regid);


            int shipping = 0;

            int subtotal = 0;

            foreach (DataRow row in Dt.Rows)
            {
                subtotal = Convert.ToInt32(row["total"]);
            }

            // Final total
            int grandTotal = subtotal + shipping;




            // Pass values to ASPX labels
            lblSubtotal.Text = subtotal.ToString();
            lblShipping.Text = shipping.ToString();

            lblTotal.Text = grandTotal.ToString();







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


        