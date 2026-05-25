<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="welcome1.aspx.cs" Inherits="flower_nursery.welcome1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Background with soft green gradient */
        body {
            background: linear-gradient(to right, #a8e063, #56ab2f);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Center container */
        .welcome-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 80vh;
            text-align: center;
            flex-direction: column;
        }

        /* Animated heading */
        .welcome-text {
            font-size: 48px;
            font-weight: bold;
            text-shadow: 2px 2px 6px rgba(0,0,0,0.4);
            animation: fadeInDown 2s ease-in-out;
            color: #006400; /* Dark Green */
        }

        /* Subtext */
        .sub-text {
            font-size: 22px;
            margin-top: 15px;
            animation: fadeInUp 2s ease-in-out;
            color: #228B22; /* Forest Green */
        }

        /* Button style */
        .btn-dashboard {
            margin-top: 30px;
            padding: 12px 25px;
            background: #2e7d32;
            border: none;
            border-radius: 25px;
            color: #fff;
            font-size: 18px;
            cursor: pointer;
            transition: transform 0.3s, background 0.3s;
        }

        .btn-dashboard:hover {
            transform: scale(1.1);
            background: #1b5e20;
        }

        /* Animations */
        @keyframes fadeInDown {
            0% { opacity: 0; transform: translateY(-50px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeInUp {
            0% { opacity: 0; transform: translateY(50px); }
            100% { opacity: 1; transform: translateY(0); }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="welcome-container">
        <div class="welcome-text"> Welcome to Admin Dashboard </div>
        <div class="sub-text">Get Your Plant - Manage Your Nursery with Ease</div>
    </div>
</asp:Content>
