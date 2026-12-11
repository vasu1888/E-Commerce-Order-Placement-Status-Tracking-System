
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Track Your Order</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f3f6fb;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
            color: #263238;
        }

        .container {
            width: 100%;
            max-width: 650px;
            background: #fff;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h2 {
            color: #173b68;
            margin-bottom: 10px;
        }

        .header p {
            color: #718096;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 9px;
            font-weight: bold;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 13px;
            border: 1px solid #d5dce5;
            border-radius: 7px;
            font-size: 15px;
            outline: none;
        }

        .form-control:focus {
            border-color: #2878d0;
            box-shadow: 0 0 0 3px rgba(40, 120, 208, 0.12);
        }

        .submit-btn {
            width: 100%;
            padding: 14px;
            background: #1769aa;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.2s;
        }

        .submit-btn:hover {
            background: #10558d;
        }

        .error {
            color: #d93025;
            background: #fff1f0;
            border: 1px solid #ffd5d2;
            padding: 12px;
            border-radius: 7px;
            margin-top: 18px;
            font-size: 14px;
        }

        .order-details {
            margin-top: 30px;
            border: 1px solid #e1e8f0;
            border-radius: 10px;
            overflow: hidden;
        }

        .details-header {
            background: #173b68;
            color: white;
            padding: 16px 20px;
            font-size: 17px;
            font-weight: bold;
        }

        .details-body {
            padding: 18px 20px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            padding: 12px 0;
            border-bottom: 1px solid #edf0f4;
            font-size: 14px;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            color: #68778a;
            font-weight: bold;
        }

        .detail-value {
            text-align: right;
            overflow-wrap: anywhere;
        }

        .status {
            color: #16834a;
            background: #e7f7ee;
            padding: 6px 12px;
            border-radius: 20px;
            font-weight: bold;
            display: inline-block;
        }

        .footer {
            text-align: center;
            margin-top: 25px;
        }

        .footer a {
            color: #1769aa;
            text-decoration: none;
            font-weight: bold;
        }

        .footer a:hover {
            text-decoration: underline;
        }

        @media (max-width: 480px) {
            .container {
                padding: 22px 17px;
            }

            .detail-row {
                flex-direction: column;
                gap: 6px;
            }

            .detail-value {
                text-align: left;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        <h2>Track Your Order</h2>
        <p>Enter your Order ID to check your order details and status.</p>
    </div>

    <form action="${pageContext.request.contextPath}/order/track"
          method="post">

        <div class="form-group">
            <label for="orderId">Order ID</label>

            <input type="text"
                   id="orderId"
                   name="orderId"
                   class="form-control"
                   placeholder="Enter your Order ID"
                   required>
        </div>

        <button type="submit" class="submit-btn">
            Track Order
        </button>

    </form>

    <c:if test="${not empty errorMessage}">
        <div class="error">
            ${errorMessage}
        </div>
    </c:if>

    <c:if test="${not empty order}">

        <div class="order-details">

            <div class="details-header">
                Order Details
            </div>

            <div class="details-body">

                <div class="detail-row">
                    <span class="detail-label">Order ID</span>
                    <span class="detail-value">${order.orderId}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Customer Name</span>
                    <span class="detail-value">${order.customerName}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Mobile Number</span>
                    <span class="detail-value">${order.mobileNumber}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Product Name</span>
                    <span class="detail-value">${order.productName}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Quantity</span>
                    <span class="detail-value">${order.quantity}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Delivery Address</span>
                    <span class="detail-value">${order.deliveryAddress}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Order Date</span>
                    <span class="detail-value">${order.orderDate}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Order Status</span>
                    <span class="detail-value">
                        <span class="status">${order.orderStatus}</span>
                    </span>
                </div>

            </div>
        </div>

    </c:if>

    <div class="footer">
        <a href="${pageContext.request.contextPath}/order/place">
            + Place New Order
        </a>
    </div>

</div>

</body>
</html>
