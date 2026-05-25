using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class admincancelreport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            main m = new main();

            if (string.IsNullOrWhiteSpace(TextBox1.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    "Swal.fire('Error!','You have to select a date!','error');", true);
            }
            else
            {
                DateTime selectedDate;
                if (!DateTime.TryParse(TextBox1.Text, out selectedDate))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        "Swal.fire('Error!','Invalid date format!','error');", true);
                    return;
                }

                Repeater1.DataSource = m.getbookingcancelbydatee(selectedDate.ToString("yyyy-MM-dd"));
                Repeater1.DataBind();
            }
        }
    }
}
