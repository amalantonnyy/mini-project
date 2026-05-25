<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="adminlog.aspx.cs" Inherits="flower_nursery.adminlog" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Admin Login - Get Your Plant Nursery</title>

    <!-- External Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css?family=Nunito:300,400,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">

    <!-- Internal Styles -->
    <style>
        /* Global Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Nunito', sans-serif;
        }
        
        /* Body Styling */
        body {
            background: linear-gradient(135deg, #81c784 0%, #66bb6a 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            overflow-x: hidden;
        }

        /* Layout */
        .ftco-section {
            width: 100%;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .row {
            display: flex;
            flex-wrap: wrap;
            margin-right: -15px;
            margin-left: -15px;
        }
        
        .justify-content-center {
            justify-content: center;
        }

        /* Header Section */
        .heading-section {
            font-size: 2.5rem;
            color: #2e7d32;
            font-weight: 700;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            position: relative;
            padding-bottom: 15px;
            animation: fadeInDown 1s ease;
        }

        .heading-section:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: #388e3c;
            border-radius: 2px;
        }

        /* Login Section */
        .login-wrap {
            background: #fff;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
            position: relative;
            animation: fadeInUp 1s ease;
            padding: 30px;
        }

        .login-wrap:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #4caf50, #2e7d32);
        }

        /* Form Styling */
        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }
        
        .form-control {
            height: 50px;
            background: #f5f5f5;
            border: 2px solid #ddd;
            border-radius: 8px;
            padding: 10px 15px;
            transition: all 0.3s;
            width: 100%;
            box-shadow: inset 0 1px 2px rgba(0,0,0,0.1);
        }

        .form-control:focus {
            background: #fff;
            border-color: #4caf50;
            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
            outline: none;
        }

        .form-control::placeholder {
            color: #9e9e9e;
        }

        .btn-primary {
            background: linear-gradient(45deg, #4caf50, #2e7d32);
            border: none;
            color: white;
            padding: 12px 20px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            width: 100%;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            animation: pulse 2s infinite;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 10px rgba(0,0,0,0.15);
            background: linear-gradient(45deg, #43a047, #1b5e20);
        }

        .validation {
            color: #f44336;
            font-size: 0.85rem;
            margin-top: 5px;
            display: block;
        }

        /* Animations */
        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(76, 175, 80, 0.4); }
            70% { box-shadow: 0 0 0 10px rgba(76, 175, 80, 0); }
            100% { box-shadow: 0 0 0 0 rgba(76, 175, 80, 0); }
        }

        .plant-decoration {
            position: absolute;
            z-index: -1;
            opacity: 0.2;
            font-size: 180px;
            color: #2e7d32;
        }

        .plant-1 {
            top: -80px;
            left: -50px;
            transform: rotate(-30deg);
        }

        .plant-2 {
            bottom: -80px;
            right: -50px;
            transform: rotate(30deg);
        }
    </style>
</head>

<body>
    <!-- Plant Decorations -->
    <i class="fas fa-leaf plant-decoration plant-1"></i>
    <i class="fas fa-seedling plant-decoration plant-2"></i>
    
    <!-- Main Section -->
    <section class="ftco-section">
        <div class="container">
            <!-- Heading Section -->
            <div class="row justify-content-center">
                <div class="col-md-12 text-center mb-5">
                    <h2 class="heading-section">Admin Login</h2>
                </div>
            </div>

            <!-- Login Form Section -->
            <div class="row justify-content-center">
                <div class="col-md-6 col-lg-5">
                    <div class="login-wrap p-4 p-md-5">
                        <h3 class="text-center mb-4">Welcome Admin!</h3>

                        <!-- Form -->
                        <form id="form1" runat="server">
                            <div>
                                <!-- Email Field -->
                                <div class="form-group">
                                    <asp:Label ID="Label1" runat="server"></asp:Label>
                                    <label for="TextBox1" class="form-label">
                                    <br />
                                    Email Address</label>
                                    <asp:TextBox ID="TextBox1" class="form-control" placeholder="your-email@example.com" runat="server" TextMode="Email" ValidationGroup="a">Email</asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox1" ErrorMessage="* Enter email" ForeColor="Red"></asp:RequiredFieldValidator>
                                    <br />
                                </div>

                                <!-- Password Field -->
                                <div class="form-group d-flex">
                                    <label for="TextBox2" class="form-label">Password</label>
                                    <asp:TextBox ID="TextBox2" class="form-control" placeholder="Your Password" runat="server" TextMode="Password" ValidationGroup="a"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ErrorMessage="* Enter Password" ForeColor="Red" CssClass="validation"></asp:RequiredFieldValidator>
                                </div>

                                <!-- Submit Button -->
                                <div class="form-group">
                                    <asp:Button ID="Button1" class="btn btn-primary rounded submit p-3 px-5" runat="server" Text="Log In" OnClick="Button1_Click" />
                                </div>
                            </div>
                        </form> <!-- Closing form tag here -->
                    </div>
                </div>
            </div>
        </div>
    </section>
</body>
</html>
