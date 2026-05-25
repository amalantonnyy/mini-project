<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="viewcart.aspx.cs" Inherits="flower_nursery.viewcart" %>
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
        
        .cart-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }
        
        .cart-header {
            text-align: center;
            margin-bottom: 30px;
            position: relative;
        }
        
        .cart-title {
            font-size: 2.5rem;
            color: var(--primary-dark);
            margin-bottom: 10px;
            font-weight: 700;
        }
        
        .cart-subtitle {
            color: #666;
            font-size: 1.1rem;
        }
        
        .cart-table {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            margin-bottom: 30px;
            transition: all 0.3s ease;
            border-collapse: collapse;
            width: 100%;
        }
        
        .cart-table:hover {
            box-shadow: var(--hover-shadow);
        }
        
        .cart-table thead {
            background-color: var(--primary-color);
            color: white;
        }
        
        .cart-table th {
            padding: 18px 15px;
            text-align: left;
            font-weight: 600;
            font-size: 1.1rem;
        }
        
        .cart-table td {
            padding: 20px 15px;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }
        
        .cart-table tbody tr {
            transition: all 0.3s ease;
        }
        
        .cart-table tbody tr:hover {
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
            font-size: 1.1rem;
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
            font-size: 1.2rem;
        }
        
        .remove-btn {
            background: #ffebee;
            color: #d32f2f;
            border: none;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .remove-btn:hover {
            background: #ffcdd2;
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .cart-actions {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
            flex-wrap: wrap;
        }
        
        .action-btn {
            padding: 15px 30px;
            border: none;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            min-width: 200px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .buy-btn {
            background: var(--primary-color);
            color: white;
            box-shadow: 0 4px 6px rgba(46, 125, 50, 0.3);
        }
        
        .buy-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(46, 125, 50, 0.4);
        }
        
        .continue-btn {
            background: white;
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
        }
        
        .continue-btn:hover {
            background: #f1f8e9;
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
        }
        
        .empty-cart {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
        }
        
        .empty-cart-icon {
            font-size: 5rem;
            color: #ccc;
            margin-bottom: 20px;
        }
        
        .empty-cart-text {
            font-size: 1.5rem;
            color: #999;
            margin-bottom: 30px;
        }
        
        /* Animation for cart items */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .cart-table tbody tr {
            animation: fadeIn 0.5s ease forwards;
        }
        
        .cart-table tbody tr:nth-child(1) { animation-delay: 0.1s; }
        .cart-table tbody tr:nth-child(2) { animation-delay: 0.2s; }
        .cart-table tbody tr:nth-child(3) { animation-delay: 0.3s; }
        .cart-table tbody tr:nth-child(4) { animation-delay: 0.4s; }
        .cart-table tbody tr:nth-child(5) { animation-delay: 0.5s; }
        
        /* Responsive design */
        @media (max-width: 768px) {
            .cart-table thead {
                display: none;
            }
            
            .cart-table tr {
                display: block;
                margin-bottom: 20px;
                border-radius: 8px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            
            .cart-table td {
                display: block;
                text-align: right;
                padding: 15px;
                position: relative;
                border-bottom: 1px solid #eee;
            }
            
            .cart-table td:before {
                content: attr(data-label);
                position: absolute;
                left: 15px;
                top: 50%;
                transform: translateY(-50%);
                font-weight: 600;
                color: var(--primary-dark);
            }
            
            .cart-actions {
                flex-direction: column;
                align-items: center;
            }
            
            .action-btn {
                width: 100%;
                max-width: 300px;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cart-container">
        <div class="cart-header">
            <h1 class="cart-title">Your Plant Cart</h1>
            <p class="cart-subtitle">Review your selection and proceed to checkout</p>
        </div>
        
        <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
            <HeaderTemplate>
                <table class="cart-table">
                    <thead>
                        <tr>
                            <th>Sl No.</th>
                            <th>Plant Name</th>
                            <th>Plant Image</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Total Price</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td data-label="Sl No."><%# Container.ItemIndex + 1 %></td> 
                    <td data-label="Plant Name" class="plant-name"><%# Eval("pname") %></td>
                    <td data-label="Plant Image">
                        <asp:Image ID="Image2" runat="server" Height="70px" CssClass="plant-image" 
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' 
                            Width="124px" />
                    </td>
                    <td data-label="Price" class="plant-price">₹<%# Eval("price") %></td>
                    <td data-label="Quantity">
                        <span class="plant-quantity"><%# Eval("quantity") %></span>
                    </td>
                    <td data-label="Total Price" class="plant-total">₹<%# Eval("total") %></td>
                    <td data-label="Action">
                        <asp:Button ID="btnremove" OnClick="btnremove_Click" CommandName='<%# Eval("bid") %>' 
                            runat="server" Text="Remove" CssClass="remove-btn" />
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                
                <asp:Label ID="lblEmptyCart" runat="server" Text="Your cart is empty. Start adding some plants!" 
                    Visible='<%# Repeater1.Items.Count == 0 %>' CssClass="empty-cart">
                    <div class="empty-cart">
                        <div class="empty-cart-icon">🛒</div>
                        <div class="empty-cart-text">Your cart is empty. Start adding some plants!</div>
                        <asp:Button ID="btnContinueShopping" runat="server" OnClick="btncontinue_Click" 
                            Text="Continue Shopping" CssClass="action-btn continue-btn" />
                    </div>
                </asp:Label>
            </FooterTemplate>
        </asp:Repeater>
        
        <div class="cart-actions">
            <asp:Button ID="btnbuy" runat="server" OnClick="btnbuy_Click" Text="Checkout" CssClass="action-btn buy-btn" />
            <asp:Button ID="btncontinue" runat="server" OnClick="btncontinue_Click" Text="Continue Shopping" CssClass="action-btn continue-btn" />
        </div>
    </div>
</asp:Content>