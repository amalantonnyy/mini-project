<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="paymentsuccess.aspx.cs" Inherits="flower_nursery.paymentsuccess" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <title>Payment Successful</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;

            /* Dark green gradient background for nursery theme */
            background: linear-gradient(135deg, #1e5631 0%, #145214 100%);
            color: #fff;
        }

        .container {
            background-color: #fff;
            max-width: 800px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            text-align: center;
            color: #333;
        }

        .icon {
            font-size: 90px;
            color: #00a54f;
            text-shadow: 0 0 15px rgba(0, 165, 79, 0.7);
        }

        h1 {
            color: #00a54f;
            margin-top: 15px;
        }

        .message {
            font-size: 22px;
            margin: 20px 0;
            color: #444;
        }

        .modern-btn {
            background: linear-gradient(135deg, #4CAF50, #2E7D32);
            color: white;
            border: none;
            border-radius: 12px;
            padding: 12px 25px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
        }

        .modern-btn:hover {
            background: linear-gradient(135deg, #66BB6A, #388E3C);
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.3);
        }

        .modern-btn:active {
            transform: scale(0.95);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <span class="icon">&#10004;</span>
            <h1><asp:Label ID="Label1" runat="server"></asp:Label></h1>
            <h1>Payment Successful</h1>

            <p class="message">
                Thank you <asp:Label ID="Label2" runat="server"></asp:Label> for purchasing!
            </p>

            <p class="message">
                <asp:Button ID="Button1" runat="server" 
                    CssClass="modern-btn" 
                    OnClick="Button1_Click" 
                    Text="Back to Home" />
            </p>
        </div>
    </form>
</body>
</html>
