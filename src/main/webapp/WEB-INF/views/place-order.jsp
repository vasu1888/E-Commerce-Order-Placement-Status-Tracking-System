
```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Place Your Order | E-Commerce</title>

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
            padding: 30px 15px;
        }

        .container {
            background: #ffffff;
            width: 100%;
            max-width: 550px;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.08);
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h2 {
            color: #1e293b;
            font-size: 28px;
            margin-bottom: 10px;
        }

        .header p {
            color: #64748b;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            color: #334155;
            font-weight: bold;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            font-size: 15px;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-control:focus {
            border-color: #2563eb;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 90px;
        }

        .error {
            color: #dc2626;
            font-size: 12px;
            display: block;
            margin-top: 5px;
        }

        .submit-btn {
            width: 100%;
            padding: 14px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 5px;
        }

        .submit-btn:hover {
            background: #1d4ed8;
        }

        .footer {
            text-align: center;
            margin-top: 22px;
            font-size: 14px;
        }

        .footer a {
            color: #2563eb;
            text-decoration: none;
            font-weight: bold;
        }

        .footer a:hover {
            text-decoration: underline;
        }

        @media (max-width: 480px) {
            .container {
                padding: 25px 20px;
            }

            .header h2 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="header">
            <h2>Place Your Order</h2>
            <p>Enter your details to place a new order.</p>
        </div>

        <form:form
            action="${pageContext.request.contextPath}/order/place"
            method="post"
            modelAttribute="orderRequest">

            <div class="form-group">
                <label>Customer Name</label>
                <form:input path="customerName"
                            cssClass="form-control"
                            placeholder="Enter your full name"/>
                <form:errors path="customerName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Mobile Number</label>
                <form:input path="mobileNumber"
                            cssClass="form-control"
                            placeholder="Enter mobile number"/>
                <form:errors path="mobileNumber" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Product Name</label>
                <form:input path="productName"
                            cssClass="form-control"
                            placeholder="Enter product name"/>
                <form:errors path="productName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Quantity</label>
                <form:input path="quantity"
                            type="number"
                            min="1"
                            cssClass="form-control"
                            placeholder="Enter quantity"/>
                <form:errors path="quantity" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Delivery Address</label>
                <form:textarea path="deliveryAddress"
                               cssClass="form-control"
                               placeholder="Enter complete delivery address"/>
                <form:errors path="deliveryAddress" cssClass="error"/>
            </div>

            <button type="submit" class="submit-btn">
                Place Order
            </button>

        </form:form>

        <div class="footer">
            Already placed an order?
            <a href="${pageContext.request.contextPath}/order/track">
                Track Your Order
            </a>
        </div>

    </div>

</body>
</html>