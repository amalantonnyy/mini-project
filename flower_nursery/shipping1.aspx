<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="shipping1.aspx.cs" Inherits="flower_nursery.shipping1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Billing Details - Get Your Plant</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Fredoka:wght@300;400;500;600;700&display=swap');

        body {
            font-family: 'Fredoka', sans-serif;
            margin: 0;
            padding: 0;
            color: #2d4739;
            background: #f4f9f4;
        }

        .overlay {
            min-height: 100vh;
            width: 100%;
            background: linear-gradient(135deg, rgba(46,139,87,0.15) 0%, rgba(0,128,0,0.15) 100%), 
                        url('https://images.pexels.com/photos/1084199/pexels-photo-1084199.jpeg')
                        no-repeat center center fixed;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 15px;
        }

        .billing-container {
            width: 100%;
            max-width: 900px;
            background: rgba(255, 255, 255, 0.98);
            border-radius: 20px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
            animation: fadeIn 0.8s ease-in-out;
            backdrop-filter: blur(5px);
            overflow: hidden;
            display: flex;
        }

        .billing-left {
            flex: 1;
            padding: 40px;
            border-right: 1px solid #e0e0e0;
        }

        .billing-right {
            width: 300px;
            background: linear-gradient(135deg, #2e8b57 0%, #006400 100%);
            padding: 40px 30px;
            color: white;
            display: flex;
            flex-direction: column;
        }

        h2 {
            font-weight: 700;
            margin-bottom: 25px;
            font-size: 26px;
            position: relative;
            padding-bottom: 12px;
        }

        .billing-left h2 {
            color: #2d4739;
        }

        .billing-left h2:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 4px;
            background: linear-gradient(to right, #2e8b57, #006400);
            border-radius: 2px;
        }

        .billing-right h2 {
            text-align: center;
        }

        .billing-right h2:after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 50px;
            height: 4px;
            background: white;
            border-radius: 2px;
        }

        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 18px;
        }

        .form-group {
            flex: 1;
            margin-bottom: 18px;
            position: relative;
        }

        label {
            font-weight: 600;
            display: block;
            margin-bottom: 8px;
            color: #2d4739;
            font-size: 14px;
        }

        .required {
            color: #e63946;
        }

        .input-icon {
            position: relative;
        }

        .input-icon i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #5c8d89;
        }

        .input-icon .input-field {
            padding-left: 45px;
        }

        .input-field {
            width: 100%;
            padding: 14px 15px;
            border: 2px solid #cde3d3;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
            box-sizing: border-box;
            font-family: 'Fredoka', sans-serif;
            background: #f9fdf9;
        }

        .input-field:focus {
            border-color: #2e8b57;
            outline: none;
            box-shadow: 0 0 0 3px rgba(46, 139, 87, 0.2);
        }

        .error-message {
            color: #e63946;
            font-size: 13px;
            margin-top: 6px;
            display: block;
            font-weight: 500;
        }

        .btn-submit {
            width: 100%;
            padding: 16px;
            border: none;
            border-radius: 12px;
            font-size: 17px;
            font-weight: 600;
            color: #fff;
            background: linear-gradient(90deg, #2e8b57, #006400);
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
            font-family: 'Fredoka', sans-serif;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0,128,0,0.3);
        }

        .order-summary {
            flex: 1;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            font-weight: 700;
            font-size: 18px;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 2px solid rgba(255,255,255,0.3);
        }

        .security-badge {
            text-align: center;
            margin-top: 30px;
            font-size: 14px;
            opacity: 0.95;
        }

        .security-badge i {
            font-size: 24px;
            display: block;
            margin-bottom: 8px;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 768px) {
            .billing-container {
                flex-direction: column;
            }
            
            .billing-right {
                width: 100%;
                border-top: 1px solid #eee;
                border-radius: 0 0 20px 20px;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="overlay">
        <div class="billing-container">
            <!-- LEFT: Billing Form -->
            <div class="billing-left">
                <h2>Billing Details</h2>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>First name <span class="required">*</span></label>
                        <div class="input-icon">
                            <i class="fas fa-user"></i>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="input-field" />
                        </div>
                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server"
                            ControlToValidate="txtFirstName" ErrorMessage="Please enter your first name" CssClass="error-message" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revFirstName" runat="server"
                            ControlToValidate="txtFirstName" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only alphabets are allowed" CssClass="error-message" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>Last name <span class="required">*</span></label>
                        <div class="input-icon">
                            <i class="fas fa-user"></i>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="input-field" />
                        </div>
                        <asp:RequiredFieldValidator ID="rfvLastName" runat="server"
                            ControlToValidate="txtLastName" ErrorMessage="Please enter your last name" CssClass="error-message" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revLastName" runat="server"
                            ControlToValidate="txtLastName" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only alphabets are allowed" CssClass="error-message" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Country / Region <span class="required">*</span></label>
                    <div style="padding: 14px 15px; background: #f8f9fa; border-radius: 10px; border: 2px solid #e6e6e6;">
                        <i class="fas fa-globe-americas"></i> India
                    </div>
                </div>

                <div class="form-group">
                    <label>Home&nbsp; address <span class="required">*</span></label>
                    <div class="input-icon">
                        <i class="fas fa-home"></i>
                        <asp:TextBox ID="txtStreet" runat="server" CssClass="input-field" Placeholder="House number and street name" />
                    </div>
                    <asp:RequiredFieldValidator ID="rfvStreet" runat="server"
                        ControlToValidate="txtStreet" ErrorMessage="Please enter your street address" CssClass="error-message" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revStreet" runat="server"
                        ControlToValidate="txtStreet" ValidationExpression="^[A-Za-z\s]+$"
                        ErrorMessage="Only alphabets are allowed" CssClass="error-message" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Landmarks</label>
                    <div class="input-icon">
                        <i class="fas fa-building"></i>
                        <asp:TextBox ID="txtApartment" runat="server" CssClass="input-field" Placeholder="Apartment, suite, unit, etc." />
                    </div>
                    <asp:RegularExpressionValidator ID="revApartment" runat="server"
                        ControlToValidate="txtApartment" ValidationExpression="^[A-Za-z\s]+$"
                        ErrorMessage="Only alphabets are allowed" CssClass="error-message" Display="Dynamic" />
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Town / City <span class="required">*</span></label>
                        <div class="input-icon">
                            <i class="fas fa-city"></i>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="input-field" />
                        </div>
                        <asp:RequiredFieldValidator ID="rfvCity" runat="server"
                            ControlToValidate="txtCity" ErrorMessage="Please enter your city" CssClass="error-message" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revCity" runat="server"
                            ControlToValidate="txtCity" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only alphabets are allowed" CssClass="error-message" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>State <span class="required">*</span></label>
                        <div class="input-icon">
                            <i class="fas fa-map-marker-alt"></i>
                            <asp:TextBox ID="txtState" runat="server" CssClass="input-field" />
                        </div>
                        <asp:RequiredFieldValidator ID="rfvState" runat="server"
                            ControlToValidate="txtState" ErrorMessage="Please enter your state" CssClass="error-message" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revState" runat="server"
                            ControlToValidate="txtState" ValidationExpression="^[A-Za-z\s]+$"
                            ErrorMessage="Only alphabets are allowed" CssClass="error-message" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>PIN <span class="required">*</span></label>
                        <div class="input-icon">
                            <i class="fas fa-map-pin"></i>
                            <asp:TextBox ID="txtPIN" runat="server" CssClass="input-field" MaxLength="6" />
                        </div>
                        <asp:RequiredFieldValidator ID="rfvPIN" runat="server"
                            ControlToValidate="txtPIN" ErrorMessage="Please enter your PIN code" CssClass="error-message" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revPIN" runat="server"
                            ControlToValidate="txtPIN" ValidationExpression="^\d{6}$"
                            ErrorMessage="PIN must be exactly 6 digits" CssClass="error-message" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>Phone number <span class="required">*</span></label>
                        <div class="input-icon">
                            <i class="fas fa-phone"></i>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="input-field" MaxLength="10" />
                        </div>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                            ControlToValidate="txtPhone" ErrorMessage="Please enter your phone number" CssClass="error-message" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revPhone" runat="server"
                            ControlToValidate="txtPhone" ValidationExpression="^\d{10}$"
                            ErrorMessage="Phone must be exactly 10 digits" CssClass="error-message" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-group">
                    <asp:Button ID="btnSubmit" runat="server" Text="Continue to Payment" CssClass="btn-submit" OnClick="btnSubmit_Click" />
                </div>
            </div>

            <!-- RIGHT: Order Summary -->
            <div class="billing-right">
                <h2>Order Summary</h2>
                
                <div class="order-summary">
                    <div class="summary-item">
                        <span>Subtotal:</span>
                        <span><asp:Label ID="lblSubtotal" runat="server" Text="0" /></span>
                    </div>
                    <div class="summary-item">
                        <span>Shipping:</span>
                        <span><asp:Label ID="lblShipping" runat="server" Text="0" /></span>
                    </div>
                  
                    <div class="summary-total">
                        <span>Total:</span>
                        <span><asp:Label ID="lblTotal" runat="server" Text="0" /></span>
                    </div>
                </div>
                
                <div class="security-badge">
                    <i class="fas fa-lock"></i>
                    <div>Secure checkout</div>
                    <div>Your information is safe with us</div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
