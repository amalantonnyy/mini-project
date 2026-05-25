<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="flower_nursery.Feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container {
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            width: 500px;
            margin: auto;
            margin-top: 40px;
        }
        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #2b7a78;
        }
        .form-container label {
            display: block;
            margin: 10px 0 5px;
            font-weight: bold;
        }
        .form-container input, 
        .form-container textarea, 
        .form-container dropDownList {
            width: 100%;
            padding: 8px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }
        .form-container button, .form-container asp:Button {
            margin-top: 15px;
            width: 100%;
            padding: 10px;
            background: #2b7a78;
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
        }
        .body{
            background-color:#f0d9b1;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <h2>Feedback Form</h2>
        <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
        <br />

        <asp:Label AssociatedControlID="txtName" runat="server" Text="Name:" />
        
        <asp:Label ID="txtName" runat="server" CssClass="form-control" Text="" required="required"></asp:Label>
        
        <asp:Label AssociatedControlID="txtEmail" runat="server" Text="Email:" />
        <asp:Label ID="txtEmail" runat="server" CssClass="form-control" Text="" required="required"></asp:Label>

      


        <asp:Label AssociatedControlID="txtFeedback" runat="server" Text="Your Feedback:" />
        <asp:TextBox ID="txtFeedback" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" required="required" />

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" OnClick="btnSubmit_Click" CssClass="btn btn-primary" />
    </div>

</asp:Content>
