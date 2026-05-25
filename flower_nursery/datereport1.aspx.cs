using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class datereport1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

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
                Repeater1.DataSource = m.getdatabydatead(Convert.ToDateTime(TextBox1.Text).ToString("yyyy-MM-dd"));
                Repeater1.DataBind();
            }
        }
    }
}