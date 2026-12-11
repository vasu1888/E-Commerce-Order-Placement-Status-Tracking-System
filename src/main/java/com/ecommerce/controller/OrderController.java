
package com.ecommerce.controller;

import java.time.LocalDate;

import jakarta.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ecommerce.entity.Order;
import com.ecommerce.request.OrderRequest;
import com.ecommerce.service.OrderService;
import com.ecommerce.util.OrderIdGenerator;

@Controller
@RequestMapping("/order")
public class OrderController {

    @Autowired
    private OrderService orderService;

    // Display Place Order page
    @GetMapping("/place")
    public String showPlaceOrderPage(Model model) {

        model.addAttribute("orderRequest", new OrderRequest());

        return "place-order";
    }

    // Receive Place Order form submission
    @PostMapping("/place")
    public String placeOrder(
            @Valid @ModelAttribute("orderRequest") OrderRequest request,
            BindingResult result,
            Model model) {

        // Check form validation
        if (result.hasErrors()) {
            return "place-order";
        }

        // Convert request data into Order entity
        Order order = new Order();

        order.setOrderId(OrderIdGenerator.generateOrderId());
        order.setCustomerName(request.getCustomerName());
        order.setMobileNumber(request.getMobileNumber());
        order.setProductName(request.getProductName());
        order.setQuantity(request.getQuantity());
        order.setDeliveryAddress(request.getDeliveryAddress());

        order.setOrderDate(LocalDate.now());
        order.setOrderStatus("PLACED");

        // Save order through Service layer
        orderService.placeOrder(order);

        // Redirect to success page
        return "redirect:/order/success?orderId=" + order.getOrderId();
    }

    // Display order confirmation
    @GetMapping("/success")
    public String showOrderSuccess(
            @RequestParam("orderId") String orderId,
            Model model) {

        model.addAttribute("orderId", orderId);

        return "order-success";
    }
    
    
    
    @GetMapping("/track")
    public String showTrackOrderPage() {
        return "track-order";
    }
    @PostMapping("/track")
    public String trackOrder(
            @RequestParam("orderId") String orderId,
            Model model) {

        Order order = orderService.trackOrder(orderId);

        if (order == null) {
            model.addAttribute("errorMessage",
                    "Order ID not found. Please check your Order ID.");
            return "track-order";
        }

        model.addAttribute("order", order);
        return "track-order";
    }
    
    
}
