<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="categoryview.aspx.cs" Inherits="flower_nursery.categoryview" %>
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
        
        .category-container {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .category-title {
            text-align: center;
            margin-bottom: 3rem; /* Increased bottom margin */
            color: var(--primary-color);
            font-size: 2rem;
            font-weight: 600;
            position: relative;
            padding-bottom: 10px;
        }
        
        .category-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background-color: var(--accent-color);
        }
        
        .category-row {
            display: flex;
            justify-content: space-between; /* Changed to space-between */
            gap: 3rem; /* Increased gap between cards */
            flex-wrap: wrap;
            margin: 0 auto;
            padding: 1rem 0;
        }
        
        .category-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 2rem; /* Increased padding inside cards */
            text-align: center;
            width: calc(25% - 3rem); /* Adjusted width calculation */
            min-width: 220px;
            margin-bottom: 2rem; /* Added bottom margin */
        }
        
        .category-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--hover-shadow);
        }
        
        .category-image {
            width: 100%;
            height: 180px; /* Slightly increased height */
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 1.5rem; /* Increased bottom margin */
            transition: transform 0.3s ease;
        }
        
        .category-card:hover .category-image {
            transform: scale(1.05);
        }
        
        .category-name {
            font-size: 1.2rem; /* Slightly larger font */
            font-weight: 500;
            margin: 1rem 0; /* Increased vertical margin */
            color: var(--primary-color);
        }
        
        .view-btn {
            display: inline-block;
            padding: 0.6rem 1.5rem; /* Slightly larger padding */
            background-color: var(--primary-color);
            color: white;
            text-decoration: none;
            border-radius: 30px;
            margin-top: 1rem; /* Increased top margin */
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
        
        @media (max-width: 1000px) {
            .category-card {
                width: calc(50% - 2rem); /* Adjusted for tablet view */
                margin-bottom: 2rem;
            }
            
            .category-row {
                gap: 2rem;
            }
        }
        
        @media (max-width: 600px) {
            .category-card {
                width: 100%;
                max-width: 300px;
                margin: 0 auto 2rem; /* Added bottom margin */
            }
            
            .category-row {
                gap: 1.5rem;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="category-container">
        <h1 class="category-title">Our Plant Categories</h1>
        
        <div class="category-row">
            <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="4" OnSelectedIndexChanged="DataList1_SelectedIndexChanged">
                <ItemTemplate>
                    <div class="category-card">
                        <asp:Image ID="Image1" runat="server" CssClass="category-image" 
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("cimage"),0,((byte[])Eval("cimage")).Length) %>' />
                        
                        <h3 class="category-name">
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("cname") %>'></asp:Label>
                        </h3>
                        
                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="view-btn" 
                            CommandArgument='<%# Eval("cid") %>' OnClick="LinkButton1_Click">
                            View Plants <i class="fas fa-arrow-right"></i>
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</asp:Content>