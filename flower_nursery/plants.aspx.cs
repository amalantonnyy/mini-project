using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class plants : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


            {

                if (!IsPostBack)
                {
                    

                    main m1 = new main();
                    dropcat.DataSource = m1.getdata();
                    dropcat.DataTextField = "cname";
                    dropcat.DataValueField = "cid";
                    dropcat.DataBind();
                    Repeater1.DataSource = m1.getdataplants();
                    Repeater1.DataBind();
                }

            }
        }

        protected void inserttxt_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            byte[] imgByte = null;
            HttpPostedFile File = FileUpload1.PostedFile;
            if (File.ContentLength > 0)
            {
                imgByte = new Byte[File.ContentLength];
                File.InputStream.Read(imgByte, 0, File.ContentLength);
            }
            if (inserttxt.CommandName == "")
            {


                m1.insertplant(txtpname.Text, dropcat.SelectedValue, pricetxt.Text,txtdesc.Text,imgByte,TextBox1.Text);
                txtpname.Text = "";
                pricetxt.Text = "";
                txtdesc.Text = "";
                TextBox1.Text = "";

                    
            }

            else
            {

                m1.updateplant(txtpname.Text, dropcat.SelectedValue, pricetxt.Text, imgByte, txtdesc.Text,TextBox1.Text,inserttxt.CommandName);


            }

            Repeater1.DataSource = m1.getdataplants();
            Repeater1.DataBind();
        }

        protected void btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            DataTable Dt = new DataTable();
            Dt = cls.getplantdetails(bt.CommandName);
            if (Dt.Rows.Count > 0)
            {
                txtpname.Text = Dt.Rows[0]["pname"].ToString();
                dropcat.SelectedValue = Dt.Rows[0]["cid"].ToString();
                pricetxt.Text = Dt.Rows[0]["price"].ToString();

                Image3.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["image"], 0, ((byte[])Dt.Rows[0]["image"]).Length);
                txtdesc.Text = Dt.Rows[0]["description"].ToString();
                TextBox1.Text = Dt.Rows[0]["stock"].ToString();
                inserttxt.CommandName = Dt.Rows[0]["pid"].ToString();
            }

        }

     
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            cls.deleteplant(bt.CommandName);
            Repeater1.DataSource = cls.getdataplants();
            Repeater1.DataBind();
        }
        }
}