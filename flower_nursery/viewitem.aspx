<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="viewitem.aspx.cs" Inherits="flower_nursery.viewitem" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');
        
        :root {
            --primary-color: #2e7d32;
            --primary-light: #4caf50;
            --accent-color: #8bc34a;
            --text-color: #333;
            --light-bg: #f8f9fa;
            --card-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            --hover-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
        }
        
        .product-container {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .product-title {
            text-align: center;
            margin-bottom: 2rem;
            color: var(--primary-color);
            font-size: 2rem;
            font-weight: 600;
            position: relative;
            padding-bottom: 10px;
        }
        
        .product-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background-color: var(--accent-color);
        }
        
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 2rem;
            padding: 1rem;
        }
        
        .product-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 1.5rem;
            text-align: center;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--hover-shadow);
        }
        
        .product-image {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 1rem;
            transition: transform 0.3s ease;
        }
        
        .product-card:hover .product-image {
            transform: scale(1.05);
        }
        
        .product-name {
            font-size: 1.2rem;
            font-weight: 500;
            margin: 0.5rem 0;
            color: var(--primary-color);
        }
        
        .product-price {
            font-size: 1.1rem;
            color: var(--text-color);
            margin-bottom: 1rem;
        }
        
        .price-label {
            font-weight: 500;
        }
        
        .price-value {
            color: var(--primary-dark);
            font-weight: 600;
        }
        
        .view-btn {
            display: inline-block;
            padding: 0.6rem 1.5rem;
            background-color: var(--primary-color);
            color: white;
            text-decoration: none;
            border-radius: 30px;
            margin-top: 0.5rem;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-weight: 500;
        }
        
        .view-btn:hover {
            background-color: var(--primary-light);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        /* Animation for cards */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .product-card {
            animation: fadeInUp 0.5s ease forwards;
            opacity: 0;
        }
        
        /* Delay animations for each card */
        .product-card:nth-child(1) { animation-delay: 0.1s; }
        .product-card:nth-child(2) { animation-delay: 0.2s; }
        .product-card:nth-child(3) { animation-delay: 0.3s; }
        .product-card:nth-child(4) { animation-delay: 0.4s; }
        .product-card:nth-child(5) { animation-delay: 0.5s; }
        .product-card:nth-child(6) { animation-delay: 0.6s; }
        .auto-style1 {
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 1rem;
            transition: transform 0.3s ease;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-container">
        <h1 class="product-title">Our Beautiful Plants</h1>
        
        <div class="product-grid">
            <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="3" CellSpacing="80" Height="500px" Width="400px">
                <ItemTemplate>
                    <div class="product-card">
                        <asp:Image ID="Image1" runat="server" CssClass="product-image" 
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' Height="205px" Width="250px" />
                        
                        <h3 class="product-name">
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("pname") %>'></asp:Label>
                        </h3>
                        
                        <div class="product-price">
                            <span class="price-label">Price: </span>
                            <span class="price-value">
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("price") %>'></asp:Label>
                            </span>
                        </div>
                        
                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="view-btn" 
                            CommandArgument='<%# Eval("pid") %>' OnClick="LinkButton1_Click">
                            View Details <i class="fas fa-arrow-right"></i>
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</asp:Content>