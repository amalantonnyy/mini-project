using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class adminlog : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            if (TextBox1.Text == "admin@gmail.com" && TextBox2.Text == "admin")
            {
                Response.Redirect("welcome1.aspx");
                TextBox1.Text = "";
                TextBox2.Text = "";
            }
            else
            {
                Label1.Text = "login failed";
                TextBox1.Text = "";
                TextBox2.Text = "";

            }
        }
    }
}