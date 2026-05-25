using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class userlist : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m = new main();
            if (!IsPostBack)
            {
                Repeater1.DataSource = m.getdatausers();
                Repeater1.DataBind();
            }
        }
    }
}

        
    