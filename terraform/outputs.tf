output "api_gateway_url" {
  description = "Public URL of the Spring Cloud API Gateway"
  value       = render_web_service.api_gateway.url
}

output "discovery_service_url" {
  description = "Public URL of the Eureka Discovery Server"
  value       = render_web_service.discovery_service.url
}

output "auth_service_url" {
  description = "Public URL of Auth Service"
  value       = render_web_service.auth_service.url
}

output "product_service_url" {
  description = "Public URL of Product Service"
  value       = render_web_service.product_service.url
}

output "inventory_service_url" {
  description = "Public URL of Inventory Service"
  value       = render_web_service.inventory_service.url
}

output "order_service_url" {
  description = "Public URL of Order Service"
  value       = render_web_service.order_service.url
}

output "vercel_project_id" {
  description = "Vercel Frontend Project ID"
  value       = vercel_project.frontend.id
}
