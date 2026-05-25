using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class itemreport1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main m1 = new main();
                DropDownList1.DataSource = m1.geitemreport();
                DropDownList1.DataTextField = "pname";
                DropDownList1.DataValueField = "pid";
                DropDownList1.DataBind();

            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            Repeater1.DataSource = m1.getreportitems(DropDownList1.SelectedValue);
            Repeater1.DataBind();
        }
    }
}