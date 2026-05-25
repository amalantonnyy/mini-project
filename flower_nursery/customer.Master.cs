using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class customer : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        public PlaceHolder PublicMenu
        {
            get { return phpublic; }
        }

        public PlaceHolder CustomerMenu
        {
            get { return phcustomer; }
        }
    }
}