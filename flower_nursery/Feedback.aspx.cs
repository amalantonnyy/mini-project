using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class Feedback : System.Web.UI.Page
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
                    //Response.Redirect("Home2.aspx");
                }
                else
                {
                    txtEmail.Text = Session["email"].ToString();
                    txtName.Text = Session["fullname"].ToString();
                    master.PublicMenu.Visible = false;
                    master.CustomerMenu.Visible = true;
                }
            }
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                main m = new main();
                string rid = Session["regid"].ToString();
                string name = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
             
                string feedback = txtFeedback.Text.Trim();

               

                // Insert feedback (create method in mainclass)
                m.insertfeedback(rid, name, email, feedback, DateTime.Now.ToString(("yyyy-MM-dd")));

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Thank you! Your feedback has been submitted.";

                //txtName.Text = "";
                //txtEmail.Text = "";
               
                txtFeedback.Text = "";
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error: " + ex.Message;
            }
        }
    }
}
