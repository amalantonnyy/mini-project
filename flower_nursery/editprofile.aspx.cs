using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class editprofile : System.Web.UI.Page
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
                }
                else
                {
                    master.PublicMenu.Visible = false;
                    master.CustomerMenu.Visible = true;
                }

                main m = new main();
                DataTable Dt = new DataTable();
                Dt = m.viewprofile(Session["regid"].ToString());
                if (Dt.Rows.Count > 0)
                {
                    txtName.Text = Dt.Rows[0]["fullname"].ToString();
                    lblemail.Text = Dt.Rows[0]["email"].ToString();
                    txtPhone.Text = Dt.Rows[0]["phn"].ToString();
                   
                   
                }
            }
        }

        // Save profile info
        protected void btnSave_Click(object sender, EventArgs e)
        {
            var master = (customer)this.Master;
            main m = new main();
           
            if (Session["regid"] != null)
            {
                //DataTable dt=new DataTable();
                //bool count=m.checkphone(txtPhone.Text);
                DataTable Dt = m.viewprofile(Session["regid"].ToString());
                string currentPhone = Dt.Rows[0]["phn"].ToString();
                if (txtPhone.Text != currentPhone)
                {
                    if (m.checkphone(txtPhone.Text))
                    {
                        lblProfileMessage.Text = "⚠️Phone Number already exists!";
                    }

                }
                m.updateprofile( txtName.Text, txtPhone.Text, Session["regid"].ToString());
                lblProfileMessage.Text = "✅ Profile updated successfully!";
                string redirectScript = "setTimeout(function(){ window.location='myprofile.aspx'; }, 5000);";
                ClientScript.RegisterStartupScript(this.GetType(), "RedirectScript", redirectScript, true);

            }
            else
            {
                master.PublicMenu.Visible = false;
                master.CustomerMenu.Visible = true;
                Response.Redirect("Login.aspx");
            }
            /*try
            {
                string imgPath = "";
                if (fileProfilePic.HasFile)
                {
                    string folderPath = Server.MapPath("~/uploads/");
                    if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                    string fileName = Path.GetFileName(fileProfilePic.PostedFile.FileName);
                    string savePath = "~/uploads/" + fileName;
                    fileProfilePic.SaveAs(folderPath + fileName);
                    imgPath = savePath;
                }


                lblProfileMessage.Text = "✅ Profile updated successfully!";
                LoadProfile();
            }
            catch (Exception ex)
            {
                lblProfileMessage.Text = "Error: " + ex.Message;
            }*/
        }

        // Generate OTP and show panel
        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            string email = lblemail.Text.Trim();

            main m = new main();

            if (m.EmailExists(email))
            {
                string otp = new Random().Next(100000, 999999).ToString();
                Session["ResetOTP"] = otp;
                Session["ResetOTPExpiry"] = DateTime.Now.AddMinutes(10);

                SendOTPEmail(lblemail.Text.Trim(), otp);

                pnlOTPChange.Visible = true;
                lblPasswordMessage.Text = "✅ OTP sent to your email! (valid for 10 minutes)";
            }
            else
            {
                lblPasswordMessage.Text = "Email not found.";
            }
        }

        private void SendOTPEmail(string email, string otp)
        {
            try
            {
                MailMessage mm = new MailMessage("getyourplant7@gmail.com", email);
                mm.Subject = "Change Password OTP";
                mm.Body = $"Your  OTP for changing password is: {otp} .It will expire in 10 minutes.";
                mm.IsBodyHtml = true;

                SmtpClient smtp = new SmtpClient();
                smtp.Host = "smtp.gmail.com";
                smtp.Port = 587;
                smtp.Credentials = new NetworkCredential("getyourplant7@gmail.com", "rhrq rovq nwbq vuwe");
                smtp.EnableSsl = true;
                smtp.Send(mm);
            }
            catch (Exception ex)
            {
                lblPasswordMessage.Text = "Error sending OTP: " + ex.Message;
            }
        }

        // Verify OTP and update password
        protected void btnSubmitOTP_Click(object sender, EventArgs e)
        {
            string enteredOTP = txtOTP.Text.Trim();
            string newPass = txtNewPassword.Text.Trim();
            string confirmPass = txtConfirmPassword.Text.Trim();
            if (Session["ResetOTP"] == null || Session["ResetOTPExpiry"] == null)
            {
                lblPasswordMessage.Text = "⚠️ OTP expired, please generate again.";
                return;
            }
            DateTime expiry = (DateTime)Session["ResetOTPExpiry"];
            if (DateTime.Now > expiry)
            {
                lblPasswordMessage.Text = "⚠️ OTP expired. Please request a new one.";
                Session.Remove("ResetOTP");
                Session.Remove("ResetOTPExpiry");
                return;
            }
            /*if (Session["ResetOTP"] == null)
            {
                lblPasswordMessage.Text = "⚠️ OTP expired, please generate again.";
                return;
            }*/

            if (enteredOTP != Session["ResetOTP"].ToString())
            {
                lblPasswordMessage.Text = "❌ Invalid OTP.";
                return;
            }

            if (newPass != confirmPass)
            {
                lblPasswordMessage.Text = "⚠️ Passwords didn't match.";
                return;
            }
            main m = new main();
            m.UpdatePassword(lblemail.Text, newPass);
            lblPasswordMessage.Text = "✅ Password changed successfully! You will redirct to profile within 5 seconds...";
            pnlOTPChange.Visible = false;
            Session.Remove("ResetOTP"); // Clear OTP
            Session.Remove("ResetOTPExpiry");
            string redirectScript = "setTimeout(function(){ window.location='viewprofile.aspx'; }, 5000);";
            ClientScript.RegisterStartupScript(this.GetType(), "RedirectScript", redirectScript, true);
        }
    }
}
