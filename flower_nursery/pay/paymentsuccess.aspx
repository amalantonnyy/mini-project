<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="paymentsuccess.aspx.cs" Inherits="flower_nursery.booking" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Payment Successful</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f3f3f3;
        margin: 0;
        padding: 0;
    }

    .container {
        background-color: #fff;
        max-width: 800px;
        margin: 20px auto;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
        text-align: center;
    }

    .icon {
        font-size: 80px;
        color: #00a54f;
    }

    h1 {
        color: #00a54f;
        margin-top: 10px;
    }

    .message {
        font-size: 24px;
        margin-bottom: 20px;
    }

    .details {
        text-align: left;
        margin-top: 20px;
    }

        .details h2 {
            color: #333;
        }

        .details ul {
            list-style-type: none;
            padding: 0;
        }

            .details ul li {
                margin-bottom: 10px;
                color: #555;
            }

    .btn {
        display: inline-block;
        padding: 10px 20px;
        background-color: #00a54f;
        color: #fff;
        text-decoration: none;
        border-radius: 5px;
        margin-top: 20px;
        transition: background-color 0.3s;
    }

        .btn:hover {
            background-color: #008c47;
        }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
                <div class="container">
<span class="icon">&#10004;</span>
<h1>Payment Successful</h1>
<p class="message">Thank you!</p>
<%--<div class="details">
    <h2>Sponsoring Details</h2>
    <ul>
        <li><strong>Sponsor Name:</strong>
            <asp:Label ID="Label1" runat="server"></asp:Label>
        </li>
        <li><strong>Child name:</strong>
            <asp:Label ID="Label2" runat="server"></asp:Label>
        </li>
        <li><strong>Date:</strong>
            <asp:Label ID="Label3" runat="server"></asp:Label>
        </li>
         <li><strong>Amount:</strong>
            <asp:Label ID="Label4" runat="server"></asp:Label>
        </li>
       
    </ul>
</div>--%>

<a href="categoryview.aspx" class="btn">Back to Home</a>
        </div>
    </form>
</body>
</html>
