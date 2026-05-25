using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class datereport : System.Web.UI.Page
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
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            main m = new main();
            //string pdate = Convert.ToDateTime(TextBox1.Text).ToString("yyyy-MM-dd");
            if (TextBox1.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "Swal.fire('Error!','You have to select a date!','error');", true);
            }
            else
            {
                Repeater1.DataSource = m.getdatabydatee(Convert.ToDateTime(TextBox1.Text).ToString("yyyy-MM-dd"), Session["regid"].ToString());
                Repeater1.DataBind();
            }
        }
    }
}

        