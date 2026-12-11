
package com.ecommerce.util;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.UUID;

public class OrderIdGenerator {

    private static final DateTimeFormatter DATE_FORMAT =
            DateTimeFormatter.ofPattern("yyyyMMdd");

    private OrderIdGenerator() {
        // Prevent object creation
    }

    public static String generateOrderId() {

        String date = LocalDate.now().format(DATE_FORMAT);

        String uniquePart = UUID.randomUUID()
                .toString()
                .replace("-", "")
                .substring(0, 8)
                .toUpperCase();

        return "ORD" + date + uniquePart;
    }
}
