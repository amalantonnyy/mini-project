using System;
using System.Data;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            // 1️⃣ Check empty fields
            if (string.IsNullOrWhiteSpace(TextBox1.Text) ||
                string.IsNullOrWhiteSpace(TextBox2.Text) ||
                string.IsNullOrWhiteSpace(TextBox3.Text) ||
                string.IsNullOrWhiteSpace(TextBox4.Text) ||
                string.IsNullOrWhiteSpace(TextBox5.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    "Swal.fire('Error!','All fields are required!','error');", true);
                return;
            }

            // 2️⃣ Check password match
            if (TextBox4.Text != TextBox5.Text)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    "Swal.fire('Error!','Passwords do not match!','error');", true);
                return;
            }

            // 3️⃣ Validate name, phone, and password again (server-side safety)
            if (!System.Text.RegularExpressions.Regex.IsMatch(TextBox1.Text, @"^[A-Za-z\s]+$"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    "Swal.fire('Error!','Name must contain only letters!','error');", true);
                return;
            }

            if (!System.Text.RegularExpressions.Regex.IsMatch(TextBox3.Text, @"^[0-9]{10}$"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    "Swal.fire('Error!','Phone number must be 10 digits!','error');", true);
                return;
            }

            if (TextBox4.Text.Length < 6)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    "Swal.fire('Error!','Password must be at least 6 characters long!','error');", true);
                return;
            }

            try
            {
                main m1 = new main();
                DataTable Dt = m1.checkemail_phone(TextBox2.Text, TextBox3.Text);

                // 4️⃣ Check if email or phone already exists
                if (Dt.Rows.Count > 0)
                {
                    Label1.Text = "Email or contact number is already taken.";
                    return;
                }

                // 5️⃣ If not exists — insert record
                m1.insertreg(TextBox1.Text, TextBox2.Text, TextBox3.Text, TextBox4.Text);

                // 6️⃣ Show success popup + redirect
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertRedirect",
                    "Swal.fire({title: 'Success!', text: 'Registration successful!', icon: 'success'}).then(() => { window.location='login.aspx'; });",
                    true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                    $"Swal.fire('Error!','{ex.Message}','error');", true);
            }
        }
    }
}
