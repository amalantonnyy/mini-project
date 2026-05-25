<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="datereport.aspx.cs" Inherits="flower_nursery.datereport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
       <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style type="text/css">
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');
        
        :root {
            --primary-color: #2e7d32;
            --primary-light: #4caf50;
            --primary-dark: #1b5e20;
            --accent-color: #8bc34a;
            --text-light: #c8e6c9;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --text-color: #333;
            --light-bg: #f8f9fa;
            --card-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            --hover-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f5f7f9;
            color: var(--text-color);
        }
        
        .report-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }
        
        .report-header {
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            animation: fadeIn 0.8s ease;
        }
        
        .report-title {
            font-size: 2.5rem;
            color: var(--primary-dark);
            margin-bottom: 10px;
            font-weight: 700;
        }
        
        .report-subtitle {
            color: #666;
            font-size: 1.1rem;
            margin-bottom: 30px;
        }
        
        .date-filter {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: var(--card-shadow);
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
            animation: slideUp 0.5s ease;
        }
        
        .date-input {
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-family: 'Poppins', sans-serif;
            font-size: 1rem;
            transition: all 0.3s ease;
            min-width: 200px;
        }
        
        .date-input:focus {
            border-color: var(--primary-color);
            outline: none;
            box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.2);
        }
        
        .generate-btn {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(46, 125, 50, 0.3);
        }
        
        .generate-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(46, 125, 50, 0.4);
        }
        
        .report-table {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            margin-bottom: 30px;
            transition: all 0.3s ease;
            border-collapse: collapse;
            width: 100%;
            animation: fadeIn 0.8s ease;
        }
        
        .report-table:hover {
            box-shadow: var(--hover-shadow);
        }
        
        .report-table thead {
            background-color: var(--primary-color);
            color: white;
        }
        
        .report-table th {
            padding: 18px 15px;
            text-align: left;
            font-weight: 600;
            font-size: 1.1rem;
        }
        
        .report-table td {
            padding: 20px 15px;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }
        
        .report-table tbody tr {
            transition: all 0.3s ease;
        }
        
        .report-table tbody tr:hover {
            background-color: rgba(139, 195, 74, 0.05);
            transform: translateY(-2px);
        }
        
        .plant-image {
            border-radius: 8px;
            transition: transform 0.3s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .plant-image:hover {
            transform: scale(1.05);
        }
        
        .plant-name {
            font-weight: 600;
            color: var(--primary-dark);
            font-size: 1.1rem;
        }
        
        .plant-price {
            font-weight: 600;
            color: var(--primary-color);
        }
        
        .plant-quantity {
            background: #f1f8e9;
            padding: 5px 12px;
            border-radius: 20px;
            font-weight: 500;
            display: inline-block;
        }
        
        .plant-total {
            font-weight: 700;
            color: var(--primary-dark);
            font-size: 1.1rem;
        }
        
        .no-data {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            animation: fadeIn 0.8s ease;
        }
        
        .no-data-icon {
            font-size: 5rem;
            color: #ccc;
            margin-bottom: 20px;
        }
        
        .no-data-text {
            font-size: 1.5rem;
            color: #999;
            margin-bottom: 10px;
        }
        
        .no-data-subtext {
            color: #777;
            margin-bottom: 30px;
        }
        
        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .report-table tbody tr {
            animation: slideUp 0.5s ease forwards;
        }
        
        .report-table tbody tr:nth-child(1) { animation-delay: 0.1s; }
        .report-table tbody tr:nth-child(2) { animation-delay: 0.2s; }
        .report-table tbody tr:nth-child(3) { animation-delay: 0.3s; }
        .report-table tbody tr:nth-child(4) { animation-delay: 0.4s; }
        .report-table tbody tr:nth-child(5) { animation-delay: 0.5s; }
        
        /* Responsive design */
        @media (max-width: 768px) {
            .report-table thead {
                display: none;
            }
            
            .report-table tr {
                display: block;
                margin-bottom: 20px;
                border-radius: 8px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            
            .report-table td {
                display: block;
                text-align: right;
                padding: 15px;
                position: relative;
                border-bottom: 1px solid #eee;
            }
            
            .report-table td:before {
                content: attr(data-label);
                position: absolute;
                left: 15px;
                top: 50%;
                transform: translateY(-50%);
                font-weight: 600;
                color: var(--primary-dark);
            }
            
            .date-filter {
                flex-direction: column;
                align-items: stretch;
            }
            
            .date-input {
                width: 100%;
            }
            
            .generate-btn {
                width: 100%;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-container">
        <div class="report-header">
            <h1 class="report-title">Date Wise Booking Report</h1>
            <p class="report-subtitle">View plant orders filtered by specific dates</p>
        </div>
        
        <div class="date-filter">
            <asp:TextBox ID="TextBox1" runat="server" TextMode="Date" CssClass="date-input"></asp:TextBox>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Generate Report" CssClass="generate-btn" />
        </div>
        
        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table class="report-table">
                    <thead>
                        <tr>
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
                    <td data-label="Plant Name" class="plant-name"><%# Eval("pname") %></td>
                    <td data-label="Image">
                        <asp:Image ID="Image2" runat="server" Height="70px" CssClass="plant-image" 
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' 
                            Width="124px" />
                    </td>
                    <td data-label="Quantity">
                        <span class="plant-quantity"><%# Eval("quantity") %></span>
                    </td>
                    <td data-label="Price" class="plant-price">₹<%# Eval("price") %></td>
                    <td data-label="Total" class="plant-total">₹<%# Eval("total") %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                
                <asp:Label ID="lblNoData" runat="server" Text="No orders found for the selected date. Please try another date." 
                    Visible='<%# Repeater1.Items.Count == 0 %>' CssClass="no-data">
                    <div class="no-data">
                        <div class="no-data-icon">📅</div>
                        <div class="no-data-text">No orders found</div>
                        <div class="no-data-subtext">Please try selecting a different date</div>
                    </div>
                </asp:Label>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>