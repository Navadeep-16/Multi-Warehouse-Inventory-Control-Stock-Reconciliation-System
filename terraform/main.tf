locals {
  common_java_env = {
    "JAVA_OPTS" = {
      value = "-Xms128m -Xmx320m"
    }
    "EUREKA_CLIENT_REGISTER_WITH_EUREKA" = {
      value = "false"
    }
    "EUREKA_CLIENT_FETCH_REGISTRY" = {
      value = "false"
    }
  }

  db_env = {
    "SPRING_DATASOURCE_URL" = {
      value = var.aiven_db_url
    }
    "SPRING_DATASOURCE_USERNAME" = {
      value = var.aiven_db_username
    }
    "SPRING_DATASOURCE_PASSWORD" = {
      value = var.aiven_db_password
    }
  }
}

# 1. Discovery Service (Eureka Server)
resource "render_web_service" "discovery_service" {
  name   = "omnistock-discovery-service"
  plan   = var.render_plan
  region = var.render_region

  runtime_source = {
    docker = {
      auto_deploy     = true
      branch          = var.git_branch
      repo_url        = var.github_repo_url
      dockerfile_path = "./discovery-service/Dockerfile"
      context         = "."
    }
  }

  env_vars = {
    "JAVA_OPTS" = {
      value = "-Xms128m -Xmx320m"
    }
  }
}

# 2. Auth Service (JWT RS256 + Users DB)
resource "render_web_service" "auth_service" {
  name   = "omnistock-auth-service"
  plan   = var.render_plan
  region = var.render_region

  runtime_source = {
    docker = {
      auto_deploy     = true
      branch          = var.git_branch
      repo_url        = var.github_repo_url
      dockerfile_path = "./auth-service/Dockerfile"
      context         = "."
    }
  }

  env_vars = merge(local.common_java_env, local.db_env)
}

# 3. Product Service
resource "render_web_service" "product_service" {
  name   = "omnistock-product-service"
  plan   = var.render_plan
  region = var.render_region

  runtime_source = {
    docker = {
      auto_deploy     = true
      branch          = var.git_branch
      repo_url        = var.github_repo_url
      dockerfile_path = "./product-service/Dockerfile"
      context         = "."
    }
  }

  env_vars = merge(local.common_java_env, local.db_env)
}

# 4. Inventory Service
resource "render_web_service" "inventory_service" {
  name   = "omnistock-inventory-service"
  plan   = var.render_plan
  region = var.render_region

  runtime_source = {
    docker = {
      auto_deploy     = true
      branch          = var.git_branch
      repo_url        = var.github_repo_url
      dockerfile_path = "./inventory-service/Dockerfile"
      context         = "."
    }
  }

  env_vars = merge(local.common_java_env, local.db_env, {
    "PRODUCT_SERVICE_URL" = {
      value = render_web_service.product_service.url
    }
  })
}

# 5. Order Service (Saga + Resilience4j)
resource "render_web_service" "order_service" {
  name   = "omnistock-order-service"
  plan   = var.render_plan
  region = var.render_region

  runtime_source = {
    docker = {
      auto_deploy     = true
      branch          = var.git_branch
      repo_url        = var.github_repo_url
      dockerfile_path = "./order-service/Dockerfile"
      context         = "."
    }
  }

  env_vars = merge(local.common_java_env, local.db_env, {
    "PRODUCT_SERVICE_URL" = {
      value = render_web_service.product_service.url
    }
    "INVENTORY_SERVICE_URL" = {
      value = render_web_service.inventory_service.url
    }
  })
}

# 6. API Gateway (Single Public Entry Point)
resource "render_web_service" "api_gateway" {
  name   = "omnistock-api-gateway"
  plan   = var.render_plan
  region = var.render_region

  runtime_source = {
    docker = {
      auto_deploy     = true
      branch          = var.git_branch
      repo_url        = var.github_repo_url
      dockerfile_path = "./api-gateway/Dockerfile"
      context         = "."
    }
  }

  env_vars = merge(local.common_java_env, {
    "AUTH_SERVICE_URI" = {
      value = render_web_service.auth_service.url
    }
    "PRODUCT_SERVICE_URI" = {
      value = render_web_service.product_service.url
    }
    "INVENTORY_SERVICE_URI" = {
      value = render_web_service.inventory_service.url
    }
    "ORDER_SERVICE_URI" = {
      value = render_web_service.order_service.url
    }
  })
}

# 7. React Frontend on Vercel
resource "vercel_project" "frontend" {
  name           = "omnistock-nexora-retail"
  framework      = "vite"
  root_directory = "frontend"

  git_repository = {
    type = "github"
    repo = var.github_repo_slug
  }
}

resource "vercel_project_environment_variable" "vite_api_base_url" {
  project_id = vercel_project.frontend.id
  key        = "VITE_API_BASE_URL"
  value      = "${render_web_service.api_gateway.url}/api"
  target     = ["production", "preview", "development"]
  sensitive  = false
}
