using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace flower_nursery
{
    public partial class forgotpass : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnSendCode_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();

            main m = new main();

            if (m.EmailExists(email))
            {
                string code = new Random().Next(100000, 999999).ToString();
                Session["VerificationCode"] = code;
                Session["CodeExpiry"] = DateTime.Now.AddMinutes(10);
                Session["ResetEmail"] = email;

                SendEmail(email, code);

                lblMessage.Text = "Verification code sent to your email.";
                txtCode.Visible = true;
                txtNewPassword.Visible = true;
                btnResetPassword.Visible = true;
                txtConfirmPassword.Visible = true;
            }
            else
            {
                lblMessage.Text = "Email not found.";
            }
        }


        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            string inputCode = txtCode.Text.Trim();
            string newPass = txtNewPassword.Text.Trim();
            string confirmPass = txtConfirmPassword.Text.Trim();
            if (Session["VerificationCode"] != null && Session["CodeExpiry"] != null)
            {
                DateTime expiry = (DateTime)Session["CodeExpiry"];

                if (DateTime.Now <= expiry)
                {
                    if (Session["VerificationCode"].ToString() == inputCode)
                    {
                        if (newPass != confirmPass)
                        {
                            lblMessage.Text = "⚠️ Passwords didn't match.";
                            return;
                        }

                        string email = Session["ResetEmail"].ToString();

                        main m = new main();
                        m.UpdatePassword(email, newPass);

                        lblMessage.Text = "Password reset successfull!";

                        // Clear session
                        Session.Remove("VerificationCode");
                        Session.Remove("ResetEmail");
                        //Response.Redirect("Login.aspx");
                        lblMessage.Text = "✅ Password reset successfull! You will be redirected to login Page in 5 seconds...";
                        string redirectScript = "setTimeout(function(){ window.location='login.aspx'; }, 5000);";
                        ClientScript.RegisterStartupScript(this.GetType(), "RedirectScript", redirectScript, true);
                    }
                    else
                    {
                        lblMessage.Text = "❌ Invalid verification code.";
                    }

                }
                else
                {
                    lblMessage.Text = "⚠️ Verification code expired. Please request a new one.";
                }
            }
            else
            {
                lblMessage.Text = "⚠️ No verification code found. Please try again.";
            }
        }

        private void SendEmail(string toEmail, string code)
        {
            try
            {
                MailMessage mail = new MailMessage();
                mail.To.Add(toEmail);
                mail.From = new MailAddress("getyourplant7@gmail.com"); // your email
                mail.Subject = "Your verification code";
                mail.Body = $"Your get your plant verification code is: {code}. It will expire in 10 minutes.";
                mail.IsBodyHtml = false;

                SmtpClient smtp = new SmtpClient();
                smtp.Host = "smtp.gmail.com"; // or your SMTP server
                smtp.Port = 587;
                smtp.Credentials = new NetworkCredential("getyourplant7@gmail.com", "rhrq rovq nwbq vuwe");
                smtp.EnableSsl = true;

                smtp.Send(mail);
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error sending email: " + ex.Message;
            }
        }
        protected void btnback_Click(object sender, EventArgs e)
        {
            Response.Redirect("login.aspx");
        }
    }
}
    