<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="payment.aspx.cs" Inherits="flower_nursery.payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <title>Payment</title>
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,700" rel="stylesheet"/>
    <meta name="robots" content="noindex,follow" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <!-- Plant Nursery Themed Design CSS -->
    <style>
        /* ===== Reset ===== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Montserrat", sans-serif;
        }

        /* ===== Body Styling ===== */
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;

            /* Darker green gradient for plant nursery theme */
            background: linear-gradient(135deg, #1e5631 0%, #145214 100%);
            color: #fff;
        }

        /* ===== Checkout Panel ===== */
        .checkout-panel {
            background: rgba(255, 255, 255, 0.2); /* made less transparent */
            backdrop-filter: blur(12px);
            border-radius: 20px;
            padding: 30px;
            width: 420px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.4);
            color: #fff;
        }

        /* ===== Title ===== */
        .checkout-panel .title {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 25px;
            text-align: center;
            color: #fff;
        }

        /* ===== Progress Bar ===== */
        .progress-bar {
            display: flex;
            justify-content: space-between;
            margin-bottom: 25px;
        }

        .progress-bar .step {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: #bbb;
            transition: 0.3s;
        }

        .progress-bar .step.active {
            background: #74ebd5;
            box-shadow: 0 0 10px #74ebd5;
        }

        /* ===== Payment Methods ===== */
        .payment-method {
            display: flex;
            justify-content: space-around;
            margin-bottom: 25px;
        }

        .method {
            background: rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            padding: 12px;
            cursor: pointer;
            text-align: center;
            transition: 0.3s;
            border: 2px solid transparent;
            width: 45%;
        }

        .method:hover {
            border-color: #74ebd5;
            transform: translateY(-4px);
        }

        .method img {
            max-height: 30px;
            margin-bottom: 8px;
        }

        /* ===== Input Fields ===== */
        .input-fields {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            font-size: 14px;
            color: #eee;
        }

        .input, .input-small {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: none;
            outline: none;
            margin-bottom: 15px;
            background: rgba(255, 255, 255, 0.15);
            color: #fff;
            font-size: 15px;
        }

        .input-small {
            width: 90px;
            text-align: center;
            display: inline-block;
        }

        .small-inputs {
            display: flex;
            justify-content: space-between;
            gap: 15px;
        }

        /* ===== Info Text ===== */
        .info {
            font-size: 12px;
            color: #ddd;
            line-height: 1.4;
        }

        /* ===== Buttons ===== */
        .panel-footer {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }

        .btn {
            flex: 1;
            padding: 12px 20px;
            margin: 5px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .back-btn {
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
        }

        .next-btn {
            background: #74ebd5;
            color: #333;
        }

        .btn:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="checkout-panel">
            <div class="panel-body">
                <h2 class="title">Checkout</h2>

                <div class="progress-bar">
                    <div class="step active"></div>
                    <div class="step active"></div>
                    <div class="step"></div>
                    <div class="step"></div>
                </div>

                <div class="payment-method">
                    <label for="card" class="method card">
                        <div class="card-logos">
                            <img src="payment/img/visa_logo.png" />
                            <img src="payment/img/mastercard_logo.png" />
                        </div>

                        <div class="radio-input">
                            <input id="card" type="radio" name="payment"/>
                            Pay <asp:Label ID="Label1" runat="server" Text=""></asp:Label> with credit card
                        </div>
                    </label>

                    <label for="paypal" class="method paypal">
                        <img src="payment/img/paypal_logo.png" />
                        <div class="radio-input">
                            <input id="paypal" type="radio" name="payment"/>
                            Pay <asp:Label ID="Label2" runat="server" Text=""></asp:Label> with PayPal
                        </div>
                    </label>
                </div>

                <div class="input-fields">
                    <div class="column-1">
                        <label for="cardholder">Cardholder's Name</label>
                        <asp:TextBox ID="txtCardholder" runat="server" CssClass="input" />
                        <asp:RequiredFieldValidator ID="rfvCardholder" runat="server" 
                            ControlToValidate="txtCardholder" 
                            ErrorMessage="Enter cardholder's name" 
                            ForeColor="Red" Display="Dynamic" ValidationGroup="ok" />

                        <div class="small-inputs">
                            <div>
                                <label for="date">Valid thru</label>
                                <asp:TextBox ID="txtMonth" runat="server" MaxLength="2" placeholder="MM" CssClass="input-small"/>
                                <asp:RequiredFieldValidator ID="rfvMonth" runat="server" ControlToValidate="txtMonth" ErrorMessage="MM required" ForeColor="Red" Display="Dynamic" ValidationGroup="ok"/>
                                <asp:RangeValidator ID="rngMonth" runat="server" ControlToValidate="txtMonth" MinimumValue="1" MaximumValue="12" Type="Integer" ErrorMessage="Invalid month" ForeColor="Red" Display="Dynamic"/>

                                <asp:TextBox ID="txtYear" runat="server" MaxLength="2" placeholder="YY" CssClass="input-small"/>
                                <asp:RequiredFieldValidator ID="rfvYear" runat="server" ControlToValidate="txtYear" ErrorMessage="YY required" ForeColor="Red" Display="Dynamic" ValidationGroup="ok"/>
                            </div>

                            <div>
                                <label for="verification">CVV / CVC *</label>
                                <asp:TextBox ID="txtCVV" runat="server" TextMode="Password" MaxLength="3" CssClass="input-small"/>
                                <asp:RequiredFieldValidator ID="rfvCVV" runat="server" ControlToValidate="txtCVV" ErrorMessage="CVV required" ForeColor="Red" Display="Dynamic" ValidationGroup="ok"/>
                                <asp:RegularExpressionValidator ID="revCVV" runat="server" ControlToValidate="txtCVV" ValidationExpression="^\d{3}$" ErrorMessage="Invalid CVV" ForeColor="Red" Display="Dynamic"/>
                            </div>
                        </div>
                    </div>

                    <div class="column-2">
                        <label for="cardnumber">Card Number</label>
                        <asp:TextBox ID="txtCardNumber" runat="server" TextMode="Password" MaxLength="16" CssClass="input"/>
                        <asp:RequiredFieldValidator ID="rfvCardNumber" runat="server" ControlToValidate="txtCardNumber" ErrorMessage="Card number required" ForeColor="Red" Display="Dynamic" ValidationGroup="ok"/>
                        <asp:RegularExpressionValidator ID="revCardNumber" runat="server" ControlToValidate="txtCardNumber" ValidationExpression="^\d{16}$" ErrorMessage="Enter valid 16-digit card number" ForeColor="Red" Display="Dynamic"/>

                        <span class="info">* CVV or CVC is the card security code, unique three digits number on the back of your card separate from its number.</span>
                    </div>
                </div>
            </div>

            <div class="panel-footer">
                <asp:Button ID="btnback" CssClass="btn back-btn" runat="server" Text="Back" OnClick="btnback_Click" CausesValidation="False"/>
                <asp:Button ID="btnpay" CssClass="btn next-btn" runat="server" Text="Pay" OnClick="btnpay_Click" ValidationGroup="ok"/>
            </div>
        </div>
    </form>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.1.1/jquery.min.js"></script>
    <script src="payment/script.js"></script>

    <script>
        // Extra client-side validation (example for immediate feedback)
        $(document).ready(function () {
            $("#<%= txtCardNumber.ClientID %>").on("input", function () {
                if ($(this).val().length < 16) {
                    $(this).css("border", "2px solid red");
                } else {
                    $(this).css("border", "2px solid green");
                }
            });
        });
    </script>
</body>
</html>
