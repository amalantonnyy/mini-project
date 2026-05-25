<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="forgotpass.aspx.cs" Inherits="flower_nursery.forgotpass" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Forgot Password - Online Herb Store</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            margin: 0;
            overflow-x: hidden;
        }

        .container {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
            padding: 40px 50px;
            max-width: 400px;
            width: 100%;
            position: relative;
            animation: fadeInUp 0.8s ease forwards;
            opacity: 0;
            transform: translateY(30px);
        }

        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .container h2 {
            margin-bottom: 10px;
            font-weight: 700;
            color: #2e7d32;
            text-align: center;
            font-size: 28px;
            letter-spacing: 1px;
        }

        input[type="text"],
        input[type="password"],
        .aspNetTextBox {
            width: 100%;
            padding: 14px 18px;
            border: 2px solid #cfcfcf;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 400;
            background-color: #f9fff9;
            transition: all 0.3s ease;
            outline: none;
            margin-bottom: 15px;
        }

            input[type="text"]:focus,
            input[type="password"]:focus,
            .aspNetTextBox:focus {
                border-color: #4caf50;
                box-shadow: 0 0 6px #4caf50;
                background-color: #fff;
            }

        .btn {
            background: linear-gradient(90deg, #43cea2, #185a9d);
            border: none;
            color: white;
            width: 100%;
            padding: 15px 0;
            font-size: 17px;
            font-weight: 700;
            border-radius: 25px;
            cursor: pointer;
            letter-spacing: 1px;
            box-shadow: 0 6px 12px rgba(67, 206, 162, 0.6);
            transition: all 0.35s ease;
        }

            .btn:hover,
            .btn:focus {
                background: linear-gradient(90deg, #2abf84, #0e3d66);
                box-shadow: 0 8px 15px rgba(42, 191, 132, 0.8);
                transform: translateY(-2px);
            }

        .message {
            text-align: center;
            font-weight: 600;
            margin-bottom: 15px;
            display: block;
            color: #d32f2f; /* red error */
        }

        @media (max-width: 480px) {
            .container {
                padding: 30px 20px;
                width: 90%;
            }

                .container h2 {
                    font-size: 24px;
                }

            .btn {
                font-size: 15px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <div class="container">
            <h2>Forgot Password</h2>

            <asp:Label ID="lblMessage" runat="server" CssClass="message" />

            <asp:TextBox ID="txtEmail" runat="server" Placeholder="Enter your email"></asp:TextBox>
            <asp:Button ID="btnSendCode" runat="server" Text="Send Verification Code" CssClass="btn" OnClick="btnSendCode_Click" />

            <asp:TextBox ID="txtCode" runat="server" Placeholder="Enter verification code" Visible="false"></asp:TextBox>
            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" Placeholder="Enter new password" Visible="false"></asp:TextBox>
        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" Placeholder="Enter confirm password" Visible="false"></asp:TextBox>
            <asp:Button ID="btnResetPassword" runat="server" Text="Reset Password" CssClass="btn" Visible="false" OnClick="btnResetPassword_Click" />
        <asp:Button ID="btnback" runat="server" Text="Back" CssClass="btn" Visible="true" OnClick="btnback_Click" />
        </div>
    </div>
    </form>
</body>
</html>
