using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class viewitem : System.Web.UI.Page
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

            main m1 = new main();
            String cid = Request.QueryString["cid"].ToString();
            DataList1.DataSource = m1.viewitem(cid);
            DataList1.DataBind();
           
            //string ab = Session["language"].ToString();
           
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            String b = ((LinkButton)(sender)).CommandArgument.ToString();
            Session["pid"] = b;
            Response.Redirect("booking.aspx?pid=" + b);
        }
    }
}