<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="datereport1.aspx.cs" Inherits="flower_nursery.datereport1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style type="text/css">
        .auto-style1 {
            width: 100%;
            margin-top: 20px;
        }

        .report-container {
            background: #ffffff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .report-container h2 {
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            margin-bottom: 20px;
            text-align: center;
            color: #333;
        }

        .date-input {
            padding: 8px 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            width: 250px;
            font-size: 15px;
        }

        .btn-search {
            background-color: #28a745;
            color: #fff;
            padding: 8px 18px;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            margin-left: 10px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .btn-search:hover {
            background-color: #218838;
        }

        table.table {
            margin-top: 20px;
            border-radius: 10px;
            overflow: hidden;
        }

        table.table th {
            background-color: #343a40;
            color: #fff;
            text-align: center;
            font-weight: 600;
        }

        table.table td {
            text-align: center;
            vertical-align: middle;
        }

        table.table tbody tr:hover {
            background-color: #f2f2f2;
            transition: background 0.3s ease;
        }

        .plant-img {
            border-radius: 8px;
            object-fit: cover;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <h2>📅 Date Wise Report</h2>
        <table class="auto-style1">
            <tr>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server" CssClass="date-input" TextMode="Date"></asp:TextBox>
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Search" CssClass="btn-search" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Repeater ID="Repeater1" runat="server">
                        <HeaderTemplate>
                            <table border="1" id="example" class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>Customer Id</th>
                                        <th>Plant Name</th>
                                        <th>Image</th>
                                        <th>Quantity</th>
                                        <th>Price</th>
                                        <th>Total</th>
                                    </tr>
                                </thead>
                                <tbody>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("regid") %></td>
                                <td><%# Eval("pname") %></td>
                                <td>
                                    <asp:Image ID="Image2" runat="server" CssClass="plant-img" Height="70px"
                                        ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>'
                                        Width="124px" />
                                </td>
                                <td><%# Eval("quantity") %></td>
                                <td>₹ <%# Eval("price") %></td>
                                <td><strong>₹ <%# Eval("total") %></strong></td>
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
    </div>
</asp:Content>
