<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="category1.aspx.cs" Inherits="flower_nursery.category1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <style>
        /* Modern color scheme with floral tones */
        :root {
            --primary: #4CAF50;
            --primary-dark: #2E7D32;
            --primary-light: #C8E6C9;
            --accent: #FF9800;
            --text: #263238;
            --text-light: #78909C;
            --background: #F9F9F9;
            --card-bg: #FFFFFF;
            --border: #E0E0E0;
        }
        
        /* Page styling */
        .report-container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 25px;
            background: var(--background);
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            animation: fadeIn 0.8s ease-out;
        }
        
        .page-title {
            color: var(--primary-dark);
            text-align: center;
            margin-bottom: 30px;
            font-weight: 600;
            font-size: 28px;
            position: relative;
            padding-bottom: 15px;
        }
        
        .page-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(to right, var(--primary-light), var(--primary));
            border-radius: 2px;
        }
        
        /* Filter section styling */
        .filter-section {
            display: flex;
            gap: 15px;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            margin-bottom: 35px;
            padding: 20px;
            background: var(--card-bg);
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
            animation: slideUp 0.5s ease-out;
        }
        
        .styled-dropdown {
            padding: 12px 20px;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: var(--card-bg);
            font-size: 16px;
            color: var(--text);
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            min-width: 250px;
            background-image: url('data:image/svg+xml;utf8,<svg fill="%234CAF50" height="24" viewBox="0 0 24 24" width="24" xmlns="http://www.w3.org/2000/svg"><path d="M7 10l5 5 5-5z"/></svg>');
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 16px;
            appearance: none;
        }
        
        .styled-dropdown:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
        }
        
        /* Button styling with effects */
        .styled-button {
            background: linear-gradient(to right, var(--primary), var(--primary-dark));
            color: white;
            border: none;
            padding: 12px 28px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(76, 175, 80, 0.3);
            position: relative;
            overflow: hidden;
        }
        
        .styled-button:before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: all 0.5s ease;
        }
        
        .styled-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 14px rgba(76, 175, 80, 0.4);
        }
        
        .styled-button:hover:before {
            left: 100%;
        }
        
        .styled-button:active {
            transform: translateY(0);
            box-shadow: 0 4px 6px rgba(76, 175, 80, 0.3);
        }
        
        /* Table styling */
        .table-container {
            background: var(--card-bg);
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            animation: slideUp 0.7s ease-out;
        }
        
        .report-table {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
        }
        
        .report-table th {
            background: linear-gradient(to right, var(--primary), var(--primary-dark));
            color: white;
            padding: 16px 15px;
            text-align: left;
            font-weight: 600;
            position: relative;
        }
        
        .report-table th:after {
            content: '';
            position: absolute;
            right: 0;
            top: 50%;
            transform: translateY(-50%);
            height: 60%;
            width: 1px;
            background: rgba(255, 255, 255, 0.2);
        }
        
        .report-table th:last-child:after {
            display: none;
        }
        
        .report-table td {
            padding: 14px 15px;
            border-bottom: 1px solid var(--border);
            color: var(--text);
            transition: all 0.3s ease;
        }
        
        .report-table tr:last-child td {
            border-bottom: none;
        }
        
        .report-table tr {
            transition: all 0.3s ease;
        }
        
        .report-table tr:nth-child(even) {
            background-color: rgba(200, 230, 201, 0.3);
        }
        
        .report-table tr:hover {
            background-color: var(--primary-light);
        }
        
        .report-table tr:hover td {
            transform: translateX(5px);
        }
        
        .empty-message {
            text-align: center;
            padding: 40px;
            color: var(--text-light);
            font-style: italic;
            animation: fadeIn 1s ease;
        }
        
        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @keyframes slideUp {
            from { 
                opacity: 0;
                transform: translateY(20px);
            }
            to { 
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* Responsive adjustments */
        @media (max-width: 768px) {
            .filter-section {
                flex-direction: column;
                align-items: stretch;
            }
            
            .styled-dropdown {
                width: 100%;
                min-width: auto;
            }
            
            .report-table {
                font-size: 14px;
            }
            
            .report-table th,
            .report-table td {
                padding: 10px 8px;
            }
            
            .table-container {
                overflow-x: auto;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="report-container">
        <h2 class="page-title">Flower Nursery Item Sales Report</h2>
        
        <div class="filter-section">
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="styled-dropdown">
            </asp:DropDownList>
            
            <asp:Button ID="Button1" runat="server" Text="Generate Report" OnClick="Button1_Click" CssClass="styled-button" />
        </div>
        
        <div class="table-container">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="report-table">
                        <thead>
                            <tr>
                                <th>Customer ID</th>
                                <th>Category</th>
                                 <th>Item </th>
                                <th>Quantity</th>
                                <th>Price</th>
                                <th>Total Price</th>
                                <th>Date of Purchase</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("regid") %></td>
                         <td><%# Eval("cname") %></td>
                        <td><%# Eval("pname") %></td>
                        <td><%# Eval("quantity") %></td>
                        <td><%# Eval("price", "{0:C}") %></td>
                        <td><%# Eval("total", "{0:C}") %></td>
                        <td><%# Eval("date", "{0:MMM dd, yyyy}") %></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                    
                    <%-- Show message if no records found --%>
                    <%# (Container.NamingContainer is RepeaterItem && ((RepeaterItem)Container.NamingContainer).ItemIndex == -1) ? 
                        "<div class='empty-message'>No records found for the selected criteria</div>" : "" %>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>

    <script>
        // Add animation to table rows when they are loaded
        document.addEventListener('DOMContentLoaded', function() {
            // Animate table rows with a slight delay between each
            const rows = document.querySelectorAll('.report-table tr');
            rows.forEach((row, index) => {
                row.style.animationDelay = `${index * 0.05}s`;
            });
            
            // Add click effect to button
            const button = document.getElementById('<%= Button1.ClientID %>');
            if (button) {
                button.addEventListener('click', function(e) {
                    // Create ripple effect
                    const ripple = document.createElement('span');
                    ripple.classList.add('ripple-effect');
                    this.appendChild(ripple);
                    
                    // Get position of click
                    const rect = this.getBoundingClientRect();
                    const size = Math.max(rect.width, rect.height);
                    const x = e.clientX - rect.left - size/2;
                    const y = e.clientY - rect.top - size/2;
                    
                    // Set ripple position and size
                    ripple.style.width = ripple.style.height = size + 'px';
                    ripple.style.left = x + 'px';
                    ripple.style.top = y + 'px';
                    
                    // Remove ripple after animation completes
                    setTimeout(() => {
                        ripple.remove();
                    }, 600);
                });
            }
        });
    </script>
    
    <style>
        /* Ripple effect for button */
        .ripple-effect {
            position: absolute;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.4);
            transform: scale(0);
            animation: ripple 0.6s linear;
        }
        
        @keyframes ripple {
            to {
                transform: scale(2.5);
                opacity: 0;
            }
        }
    </style>
</asp:Content>
