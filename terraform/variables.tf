variable "render_api_key" {
  description = "Render API Key (or set RENDER_API_KEY env var)"
  type        = string
  sensitive   = true
  default     = null
}

variable "render_owner_id" {
  description = "Render Owner/Team ID starting with usr- or tea- (or set RENDER_OWNER_ID env var)"
  type        = string
  default     = null
}

variable "vercel_api_token" {
  description = "Vercel API Token (or set VERCEL_API_TOKEN env var)"
  type        = string
  sensitive   = true
  default     = null
}

variable "github_repo_url" {
  description = "Full GitHub repository URL for Render Docker builds"
  type        = string
  default     = "https://github.com/Navadeep-16/Multi-Warehouse-Inventory-Control-Stock-Reconciliation-System"
}

variable "github_repo_slug" {
  description = "GitHub org/repo slug for Vercel Git integration"
  type        = string
  default     = "Navadeep-16/Multi-Warehouse-Inventory-Control-Stock-Reconciliation-System"
}

variable "git_branch" {
  description = "Branch deployed to cloud"
  type        = string
  default     = "main"
}

variable "render_region" {
  description = "Render deployment region"
  type        = string
  default     = "oregon"
}

variable "render_plan" {
  description = "Render service plan (free or starter)"
  type        = string
  default     = "free"
}

variable "aiven_db_url" {
  description = "JDBC URL for Aiven Cloud PostgreSQL"
  type        = string
  default     = "jdbc:postgresql://pg-df965df-artgalley.h.aivencloud.com:28387/defaultdb?sslmode=require"
}

variable "aiven_db_username" {
  description = "Aiven Cloud PostgreSQL username"
  type        = string
  default     = "avnadmin"
}

variable "aiven_db_password" {
  description = "Aiven Cloud PostgreSQL password"
  type        = string
  sensitive   = true
}
