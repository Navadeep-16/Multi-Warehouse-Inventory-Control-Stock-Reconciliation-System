package com.omnistock.order.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.Map;

@FeignClient(name = "product-service", url = "${PRODUCT_SERVICE_URL:}")
public interface ProductClient {
    @GetMapping("/api/products/{id}/validate")
    Map<String, Object> validateProduct(@PathVariable("id") Long id);
}
