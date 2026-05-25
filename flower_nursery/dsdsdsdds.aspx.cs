using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class dsdsdsdds : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main m1 = new main();
                DropDownList1.DataSource = m1.geitemrreport();
                DropDownList1.DataTextField = "cname";
                DropDownList1.DataValueField = "cid";
                DropDownList1.DataBind();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            Repeater1.DataSource = m1.ggetreportitems(DropDownList1.SelectedValue);
            Repeater1.DataBind();
        }
    }
    }
