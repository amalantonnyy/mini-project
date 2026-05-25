<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="flower_nursery.registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Registration - Get Your Plant</title>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
  <style>
    body {
      background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      overflow-x: hidden;
      min-height: 100vh;
    }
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
    }
    @keyframes fall {
      0% { opacity: 0; top: -10%; }
      10% { opacity: 0.8; }
      90% { opacity: 0.6; }
      100% { opacity: 0; top: 110%; }
    }
    @keyframes sway {
      0% { transform: translateX(0) rotate(0deg); }
      25% { transform: translateX(-30px) rotate(-5deg); }
      50% { transform: translateX(0) rotate(0deg); }
      75% { transform: translateX(30px) rotate(5deg); }
      100% { transform: translateX(0) rotate(0deg); }
    }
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
      position: fixed;
      top: 20px;
      left: 20px;
      z-index: 30;
      transition: all 0.3s ease;
    }
    .home-btn:hover { transform: translateY(-2px); }
    .form-input:focus {
      box-shadow: 0 0 0 3px rgba(74, 222, 128, 0.3);
      border-color: #4ade80;
    }
    .btn-register {
      transition: all 0.3s ease;
      background: linear-gradient(to right, #4ade80, #22c55e);
    }
    .btn-register:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
      background: linear-gradient(to right, #22c55e, #16a34a);
    }
  </style>
</head>
<body>
  <div id="leaf-container"></div>

  <a href="categoryview.aspx" class="home-btn bg-white/90 hover:bg-white text-green-700 px-4 py-2 rounded-lg shadow-md flex items-center gap-2">
    <i class="fas fa-home"></i>
    <span class="hidden sm:inline">Home</span>
  </a>

  <form id="form1" runat="server">
    <div class="flex items-center justify-center min-h-screen p-4">
      <div class="form-container w-full max-w-md p-8">
        <div class="text-center mb-6">
          <i class="fas fa-leaf text-4xl text-green-600 mb-2"></i>
          <h2 class="text-3xl font-bold text-green-700">Create Account</h2>
          <p class="text-gray-600 mt-1">Join our plant-loving community</p>
          <p class="text-gray-600 mt-1">
            <asp:Label ID="Label1" runat="server" ForeColor="Red"></asp:Label>
          </p>
        </div>

        <div class="space-y-4">
          <!-- ✅ Full Name -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Full Name</label>
            <asp:TextBox ID="TextBox1" runat="server"
              CssClass="form-input w-full px-4 py-3 border border-green-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-400"
              placeholder="Enter your full name" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
              ControlToValidate="TextBox1" ErrorMessage="* Enter your full name"
              ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegexName" runat="server"
              ControlToValidate="TextBox1" ValidationExpression="^[A-Za-z\s]+$"
              ErrorMessage="* Only alphabets are allowed"
              ForeColor="Red" ValidationGroup="ok"></asp:RegularExpressionValidator>
          </div>

          <!-- ✅ Email -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
            <asp:TextBox ID="TextBox2" runat="server" TextMode="Email"
              CssClass="form-input w-full px-4 py-3 border border-green-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-400"
              placeholder="Enter your email" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
              ControlToValidate="TextBox2" ErrorMessage="* Enter email"
              ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
          </div>

          <!-- ✅ Phone -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number</label>
            <asp:TextBox ID="TextBox3" runat="server" TextMode="Phone"
              CssClass="form-input w-full px-4 py-3 border border-green-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-400"
              placeholder="Enter your phone number" MaxLength="10" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
              ControlToValidate="TextBox3" ErrorMessage="* Enter your number"
              ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegexPhone" runat="server"
              ControlToValidate="TextBox3"
              ValidationExpression="^\d{10}$"
              ErrorMessage="* Enter a valid 10-digit number"
              ForeColor="Red" ValidationGroup="ok"></asp:RegularExpressionValidator>
          </div>

          <!-- ✅ Password -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
            <asp:TextBox ID="TextBox4" runat="server" TextMode="Password"
              CssClass="form-input w-full px-4 py-3 border border-green-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-400"
              placeholder="Create a password" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
              ControlToValidate="TextBox4" ErrorMessage="* Enter password"
              ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegexPassword" runat="server"
              ControlToValidate="TextBox4"
              ValidationExpression="^.{6,}$"
              ErrorMessage="* Password must be atleast 6 characters"
              ForeColor="Red" ValidationGroup="ok"></asp:RegularExpressionValidator>
          </div>

          <!-- ✅ Confirm Password -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Confirm Password</label>
            <asp:TextBox ID="TextBox5" runat="server" TextMode="Password"
              CssClass="form-input w-full px-4 py-3 border border-green-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-400"
              placeholder="Confirm your password" />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
              ControlToValidate="TextBox5" ErrorMessage="* Enter confirm password"
              ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
            <asp:CompareValidator ID="CompareValidator1" runat="server"
              ControlToValidate="TextBox5" ControlToCompare="TextBox4"
              ErrorMessage="* Passwords do not match"
              ForeColor="Red" ValidationGroup="ok"></asp:CompareValidator>
          </div>

          <!-- ✅ Register Button -->
          <div class="pt-2">
            <asp:Button ID="Button1" runat="server" Text="Register"
              CssClass="btn-register w-full text-white py-3 rounded-lg font-medium shadow-md"
              OnClick="Button1_Click" ValidationGroup="ok" />
          </div>

          <!-- ✅ Terms -->
          <div class="flex items-center justify-center pt-2">
            <asp:CheckBox ID="chkTerms" runat="server"
              CssClass="h-4 w-4 text-green-600 focus:ring-green-500 border-gray-300 rounded" />
            <label for="chkTerms" class="ml-2 block text-sm text-gray-700">
              I agree to the <a href="#" class="text-green-600 hover:underline">Terms & Conditions</a>
            </label>
          </div>

          <p class="mt-4 text-sm text-center text-gray-600">
            Already have an account?
            <a href="login.aspx" class="text-green-600 hover:underline font-medium">Sign in</a>
          </p>
        </div>
      </div>
    </div>
  </form>

  <script>
    document.addEventListener('DOMContentLoaded', function() {
      const leafContainer = document.getElementById('leaf-container');
      const colors = ['#4ade80', '#22c55e', '#16a34a', '#65a30d', '#15803d'];

      function createLeaf() {
        const leaf = document.createElement('div');
        leaf.className = 'leaf';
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
        setTimeout(() => leaf.remove(), (duration + delay) * 1000);
      }
      for (let i = 0; i < 15; i++) createLeaf();
      setInterval(createLeaf, 1000);
    });
  </script>
</body>
</html>
