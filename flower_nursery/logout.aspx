<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="flower_nursery.Logout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Logout</title>
    <meta http-equiv="refresh" content="2;url=Login.aspx" />
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0fff0;
            text-align: center;
            padding-top: 100px;
        }
        .message {
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #ccc;
            display: inline-block;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="message">
            <h2>You have been logged out successfully.</h2>
            <p>Redirecting to login page...</p>
        </div>
</asp:Content>
