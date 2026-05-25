using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //var master = (customer)this.Master;
            Session["email"] = null;
            Session["regid"] = null;
            //master.PublicMenu.Visible = true;
            //master.CustomerMenu.Visible = false;

            // Clear all session data (optional)
            Session.Clear();
            Session.Abandon();

            // Optional: Clear authentication cookie if used
            Response.Cookies.Clear();
        }
    }
}