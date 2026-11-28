# OmniStock / Nexora Retail - Postman API Documentation & Collections

This directory contains complete, pre-configured Postman collections and environment files for all microservices in the platform.

---

## 📁 Directory Structure

```
postman/
├── OmniStock_API_Collection.postman_collection.json  # Complete Master Collection (All 5 Services)
├── OmniStock_Local.postman_environment.json          # Postman Environment Variables (Local Dev)
├── services/                                         # Individual service collections
│   ├── auth-service.postman_collection.json          # Authentication (Register, Login)
│   ├── product-service.postman_collection.json       # Product catalog CRUD & Validation
│   ├── inventory-service.postman_collection.json     # Stock, reservations & Warehouses
│   └── order-service.postman_collection.json         # Order placement & Saga transactions
└── README.md                                         # This documentation
```

---

## 🚀 How to Import into Postman

1. Open Postman.
2. Click **Import** (top left).
3. Select or drag-and-drop:
   - `OmniStock_API_Collection.postman_collection.json`
   - `OmniStock_Local.postman_environment.json`
4. In the top-right corner of Postman, select the **OmniStock - Local Environment** from the environment dropdown.

---

## 🔑 Automated JWT Authentication Workflow

1. Send the **1. Authentication Service -> Login** request.
2. A Postman Test Script automatically extracts the RS256 token and saves it to the `{{token}}` variable.
3. All subsequent requests in the **Product**, **Inventory**, and **Order** services automatically inherit this Bearer Token!

---

## 🌐 Service Ports & Base URLs

| Service | Port (Direct) | API Gateway Route | Description |
|---|---|---|---|
| **API Gateway** | `8080` (or `8085`) | Entry Point (`http://localhost:8080`) | Central routing & JWT gateway filter |
| **Auth Service** | `8081` | `/api/auth/**` | User authentication & JWT issuance |
| **Product Service** | `8082` | `/api/products/**` | Product catalog CRUD (Manager-protected) |
| **Inventory Service** | `8083` | `/api/inventory/**` | Stock items, replenishment, reservations |
| **Warehouse Controller**| `8083` | Direct: `:8083/api/warehouses` | Warehouse definitions |
| **Order Service** | `8084` | `/api/orders/**` | Order Saga orchestration |
| **Eureka Discovery** | `8761` | Direct: `http://localhost:8761` | Service registry |

---

## 🧪 Recommended Step-by-Step Testing Flow

1. **Register Manager:** Run `POST /api/auth/register` with role `MANAGER`.
2. **Login:** Run `POST /api/auth/login` (Token will be auto-saved).
3. **Create Warehouse:** Run `POST http://localhost:8083/api/warehouses` to create Warehouse ID 1.
4. **Create Product:** Run `POST /api/products` (Requires MANAGER) to create Product ID 1.
5. **Replenish Stock:** Run `PUT /api/inventory/replenish` to add 100 units to Warehouse 1.
6. **Place Order:** Run `POST /api/orders` to order 2 units (decrements stock via Saga).
7. **Verify Stock:** Run `GET /api/inventory/1` to verify stock decreased from 100 to 98.
