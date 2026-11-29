# OmniStock / Nexora Retail — Cloud Deployment Guide

## Cloud Architecture
* **Frontend (React + Vite):** Deployed on **Vercel** (`frontend/`, configured via `vercel.json` and `VITE_API_BASE_URL`).
* **Backend Microservices (Docker):** 6 Spring Boot 3.3 containers (`discovery-service`, `api-gateway`, `auth-service`, `product-service`, `inventory-service`, `order-service`) deployed on **Render** via `render.yaml` Blueprint or **Terraform** (`terraform/`).
* **Database:** **Aiven Cloud PostgreSQL** (`pg-df965df-artgalley.h.aivencloud.com:28387/defaultdb?sslmode=require`).

---

## Option A: Deploy Backend via Render Blueprint (Fastest — 1 Click)
1. Push your latest code to GitHub (`main` branch).
2. Log in to [Render Dashboard](https://dashboard.render.com) → **New +** → **Blueprint**.
3. Select this GitHub repository (`render.yaml` is detected automatically).
4. Enter your Aiven password when prompted for `SPRING_DATASOURCE_PASSWORD` on each database-backed service.
5. Click **Apply** to build and deploy all 6 Dockerized microservices.
6. Copy the live URL of `omnistock-api-gateway` (e.g. `https://omnistock-api-gateway.onrender.com`).

---

## Option B: Deploy Entire Stack via Terraform IaC (`terraform/`)
1. Install [Terraform](https://developer.hashicorp.com/terraform/install) (`>= 1.5.0`).
2. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars` and fill in:
   * `render_api_key` & `render_owner_id` (from Render Account Settings)
   * `vercel_api_token` (from Vercel Account Tokens)
   * `aiven_db_password`
3. Run:
   ```bash
   cd terraform
   terraform init
   terraform plan
   terraform apply
   ```

---

## Deploy Frontend to Vercel
1. Authenticate Vercel CLI:
   ```powershell
   vercel login
   ```
2. Set `VITE_API_BASE_URL` to `<your-api-gateway-url>/api` (e.g. `https://omnistock-api-gateway.onrender.com/api`) in Vercel Project Settings → Environment Variables, or deploy directly from `frontend/`:
   ```powershell
   cd frontend
   vercel --prod
   ```

---

## Local Docker Compose (Full Stack Verification)
To run all 7 containers locally (PostgreSQL + 6 microservices):
```powershell
docker compose up --build
```
*(To point local Docker containers at Aiven Cloud PostgreSQL instead of the local Postgres container, export `AUTH_DB_URL`, `PRODUCT_DB_URL`, `INVENTORY_DB_URL`, `ORDER_DB_URL`, `SPRING_DATASOURCE_USERNAME`, and `SPRING_DATASOURCE_PASSWORD`.)*
