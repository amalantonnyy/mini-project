<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="paymentrep.aspx.cs" Inherits="flower_nursery.paymentrep" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

     <style type="text/css">
        /* Main Container */
        .report-container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }
        
        /* Header Styling */
        .report-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e8f5e9;
        }
        
        .report-title {
            color: #2e7d32;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .report-subtitle {
            color: #689f38;
            font-size: 16px;
            font-weight: 400;
        }
        
        /* Filter Section */
        .filter-section {
            background-color: #f1f8e9;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 25px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 15px;
        }
        
        .filter-label {
            font-weight: 600;
            color: #2c3e50;
            font-size: 16px;
            margin-right: 10px;
        }
        
        /* Input Styling */
        input[type="date"], input[type="text"] {
            width: 180px;
            padding: 10px 12px;
            border: 1.5px solid #81c784;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        input[type="date"]:focus {
            outline: none;
            border-color: #2e7d32;
            box-shadow: 0 0 8px rgba(46, 125, 50, 0.3);
        }
        
        /* Button Styling */
        .btn-custom {
            background-color: #2e7d32;
            color: white !important;
            border: none;
            padding: 10px 20px;
            font-weight: 600;
            font-size: 14px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 3px 6px rgba(46, 125, 50, 0.3);
        }
        
        .btn-custom:hover {
            background-color: #1b5e20;
            transform: translateY(-2px);
            box-shadow: 0 5px 8px rgba(46, 125, 50, 0.4);
        }
        
        .btn-custom:active {
            transform: translateY(0);
        }
        
        /* Results Section */
        .results-section {
            margin-top: 20px;
            overflow-x: auto;
        }
        
        /* Table Styling */
        .report-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
            animation: fadeIn 0.5s ease forwards;
            opacity: 0;
            border-radius: 8px;
            overflow: hidden;
        }
        
        .report-table thead {
            background-color: #2e7d32;
            color: white;
        }
        
        .report-table th {
            padding: 14px 18px;
            text-align: left;
            font-weight: 600;
        }
        
        .report-table td {
            padding: 12px 18px;
            border-bottom: 1px solid #e8f5e9;
        }
        
        .report-table tbody tr {
            transition: background-color 0.2s ease;
        }
        
        .report-table tbody tr:hover {
            background-color: #e8f5e9;
        }
        
        .report-table img {
            border-radius: 4px;
            border: 1px solid #ddd;
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 40px;
            color: #689f38;
        }
        
        .empty-state i {
            font-size: 50px;
            margin-bottom: 15px;
            display: block;
        }
        
        /* Fade-in animation */
        @keyframes fadeIn {
            to {
                opacity: 1;
            }
        }
        
        /* Responsive adjustments */
        @media (max-width: 768px) {
            .filter-section {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .report-table {
                font-size: 13px;
            }
            
            .report-table th,
            .report-table td {
                padding: 10px 12px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      <div class="report-container">
        <!-- Header Section -->
        <div class="report-header">
            <h1 class="report-title">Payment Report</h1>
            <p class="report-subtitle">View your payments to Get Your Plant</p>
        </div>
        
        <!-- Filter Section -->
        <div class="filter-section">
            <span class="filter-label">Select Date:</span>
            <asp:TextBox ID="TextBox1" runat="server" TextMode="Date"></asp:TextBox>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Generate Report" CssClass="btn-custom" />
        </div>
        
        <!-- Results Section -->
        <div class="results-section">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Sl No.</th>
                                <th>Plant Name</th>
                                <th>Image</th>
                                <th>Price</th>
                                <th>Quantity</th>
                                <th>Total Price</th>
                                <th>Payment Date</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Container.ItemIndex + 1 %></td> 
                        <td><%# Eval("pname") %></td>
                        <td>
                            <asp:Image ID="Image2" runat="server" Height="70px" 
                                ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' 
                                Width="124px" />
                        </td>
                        <td><%# Eval("price") %></td>
                        <td><%# Eval("quantity") %></td>
                        <td><%# Eval("total") %></td>
                        <td><%# Convert.ToDateTime(Eval("pdate")).ToString("yyyy-MM-dd") %></td>
                       <td>
    <span style='<%# Eval("status").ToString() == "2" ? "color:green;font-weight:600;" : "color:red;font-weight:600;" %>'>
        <%# Eval("status").ToString() == "2" ? "Paid" : Eval("status").ToString() == "3" ? "Refunded" : "Unknown" %>
    </span>
</td>

                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                    
                    <%-- Show message if no records found --%>
                    <asp:Label ID="lblEmpty" runat="server" Visible='<%# ((Repeater)Container.NamingContainer).Items.Count == 0 %>'>
                        <div class="empty-state">
                            <i>🌿</i>
                            <h3>No payments Found</h3>
                            <p>There are no payments done for the selected date</p>
                        </div>
                    </asp:Label>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
