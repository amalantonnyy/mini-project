using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            {
                main m = new main();
                int a = m.selectuser(txtEmail.Text, txtPassword.Text);
                if (a == 1)
                {
                    Session["email"] = txtEmail.Text;


                    Response.Redirect("Home.aspx");
                }
                else
                {
                    Label1.Text = "Incorrect Password or Email";
                }
            }
        }


protected void txtEmail_TextChanged(object sender, EventArgs e)
        {

        }
    }
}
        
    
