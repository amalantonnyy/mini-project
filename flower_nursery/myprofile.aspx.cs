using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class myprofile : System.Web.UI.Page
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
            DataTable Dt = new DataTable();
            if (Session["email"] != null)
            {
                Dt = m.viewprofile(Session["regid"].ToString());
                if (Dt.Rows.Count > 0)
                {
                    lblName.Text = Dt.Rows[0]["fullname"].ToString();
                    lblEmail.Text = Dt.Rows[0]["email"].ToString();
                    lblPhone.Text = Dt.Rows[0]["phn"].ToString();
                
                  
                }
            }
            else
            {
                master.PublicMenu.Visible = true;
                master.CustomerMenu.Visible = false;
                Response.Redirect("login.aspx");
            }
        }
        protected void btnedit_Click(object sender, EventArgs e)
        {
            Response.Redirect("editprofile.aspx");
        }
    }

}
    