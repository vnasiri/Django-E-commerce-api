# Django E-commerce API

## A RESTful backend for an e‑commerce system, providing shopping cart, order processing, user authentication, background tasks, and auto-generated API documentation.

---

## ⭐ Features

- User registration, login, profile with JWT authentication  
- Product listing, detail, filtering, and search  
- Shopping cart, checkout, and order processing  
- Order history, status tracking  
- Background task processing (e.g. emails, inventory updates)  
- Caching, asynchronous operations, optimizations  
- Monitoring of task queues via Flower  
- Automated tests and load testing  
- Auto‑generated API docs (Swagger UI / ReDoc)  
- Dockerized for development & production  
- More robust rate limiting / throttling, caching strategies

## 🧰 Tech Stack

- Python / Django 5.2  
- Django REST Framework (DRF)  
- Djoser (JWT-based auth)  
- PostgreSQL  
- Celery + Redis  
- Flower  
- pytest & pytest-watch  
- Locust  
- UV (dependency management)  
- Docker & Docker Compose (multistage)  
- drf-spectacular (for OpenAPI / Swagger)

📊 Monitoring & Background Tasks

- Flower is used for monitoring Celery tasks, queues, and status

- Celery handles asynchronous tasks (e.g. sending emails, order processing)

- Redis is used as both broker & result backend

- Schedule periodic tasks via Celery Beat (if needed)

---

⚠️ Limitations & Roadmap

- No payment gateway (Stripe, PayPal, etc.) implemented

- No built-in UI / frontend

- Analytics, admin dashboards, reporting

- Celery Beat
