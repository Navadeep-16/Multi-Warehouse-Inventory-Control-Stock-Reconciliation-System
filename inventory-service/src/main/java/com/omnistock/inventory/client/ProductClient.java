package com.omnistock.inventory.client;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@FeignClient(name = "product-service", url = "${PRODUCT_SERVICE_URL:}")
public interface ProductClient {
    @GetMapping("/api/products/{id}/validate")
    Object validateProduct(@PathVariable("id") Long id);
}
