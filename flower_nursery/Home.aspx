<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="flower_nursery.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style type="text/css">

        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');
        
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
        
        .hero {
            background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)), url('https://images.unsplash.com/photo-1416879595882-3373a0480b5b?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            height: 500px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            padding: 0 20px;
        }
        
        .hero-content {
            max-width: 800px;
        }
        
        .hero h1 {
            font-size: 3rem;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        }
        
        .hero p {
            font-size: 1.2rem;
            margin-bottom: 30px;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
        }
        
        .btn {
            display: inline-block;
            background-color: var(--primary-color);
            color: white;
            padding: 12px 30px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }
        
        .btn:hover {
            background-color: var(--primary-dark);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        
        .section {
            padding: 60px 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 40px;
            color: var(--primary-dark);
            position: relative;
        }
        
        .section-title:after {
            content: '';
            display: block;
            width: 80px;
            height: 3px;
            background-color: var(--accent-color);
            margin: 15px auto 0;
        }
        
        .categories {
            display: flex;
            justify-content: space-between;
            gap: 25px;
            flex-wrap: wrap;
        }
        
        .category-card {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: transform 0.3s ease;
            width: calc(25% - 25px);
        }
        
        .category-card:hover {
            transform: translateY(-10px);
        }
        
        .category-img {
            height: 200px;
            overflow: hidden;
        }
        
        .category-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .category-card:hover .category-img img {
            transform: scale(1.1);
        }
        
        .category-info {
            padding: 20px;
            text-align: center;
        }
        
        .category-info h3 {
            margin-top: 0;
            color: var(--primary-dark);
        }
        
        .products {
            display: flex;
            justify-content: space-between;
            gap: 25px;
            flex-wrap: wrap;
        }
        
        .product-card {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            width: calc(25% - 25px);
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        .product-img {
            height: 250px;
            overflow: hidden;
            position: relative;
        }
        
        .product-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .product-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background-color: var(--accent-color);
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .product-info {
            padding: 20px;
        }
        
        .product-info h3 {
            margin-top: 0;
            color: var(--primary-dark);
        }
        
        .product-price {
            display: flex;
            justify-content: space-between;
            align-items: side;
            margin-top: 15px;
        }
        
        .price {
            font-weight: 600;
            color: var(--primary-color);
        }
        
        .old-price {
            text-decoration: line-through;
            color: #999;
            font-size: 0.9rem;
            margin-right: 10px;
        }
        
        .add-to-cart {
            background-color: var(--primary-color);
            color: white;
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .add-to-cart:hover {
            background-color: var(--primary-dark);
            transform: scale(1.1);
        }
        
        .features {
            background-color: var(--primary-light);
            color: white;
        }
        
        .features-grid {
            display: flex;
            justify-content: space-between;
            gap: 30px;
            flex-wrap: wrap;
        }
        
        .feature {
            text-align: center;
            padding: 20px;
            width: calc(25% - 30px);
        }
        
        .feature i {
            font-size: 3rem;
            margin-bottom: 20px;
            color: white;
        }
        
        .feature h3 {
            margin-top: 0;
        }
        
        .newsletter {
            background-color: #e8f5e9;
            text-align: center;
            padding: 60px 20px;
        }
        
        .newsletter-form {
            max-width: 500px;
            margin: 0 auto;
            display: flex;
            gap: 10px;
        }
        
        .newsletter-input {
            flex: 1;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 30px;
            font-family: 'Poppins', sans-serif;
        }
        
        footer {
            background-color: var(--primary-dark);
            color: white;
            padding: 40px 20px;
            text-align: center;
        }
        
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            gap: 30px;
            text-align: left;
            flex-wrap: wrap;
        }
        
        .footer-section {
            width: calc(33.333% - 30px);
        }
        
        .footer-section h3 {
            border-bottom: 2px solid var(--accent-color);
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        
        .footer-bottom {
            margin-top: 30px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding-top: 20px;
        }
        
        @media (max-width: 1000px) {
            .category-card, .product-card, .feature, .footer-section {
                width: calc(50% - 15px);
            }
        }
        
        @media (max-width: 600px) {
            .hero h1 {
                font-size: 2rem;
            }
            
            .category-card, .product-card, .feature, .footer-section {
                width: 100%;
            }
            
            .newsletter-form {
                flex-direction: column;
            }
        }

        /* 🌿 Featured Plants Section Styling */
        .featured-plants-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
            margin: 0 auto;
        }
        
        .plant-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            overflow: hidden;
            width: 300px;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
        }

        .plant-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--hover-shadow);
        }

        .plant-image-container {
            height: 220px;
            overflow: hidden;
            position: relative;
        }

        .plant-image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }

        .plant-card:hover .plant-image-container img {
            transform: scale(1.05);
        }

        .plant-info {
            padding: 20px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .plant-name {
            font-size: 1.3rem;
            font-weight: 600;
            color: var(--primary-dark);
            margin: 0 0 10px 0;
        }

        .plant-description {
            font-size: 0.95rem;
            color: #555;
            margin: 0 0 15px 0;
            line-height: 1.5;
            flex-grow: 1;
        }

        .plant-actions {
            display: flex;
            justify-content: center;
        }

        .add-cart-btn {
            background: var(--primary-color);
            color: #fff !important;
            padding: 10px 20px;
            border-radius: 30px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            font-family: 'Poppins', sans-serif;
            width: 100%;
            max-width: 200px;
        }

        .add-cart-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
        }

        @media (max-width: 1000px) {
            .plant-card {
                width: calc(50% - 25px);
            }
        }

        @media (max-width: 700px) {
            .plant-card {
                width: 100%;
                max-width: 400px;
            }
            
            .featured-plants-container {
                gap: 20px;
            }
        }
    </style>
    


    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="hero">
        <div class="hero-content">
            <h1>WELCOME&nbsp;&nbsp;<asp:Label ID="Label1" runat="server"></asp:Label></h1>
            <h1>Bring Nature Into Your Home</h1>
            <p>Discover the perfect plants to transform your living space into a green oasis. We offer a wide variety of indoor and outdoor plants delivered right to your doorstep.</p>
            <asp:HyperLink ID="hlShopNow" runat="server" CssClass="btn" NavigateUrl="~/categoryview.aspx">Shop Now</asp:HyperLink>
        </div>
    </div>

    <section id="products" class="section">
        <div class="container">
            <h2 class="section-title">Featured Plants</h2>
            <div class="featured-plants-container">
                <!-- Arabian Jasmine -->
                <div class="plant-card">
                    <div class="plant-image-container">
                        <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" Width="100%">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server"
                                    ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("image"), 0, ((byte[])Eval("image")).Length) %>' 
                                    Height="220px" Width="100%" />
                            </ItemTemplate>
                        </asp:DataList>
                    </div>
                    <div class="plant-info">
                        <asp:Label ID="Label2" runat="server" Text="Arabian Jasmine" CssClass="plant-name"></asp:Label>
                        <p class="plant-description">Fresh and aromatic. Perfect for your garden.</p>
                        <div class="plant-actions">
                            <asp:Button ID="Button1" runat="server" CssClass="add-cart-btn" Text="Add to Cart" OnClick="Button1_Click" />
                        </div>
                    </div>
                </div>

                <!-- Nandyarvattam -->
                <div class="plant-card">
                    <div class="plant-image-container">
                        <asp:DataList ID="DataList2" runat="server" RepeatDirection="Horizontal" Width="100%">
                            <ItemTemplate>
                                <asp:Image ID="Image2" runat="server"
                                    ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("image"), 0, ((byte[])Eval("image")).Length) %>' 
                                    Height="220px" Width="100%" />
                            </ItemTemplate>
                        </asp:DataList>
                    </div>
                    <div class="plant-info">
                        <asp:Label ID="Label3" runat="server" Text="Nandhyar Vattam" CssClass="plant-name"></asp:Label>
                        <p class="plant-description">Nandyarvattam is a medicinal plant valued for its anti-inflammatory, wound-healing, and pain-relieving properties</p>
                        <div class="plant-actions">
                            <asp:Button ID="Button2" runat="server" CssClass="add-cart-btn" Text="Add to Cart" OnClick="Button2_Click" />
                        </div>
                    </div>
                </div>

                <!-- Ivy -->
                <div class="plant-card">
                    <div class="plant-image-container">
                        <asp:DataList ID="DataList3" runat="server" RepeatDirection="Horizontal" Width="100%">
                            <ItemTemplate>
                                <asp:Image ID="Image3" runat="server"
                                    ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("image"), 0, ((byte[])Eval("image")).Length) %>' 
                                    Height="220px" Width="100%" />
                            </ItemTemplate>
                        </asp:DataList>
                    </div>
                    <div class="plant-info">
                        <asp:Label ID="Label4" runat="server" Text="Ivy" CssClass="plant-name"></asp:Label>
                        <p class="plant-description">Ivy is a versatile climbing plant that adds greenery to walls and trellises, perfect for both indoor and outdoor spaces.</p>
                        <div class="plant-actions">
                            <asp:Button ID="Button3" runat="server" CssClass="add-cart-btn" Text="Add to Cart" OnClick="Button3_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

     <section class="section features">
        <div class="container">
            <h2 class="section-title">Why Choose Us</h2>
            <div class="features-grid">
                <div class="feature">
                    <i class="fas fa-truck"></i>
                    <h3>Free Delivery</h3>
                    <p>Free shipping</p>
                </div>
                
                <div class="feature">
                    <i class="fas fa-seedling"></i>
                    <h3>Quality Plants</h3>
                    <p>Healthy plants from trusted growers</p>
                </div>
                
                <div class="feature">
                    <i class="fas fa-undo"></i>
                    <h3>30-Day Guarantee</h3>
                    <p>We guarantee our plants for 30 days</p>
                </div>
            </div>
        </div>
    </section>

    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <h3>Get Your Plant</h3>
                <p>Bringing nature to your doorstep with quality plants and exceptional service.</p>
            </div>
            
            <div class="footer-section">
                <h3>Contact Info</h3>
                <p><i class="fas fa-map-marker-alt"></i> Fort kochi </p>
                <p><i class="fas fa-phone"></i> +91 99922 22999</p>
                <p><i class="fas fa-envelope"></i> <asp:HyperLink ID="hlEmail" runat="server" NavigateUrl="getyourplant@gmail.com">getyourplant@gmail.com</asp:HyperLink></p>
            </div>
        </div>
        
        <div class="footer-bottom">
            <p>&copy; 2023 Get Your Plant. All rights reserved.</p>
        </div>
    </footer>
</asp:Content>