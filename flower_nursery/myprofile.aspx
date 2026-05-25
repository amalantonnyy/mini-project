<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="myprofile.aspx.cs" Inherits="flower_nursery.myprofile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <title>My Profile</title>
<title>My Profile</title>
    <style>
        .container {
            width: 400px;
            margin: 50px auto;
            padding: 20px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.15);
            text-align: center;
        }
        img {
            border-radius: 50%;
            margin-bottom: 15px;
        }
        /* Button */
        .btn {
            display: inline-block;
            background: #2d6a4f;
            color: #fff;
            border: none;
            padding: 10px 22px;
            margin-top: 20px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.2s ease;
        }

            .btn:hover {
                background: #1b4332;
                transform: scale(1.05);
            }
        .auto-style1 {
            text-align: justify;
        }
        .auto-style2 {
            font-size: x-large;
        }
        .auto-style3 {
            font-size: x-large;
            font-weight: bold;
        }
        /*PostBackUrl="updateprofile.aspx"*/
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <div class="container">
            <h2 class="auto-style1"><span class="auto-style2">Name</span> :<asp:Label ID="lblName" runat="server" /></h2>
            <p class="auto-style1"><span class="auto-style3">Email:</span> <asp:Label ID="lblEmail" runat="server" CssClass="auto-style3" /></p>
            <p class="auto-style1"><span class="auto-style3">Phone:</span> <asp:Label ID="lblPhone" runat="server" CssClass="auto-style3" /></p>
            
            <asp:Button ID="btnedit" runat="server" Text="Edit Profile" CssClass="btn" onclick="btnedit_Click" />
        </div>
</asp:Content>
