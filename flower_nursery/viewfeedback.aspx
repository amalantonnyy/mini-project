<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="viewfeedback.aspx.cs" Inherits="flower_nursery.viewfeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style3 {
            text-align: center;
            font-size: xx-large;
        }
        .btn {
            background-color: #2980b9;
            color: white !important;
            border: none;
            padding: 10px 18px;
            font-weight: 700;
            font-size: 14px;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.15s ease;
            box-shadow: 0 3px 6px rgba(41, 128, 185, 0.4);
            user-select: none;
        }
        .btn:hover
        {
            background-color: #1c5980;
            transform: scale(1.05);
        }
        .btn:active
        {
            transform: scale(0.95);
        }

        /*Table Styling*/
        table#example {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            font-size: 15px;
     
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            animation: fadeIn 0.5s ease forwards;
            opacity: 0; /* start hidden for fade in */
            border-radius: 6px;
            overflow: hidden;
        }
        table#example thead {
            background-color: #2980b9;
            color: white;
        }
        table#example th, table#example td {
            padding: 12px 18px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }
        table#example tbody tr:hover {
            background-color: #8dfa41;
            cursor: pointer;
        }

        /* Fade-in animation */
        @keyframes fadeIn {
            to {
                opacity: 1;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style3"><strong>Customer Feedbacks</strong></td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Repeater ID="Repeater1" runat="server">
                    <HeaderTemplate>
                        <table border="1" id="example" class="table table-striped table-fixed table-dark">
                            <thead>
                            <tr>
                                <th>Sl No.</th>
                                <th>Reg id</th>
                                <th>Customer Name</th>
                                 <th>Customer Email</th>
                               
                                <th>Feedback</th>
                                <th>Feedback Date</th>
                            </tr>
                                </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Container.ItemIndex + 1 %></td> 
                            <td><%# Eval("regid") %></td>
                            <td><%# Eval("fullname") %></td>
                            <td><%# Eval("email") %></td>
                          
                            <td><%# Eval("feedback") %></td>
                            <td><%# Convert.ToDateTime(Eval("fdate")).ToString("yyyy-MM-dd") %></td>
                        </tr>
                            
                    </ItemTemplate>
                    <FooterTemplate>
                        </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>

            </td>
        </tr>
    </table>
</asp:Content>
