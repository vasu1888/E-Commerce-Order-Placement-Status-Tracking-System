```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Successful | E-Commerce</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f1f5f9;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .success-card {
            background: #ffffff;
            width: 100%;
            max-width: 520px;
            padding: 40px 30px;
            border-radius: 14px;
            text-align: center;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.08);
        }

        .success-icon {
            width: 75px;
            height: 75px;
            background: #dcfce7;
            color: #16a34a;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 42px;
            margin: 0 auto 22px;
        }

        h2 {
            color: #166534;
            font-size: 27px;
            margin-bottom: 12px;
        }

        .message {
            color: #64748b;
            font-size: 15px;
            margin-bottom: 28px;
        }

        .order-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 20px;
            border-radius: 9px;
            margin-bottom: 22px;
        }

        .order-label {
            color: #64748b;
            font-size: 13px;
            margin-bottom: 10px;
        }

        .order-id {
            color: #1d4ed8;
            font-size: 20px;
            font-weight: bold;
            overflow-wrap: anywhere;
            margin-bottom: 15px;
        }

        .copy-btn {
            background: #e2e8f0;
            color: #334155;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 13px;
        }

        .copy-btn:hover {
            background: #cbd5e1;
        }

        .status {
            display: inline-block;
            background: #dcfce7;
            color: #166534;
            padding: 8px 18px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .track-btn {
            display: block;
            width: 100%;
            background: #2563eb;
            color: white;
            padding: 14px;
            border-radius: 7px;
            text-decoration: none;
            font-weight: bold;
            margin-bottom: 18px;
        }

        .track-btn:hover {
            background: #1d4ed8;
        }

        .another-order {
            color: #2563eb;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .another-order:hover {
            text-decoration: underline;
        }

        @media (max-width: 480px) {
            .success-card {
                padding: 30px 20px;
            }

            h2 {
                font-size: 23px;
            }

            .order-id {
                font-size: 17px;
            }
        }
    </style>

    <script>
        function copyOrderId() {
            const orderId = document.getElementById("orderId").innerText;

            navigator.clipboard.writeText(orderId)
                .then(function () {
                    document.getElementById("copyMessage").innerText =
                        "Order ID copied successfully!";
                })
                .catch(function () {
                    document.getElementById("copyMessage").innerText =
                        "Unable to copy. Please select the Order ID manually.";
                });
        }
    </script>

</head>

<body>

    <div class="success-card">

        <div class="success-icon">
            &#10003;
        </div>

        <h2>Order Placed Successfully!</h2>

        <p class="message">
            Thank you for your order. Your order details have been saved successfully.
        </p>

        <div class="order-box">

            <p class="order-label">YOUR ORDER ID</p>

            <div class="order-id" id="orderId">
                ${orderId}
            </div>

            <button type="button" class="copy-btn" onclick="copyOrderId()">
                Copy Order ID
            </button>

            <p id="copyMessage"
               style="color:#16a34a; font-size:12px; margin-top:10px;">
            </p>

        </div>

        <p style="color:#64748b; margin-bottom:10px;">
            Initial Order Status
        </p>

        <div class="status">
            PLACED
        </div>

        <a class="track-btn"
           href="${pageContext.request.contextPath}/order/track">
            Track Your Order
        </a>

        <a class="another-order"
           href="${pageContext.request.contextPath}/order/place">
            + Place Another Order
        </a>

    </div>

</body>
</html>
