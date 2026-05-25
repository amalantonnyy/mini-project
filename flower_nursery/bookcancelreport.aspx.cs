using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class bookcancelreport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var master = (customer)this.Master;
            main m = new main();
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
              //  DropDownList1.DataSource = m.getdatacategory();
              //  DropDownList1.DataTextField = "cname";
               // DropDownList1.DataValueField = "cid";
               // DropDownList1.DataBind();

               // DropDownList2.DataSource = m.getdataherb();
               // DropDownList2.DataTextField = "hname";
                //DropDownList2.DataValueField = "hid";
               // DropDownList2.DataBind();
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
                Repeater1.DataSource = m.getbookingcancelbydate(Convert.ToDateTime(TextBox1.Text).ToString("yyyy-MM-dd"), Session["regid"].ToString());
                Repeater1.DataBind();
            }
        }

    }
   

    
    }
