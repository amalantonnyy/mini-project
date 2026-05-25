<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="booking.aspx.cs" Inherits="flower_nursery.booking" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style type="text/css">
        .product-container {
            max-width: 800px;
            margin: 20px auto;
            padding: 25px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .product-header {
            background: linear-gradient(135deg, #4b6cb7 0%, #182848 100%);
            color: white;
            padding: 12px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            font-size: 1.4em;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        .product-image {
            width: 200px;
            height: 200px;
            object-fit: cover;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: block;
            margin: 0 auto 20px;
        }
        
        .product-image:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        }
        
        .product-detail {
            margin: 15px 0;
            padding: 10px 15px;
            background: #f8f9fa;
            border-radius: 8px;
            font-size: 1.1em;
        }
        
        .quantity-input {
            padding: 8px 12px;
            border: 2px solid #dee2e6;
            border-radius: 6px;
            width: 80px;
            text-align: center;
            font-size: 1em;
            transition: border-color 0.3s ease;
        }
        
        .quantity-input:focus {
            border-color: #4b6cb7;
            outline: none;
        }
        
        .total-price {
            font-size: 1.3em;
            font-weight: bold;
            color: #2c3e50;
            margin: 20px 0;
            padding: 10px;
            background: #f1f8ff;
            border-left: 4px solid #4b6cb7;
            border-radius: 0 6px 6px 0;
        }
        
        .add-to-cart-btn {
            background: linear-gradient(135deg, #4b6cb7 0%, #182848 100%);
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 1.1em;
            border-radius: 8px;
            cursor: pointer;
            transition: transform 0.3s ease;
            display: block;
            margin: 25px auto 0;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        .add-to-cart-btn:hover {
            transform: translateY(-3px);
        }
        
        .description-box {
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
            margin: 15px 0;
            line-height: 1.6;
            border-left: 4px solid #4b6cb7;
        }
        
        .price-highlight {
            color: #4b6cb7;
            font-weight: bold;
        }

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    
    <div class="product-container">
        <div class="product-header">
            <asp:Label ID="Label1" runat="server" Text="Product Details"></asp:Label>
        </div>
        
        <asp:Image ID="Image1" runat="server" CssClass="product-image" ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' />
        
        <div class="product-detail">
            <strong>Plant Name:</strong>
            <asp:Label ID="Label2" runat="server" Text='<%# Eval("pname") %>'></asp:Label>
        </div>
        
        <div class="product-detail">
            <strong>Price:</strong>
            <span class="price-highlight">
                <asp:Label ID="Label3" runat="server" Text='<%# Eval("price") %>'></asp:Label>
            </span>
        </div>
         
        <div class="product-detail">
            <strong>Stock:</strong>
            <span class="price-highlight">
                <asp:Label ID="Label6" runat="server" Text='<%# Eval("stock") %>'></asp:Label>
            </span>
        </div>
        
        
        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="product-detail">
                    <strong>Quantity:</strong>
                    <asp:TextBox ID="TextBox1" runat="server" CssClass="quantity-input" AutoPostBack="true"  OnTextChanged="TextBox1_TextChanged" TextMode="Number" ValidationGroup="a" TabIndex="1"></asp:TextBox>
                   <asp:Label ID="Label7" runat="server"  BackColor="White" ForeColor="Red" ></asp:Label>
                    &nbsp;
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Enter quantity" ForeColor="Red" ValidationGroup="a"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Enter number only" ForeColor="Red" ValidationExpression="[0-9]*$" ValidationGroup="a"></asp:RegularExpressionValidator>
                </div>
                
                <div class="total-price">
                    <strong>Total Price:</strong>
                    <asp:Label ID="Label5" runat="server"></asp:Label>
                </div>

        
        <div class="description-box">
            <h3 style="margin-top: 0;">Description</h3>
            <asp:Label ID="Label4" runat="server" Text='<%# Eval("description") %>'></asp:Label>
        </div>
        
        <asp:Button ID="Button1" runat="server" CommandArgument='<%# Eval("bid") %>' OnClick="Button1_Click" Text="Add to cart" CssClass="add-to-cart-btn" ValidationGroup="a" Height="59px" Width="206px" />
        
        <asp:Button ID="Button2" runat="server" CommandArgument='<%# Eval("bid") %>' OnClick="Button2_Click" Text="Buy" CssClass="add-to-cart-btn" ValidationGroup="a" Height="59px" Width="206px" />
    </div>
                            </ContentTemplate>
            <Triggers>
                <asp:AsyncPostBackTrigger ControlID="TextBox1" EventName="TextChanged" />
            </Triggers>
        </asp:UpdatePanel>
       
</asp:Content>