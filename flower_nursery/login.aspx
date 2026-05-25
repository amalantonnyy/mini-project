
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="flower_nursery.login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Login - Get Your Plant</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
  <style>
    body {
      background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      overflow-x: hidden;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    
    /* Leaf animation container */
    #leaf-container {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
      z-index: 1;
      overflow: hidden;
    }
    
    .leaf {
      position: absolute;
      font-size: 1.8rem;
      color: #4ade80;
      opacity: 0;
      z-index: 1;
      animation-name: fall, sway;
      animation-timing-function: linear, ease-in-out;
      animation-iteration-count: infinite;
      animation-direction: normal;
    }
    
    @keyframes fall {
      0% {
        opacity: 0;
        top: -10%;
      }
      10% {
        opacity: 0.8;
      }
      90% {
        opacity: 0.6;
      }
      100% {
        opacity: 0;
        top: 110%;
      }
    }
    
    @keyframes sway {
      0% {
        transform: translateX(0) rotate(0deg);
      }
      25% {
        transform: translateX(-30px) rotate(-5deg);
      }
      50% {
        transform: translateX(0) rotate(0deg);
      }
      75% {
        transform: translateX(30px) rotate(5deg);
      }
      100% {
        transform: translateX(0) rotate(0deg);
      }
    }
    
    /* Form styling */
    .form-container {
      position: relative;
      z-index: 20;
      background-color: rgba(255, 255, 255, 0.95);
      backdrop-filter: blur(10px);
      border-radius: 16px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      border: 1px solid rgba(255, 255, 255, 0.5);
    }
    
    .home-btn {
      position: absolute;
      top: 20px;
      left: 20px;
      z-index: 30;
    }
    
    .form-input:focus {
      box-shadow: 0 0 0 3px rgba(74, 222, 128, 0.3);
      border-color: #4ade80;
    }
    
    .btn-login {
      transition: all 0.3s ease;
      background: linear-gradient(to right, #4ade80, #22c55e);
    }
    
    .btn-login:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
      background: linear-gradient(to right, #22c55e, #16a34a);
    }
    
    .validator-error {
      font-size: 0.75rem;
      margin-top: 0.25rem;
      display: block;
    }
  </style>
</head>
<body>
  <!-- Leaf Animation Container -->
  <div id="leaf-container">
    <!-- Leaves will be generated dynamically -->
  </div>

  <!-- Home Button -->
  <a href="Home2.aspx" class="home-btn bg-white/90 hover:bg-white text-green-700 px-4 py-2 rounded-lg shadow-sm transition duration-300 flex items-center gap-2">
    <i class="fas fa-home"></i>
    <span>Home</span>
  </a>

  <form id="form1" runat="server">
    <div class="form-container p-8 w-full max-w-md mx-4">
      <div class="text-center mb-6">
        <i class="fas fa-leaf text-4xl text-green-600 mb-2"></i>
        <h2 class="text-3xl font-bold text-green-700">Welcome Back</h2>
        <p class="text-gray-600 mt-1">Sign in to your account</p>
      </div>
      
      <p class="text-sm font-bold text-red-500 text-center mb-4">
          <asp:Label ID="Label1" runat="server"></asp:Label>
      </p>

      <div class="space-y-5">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
          <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"
            CssClass="form-input w-full px-4 py-3 border border-green-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-400" 
            placeholder="Enter your email" OnTextChanged="txtEmail_TextChanged" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter Email" ForeColor="Red" ValidationGroup="a" CssClass="validator-error"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter correct email" ForeColor="#FF3300" ValidationExpression="[0-9a-zA-Z.@]*$" ValidationGroup="a" CssClass="validator-error"></asp:RegularExpressionValidator>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
          <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
            CssClass="form-input w-full px-4 py-3 border border-green-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-400" 
            placeholder="Enter your password" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtPassword" ErrorMessage="Enter password" ForeColor="Red" ValidationGroup="a" CssClass="validator-error"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtPassword" ErrorMessage="Enter your password" ForeColor="#FF3300" ValidationExpression="[0-9a-zA-Z.@]*$" ValidationGroup="a" CssClass="validator-error"></asp:RegularExpressionValidator>
        </div>
           <div>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <a href="forgotpass.aspx">forgot password?</a>
        </div>

        <div class="flex justify-between items-center">
          <div class="flex items-center">
            <asp:CheckBox ID="chkRemember" runat="server" CssClass="h-4 w-4 text-green-600 focus:ring-green-500 border-gray-300 rounded" />
            <label for="chkRemember" class="ml-2 block text-sm text-gray-700">Remember me</label>
          </div>
          <a href="#" class="text-sm text-green-600 hover:underline"></a>
        </div>

        <div>
          <asp:Button ID="btnLogin" runat="server" Text="Sign In"
            CssClass="btn-login w-full text-white py-3 rounded-lg font-medium shadow-md" 
            OnClick="btnLogin_Click" ValidationGroup="a" />
        </div>

        <p class="text-sm text-center text-gray-600 mt-6">
          Don't have an account?
          <a href="registration.aspx" class="text-green-600 hover:underline font-medium ml-1">Create account</a>
        </p>
      </div>
    </div>
  </form>
  
  <script>
    document.addEventListener('DOMContentLoaded', function() {
      const leafContainer = document.getElementById('leaf-container');
      const colors = ['#4ade80', '#22c55e', '#16a34a', '#65a30d', '#15803d'];
      
      // Create falling leaves
      function createLeaf() {
        const leaf = document.createElement('div');
        leaf.className = 'leaf';
        
        // Random properties
        const size = Math.random() * 1.5 + 1;
        const left = Math.random() * 100;
        const delay = Math.random() * 5;
        const duration = Math.random() * 10 + 15;
        const color = colors[Math.floor(Math.random() * colors.length)];
        
        leaf.style.fontSize = `${size}rem`;
        leaf.style.left = `${left}%`;
        leaf.style.animationDelay = `${delay}s`;
        leaf.style.animationDuration = `${duration}s`;
        leaf.style.color = color;
        leaf.innerHTML = '<i class="fas fa-leaf"></i>';
        
        leafContainer.appendChild(leaf);
        
        // Remove leaf after animation completes to prevent DOM overload
        setTimeout(() => {
          leaf.remove();
        }, (duration + delay) * 1000);
      }
      
      // Create initial leaves
      for (let i = 0; i < 15; i++) {
        createLeaf();
      }
      
      // Continue creating leaves at intervals
      setInterval(createLeaf, 1000);
    });
  </script>
</body>
</html>