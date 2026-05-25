using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class cat1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main cls = new main();
            if (!IsPostBack)
            {

                Repeater1.DataSource = cls.getdata();
                Repeater1.DataBind();

            }
        }
        protected void submitbtn_Click(object sender, EventArgs e)
        {

            main m1 = new main();
            byte[] imgByte = null;
            HttpPostedFile File = FileUpload1.PostedFile;
            if (File.ContentLength > 0)
            {
                imgByte = new Byte[File.ContentLength];
                File.InputStream.Read(imgByte, 0, File.ContentLength);

            }
            if (submitbtn.CommandName == "")
            {


                m1.insertcategory(txtcategory.Text, imgByte);
            }

            else
            {

                m1.updatecategory(txtcategory.Text, imgByte, submitbtn.CommandName);
            }
            Repeater1.DataSource = m1.getdata();
            Repeater1.DataBind();

        }
        protected void btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            DataTable Dt = new DataTable();
            Dt = cls.getdetails(bt.CommandName);
            if (Dt.Rows.Count > 0)
            {
                txtcategory.Text = Dt.Rows[0]["cname"].ToString();
                Image3.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["cimage"], 0, ((byte[])Dt.Rows[0]["cimage"]).Length);
                submitbtn.CommandName = Dt.Rows[0]["cid"].ToString();
            }
        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            cls.deletecategory(bt.CommandName);

            Repeater1.DataSource = cls.getdata();
            Repeater1.DataBind();
        }
}
}