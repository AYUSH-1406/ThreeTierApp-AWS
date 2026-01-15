
# 🌍 Wanderlust – 3-Tier MERN Application (AWS Deployment)

A **production-ready 3-tier web application** built using **Vite (Frontend)**, **Node.js/Express (Backend)**, and **MongoDB Atlas**, deployed on **AWS Free Tier** following cloud and DevOps best practices.

---

## 🏗️ Architecture Overview

```
User
 ↓
S3 Static Website (Vite Frontend)
 ↓
EC2 (Node.js Backend)
 ↓
MongoDB Atlas (Managed Database)
```

* **Frontend**: Vite + React (Static Hosting on S3)
* **Backend**: Node.js + Express (Ubuntu EC2)
* **Database**: MongoDB Atlas (Managed)
* **Infrastructure**: AWS Free Tier
* **Process Management**: PM2

---

## ✨ Features

* Full-stack MERN application
* Environment-based configuration
* MongoDB Atlas integration
* Production-ready backend (PM2)
* SPA routing support on S3
* Scalable and cloud-native design

---

## 📂 Project Structure

```
wanderlust-3tier-project/
│
├── frontend/          # Vite frontend
│   ├── src/
│   ├── dist/          # Production build
│   └── .env.production
│
├── backend/           # Node.js backend
│   ├── index.js
│   ├── routes/
│   ├── models/
│   └── .env
│
└── README.md
```

---

## ⚙️ Prerequisites

* Node.js ≥ 18
* npm
* AWS Account (Free Tier)
* MongoDB Atlas Account
* Git

---

## 🚀 Local Development Setup

### 1️⃣ Clone Repository

```bash
git clone https://github.com/NotHarshhaa/DevOps-Projects.git
cd DevOps-Project-39/wanderlust-3tier-project
```

---

### 2️⃣ Backend Setup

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

Start backend:

```bash
npm start
```

Backend runs at:

```
http://localhost:5000
```

---

### 3️⃣ Frontend Setup

```bash
cd ../frontend
npm install
```

Create `.env`:

```env
VITE_API_URL=http://localhost:5000
```

Start frontend:

```bash
npm run dev
```

Frontend runs at:

```
http://localhost:5173
```

---

## ☁️ AWS Deployment Overview

### Backend

* Deployed on **Ubuntu EC2**
* Managed using **PM2**
* Exposed via **EC2 Public IP**
* Connected to **MongoDB Atlas**

### Frontend

* Built using `npm run build`
* Hosted on **S3 Static Website Hosting**
* SPA routing configured using `index.html`

---

## 🔐 Security Best Practices

* Environment variables used for secrets
* MongoDB Atlas IP whitelisting
* EC2 access restricted via Security Groups
* No credentials committed to GitHub

---

## 📈 Future Enhancements

* Docker containerization
* Kubernetes (EKS) deployment
* CI/CD with GitHub Actions
* Application Load Balancer (ALB)
* CloudFront + HTTPS
* Secrets Manager integration
* Auto-scaling with HPA

---

## 🧠 Interview Explanation (Quick)

> “This project follows a 3-tier architecture where the frontend is hosted on S3, backend runs on EC2 with PM2, and MongoDB Atlas is used as a managed database. It’s designed to be cloud-native, scalable, and production-ready.”

---

## 👤 Author

**Ayush Srivastava**
Cloud & DevOps Engineer


* **Add architecture diagram**
* **Add badges (AWS, Docker, Kubernetes)**
