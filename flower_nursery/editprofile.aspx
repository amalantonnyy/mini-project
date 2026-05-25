<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="editprofile.aspx.cs" Inherits="flower_nursery.editprofile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Update Profile</title>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body { font-family: Arial, sans-serif; background: #f3f7f1; }
        .container {
            width: 450px; margin: 50px auto; padding: 20px;
            background: #fff; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        }
        .form-group { margin-bottom: 15px; }
        label { font-weight: bold; display: block; margin-bottom: 5px; }
        input[type="text"], input[type="password"], input[type="file"], input[type="number"] {
            width: 100%; padding: 8px; border-radius: 6px; border: 1px solid #ccc;
        }
        .btn { background: #2d6a4f; color: white; border: none; padding: 10px; border-radius: 6px; cursor: pointer; width: 100%; margin-top: 5px; }
        .btn:hover { background: #1b4332; }
        .msg { text-align: center; margin-top: 10px; font-weight: bold; }
        img { border-radius: 50%; margin-bottom: 10px; display: block; margin-left: auto; margin-right: auto; }
        hr { margin: 20px 0; }
        .error { color: red; font-size: 13px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2 style="text-align:center;">Update Profile</h2>

        <!-- Profile Details -->
        <div class="form-group">
            <label>Name</label>
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <asp:RegularExpressionValidator ID="revName" runat="server"
                ControlToValidate="txtName"
                ValidationExpression="^[A-Za-z\s]+$"
                ErrorMessage="Only alphabets allowed." CssClass="error"
                Display="Dynamic"></asp:RegularExpressionValidator>
            <asp:RequiredFieldValidator ID="rfvName" runat="server"
                ControlToValidate="txtName"
                ErrorMessage="Name is required." CssClass="error"
                Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label>Email</label>
            <asp:Label ID="lblemail" runat="server"></asp:Label>
        </div>

        <!-- ✅ Updated Phone Section -->
        <div class="form-group">
            <label>Phone</label>
            <asp:TextBox ID="txtPhone" runat="server" MaxLength="10"
                oninput="this.value = this.value.replace(/[^0-9]/g, '').slice(0,10);"></asp:TextBox>

            <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                ControlToValidate="txtPhone"
                ErrorMessage="Phone number is required." CssClass="error"
                Display="Dynamic"></asp:RequiredFieldValidator>

            <asp:RegularExpressionValidator ID="revPhone" runat="server"
                ControlToValidate="txtPhone"
                ValidationExpression="^[6-9]\d{9}$"
                ErrorMessage="Enter a valid 10-digit phone number (starting with 6–9)." CssClass="error"
                Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn" OnClick="btnSave_Click" />
        <asp:Label ID="lblProfileMessage" runat="server" CssClass="msg"></asp:Label>

        <hr />

        <!-- Inline Change Password -->
        <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" CssClass="btn" OnClick="btnChangePassword_Click" />

        <asp:Panel ID="pnlOTPChange" runat="server" Visible="false">
            <div class="form-group">
                <label>Enter OTP</label>
                <asp:TextBox ID="txtOTP" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvOTP" runat="server"
                    ControlToValidate="txtOTP"
                    ErrorMessage="OTP is required." CssClass="error"
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revOTP" runat="server"
                    ControlToValidate="txtOTP"
                    ValidationExpression="^\d{4,6}$"
                    ErrorMessage="OTP must be 4–6 digits." CssClass="error"
                    Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label>New Password</label>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server"
                    ControlToValidate="txtNewPassword"
                    ErrorMessage="Enter new password." CssClass="error"
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revPassword" runat="server"
                    ControlToValidate="txtNewPassword"
                    ValidationExpression="^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{6,}$"
                    ErrorMessage="Password must be at least 6 chars, with letters and numbers."
                    CssClass="error" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label>Confirm Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Confirm password is required." CssClass="error"
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPassword" runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ControlToCompare="txtNewPassword"
                    ErrorMessage="Passwords do not match." CssClass="error"
                    Display="Dynamic"></asp:CompareValidator>
            </div>

            <asp:Button ID="btnSubmitOTP" runat="server" Text="Submit" CssClass="btn" OnClick="btnSubmitOTP_Click" />
        </asp:Panel>

        <asp:Label ID="lblPasswordMessage" runat="server" CssClass="msg"></asp:Label>
    </div>
</asp:Content>
