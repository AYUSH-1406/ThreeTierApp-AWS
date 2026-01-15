
# 🌍 Wanderlust – Production-Ready 3-Tier MERN Application (AWS)

A **cloud-native, production-ready 3-tier MERN application** built with **Vite (Frontend)**, **Node.js/Express (Backend)**, and **MongoDB Atlas**, deployed on **AWS Free Tier** using **Amazon EKS (Kubernetes)** and **S3 Static Website Hosting** following DevOps best practices.

---

## 🏗️ Architecture Overview

```
User
 ↓
S3 Static Website (Vite Frontend)
 ↓
AWS Application Load Balancer
 ↓
Amazon EKS (Node.js Backend Pods)
 ↓
MongoDB Atlas (Managed Database)
```

### Architecture Highlights

* Frontend served as a **static SPA on S3**
* Backend deployed as **containerized microservice on EKS**
* Traffic routed via **ALB Ingress Controller**
* Database managed externally using **MongoDB Atlas**
* Designed for **scalability, high availability, and production use**

---

## 🧱 Technology Stack

### Frontend

* Vite + React
* Hosted on **Amazon S3**
* SPA routing enabled

### Backend

* Node.js + Express
* Dockerized application
* Deployed on **Amazon EKS**
* Managed using **Kubernetes Deployments & Services**

### Database

* MongoDB Atlas (Managed NoSQL DB)
* Secure IP whitelisting

### Cloud & DevOps

* AWS Free Tier
* Amazon EKS
* Amazon S3
* AWS ALB Ingress Controller
* Docker
* Kubernetes (YAML manifests)
* PM2 (local & EC2 testing phase)

---

## ✨ Key Features

* Full-stack MERN architecture
* Environment-based configuration
* Dockerized backend
* Kubernetes-native deployment
* External managed database (Atlas)
* Scalable & cloud-ready design
* Secure secret handling
* Interview-ready DevOps project

---

## 📂 Project Structure

```
wanderlust-3tier-project/
│
├── frontend/                  # Vite frontend
│   ├── src/
│   ├── dist/                  # Production build
│   └── .env.production
│
├── backend/                   # Node.js backend
│   ├── index.js
│   ├── routes/
│   ├── models/
│   ├── Dockerfile
│   └── .env
│
├── k8s/                        # Kubernetes manifests
│   ├── backend-deployment.yaml
│   ├── backend-service.yaml
│   └── ingress.yaml
│
└── README.md
```

---

## ⚙️ Prerequisites

* Node.js ≥ 18
* Docker
* kubectl
* AWS CLI
* eksctl
* AWS Account (Free Tier)
* MongoDB Atlas Account

---

## 🚀 Local Development Setup

### 1️⃣ Clone Repository

```bash
git clone https://github.com/NotHarshhaa/DevOps-Projects.git
cd DevOps-Project-39/wanderlust-3tier-project
```

---

### 2️⃣ Backend (Local)

```bash
cd backend
npm install
```

Create `.env`:

```env
PORT=5000
MONGO_URI=mongodb+srv://<username>:<password>@<cluster>.mongodb.net/wanderlust
NODE_ENV=development
```

Run backend:

```bash
npm start
```

Backend URL:

```
http://localhost:5000
```

---

### 3️⃣ Frontend (Local)

```bash
cd ../frontend
npm install
```

Create `.env`:

```env
VITE_API_URL=http://localhost:5000
```

Run frontend:

```bash
npm run dev
```

Frontend URL:

```
http://localhost:5173
```

---

## ☁️ AWS Production Deployment

### 🔹 Backend Deployment (Amazon EKS)

* Backend containerized using Docker
* Image pushed to **Amazon ECR**
* Kubernetes resources:

  * Deployment
  * ClusterIP Service
  * ALB Ingress
* Backend exposed via **Application Load Balancer**
* Environment variables injected via Kubernetes manifests

```bash
kubectl apply -f k8s/
```

---

### 🔹 Frontend Deployment (Amazon S3)

```bash
cd frontend
npm run build
```

* Upload `dist/` contents to S3 bucket
* Enable **Static Website Hosting**
* Configure `index.html` as error document for SPA routing

---

## 🔐 Security Best Practices

* Secrets managed via environment variables
* MongoDB Atlas IP whitelisting
* EKS access via IAM roles
* Security Groups restricted
* No secrets committed to GitHub

---

## 📈 Future Enhancements

* CI/CD with GitHub Actions
* Helm charts
* Horizontal Pod Autoscaler (HPA)
* CloudFront + HTTPS
* AWS Secrets Manager
* Blue-Green / Canary deployments
* Observability (Prometheus + Grafana)

---

## 👤 Author

**Ayush Srivastava**
Cloud & DevOps Engineer

---

## 🏷️ Badges (Optional)

```
AWS | Docker | Kubernetes | MongoDB | MERN | DevOps
```

---

This README is **perfect for interviews, GitHub recruiters, and DevOps portfolios**.
