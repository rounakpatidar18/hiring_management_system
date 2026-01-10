# Hiring Management System (ATS)

A production-ready **Applicant Tracking System (ATS)** built with **Ruby on Rails** that supports **role-based access**, **job postings**, **candidate applications**, **resume uploads**, and **real-time recruiter workflows**.

---

## 🎯 Why This Project?

This project simulates a real-world hiring platform used by companies to manage recruitment workflows.

It demonstrates:  
- Role-based authorization (Admin / Recruiter / Candidate)  
- Scalable Rails architecture  
- Real hiring lifecycle  
- Modern Rails (Hotwire / Turbo)  
- Admin analytics & dashboards  
- Production-ready Docker setup  

---

## 🧠 Key Features

### Authentication & Roles
- Secure authentication using Devise  
- Role-based access control (Admin, Recruiter, Candidate)  

### Recruiter Features
- Post and manage job listings  
- View applications grouped per job  
- Shortlist / reject candidates in real-time (Turbo)  
- Download candidate resumes  

### Candidate Features
- Browse available jobs  
- Apply for jobs with resume upload  
- Track application status in profile  

### Admin Features
- Platform-wide analytics dashboard  
- User, job, and application metrics  
- Charts for hiring trends and pipeline insights  

---

## 🏗️ Technical Highlights
- Hotwire Turbo for real-time UI updates  
- Active Storage for resume uploads  
- Chart.js for admin analytics  
- Docker & Docker Compose for consistent environments  

---

## 🧱 Tech Stack
- Ruby 3.2  
- Ruby on Rails 7  
- PostgreSQL  
- Devise  
- Hotwire (Turbo)  
- Active Storage  
- Bootstrap 5  
- Chart.js  
- Docker & Docker Compose  

---

## 🏗️ System Roles & Permissions

| Role       | Capabilities |
|------------|--------------|
| Admin      | View analytics, manage platform |
| Recruiter  | Post jobs, manage applications |
| Candidate  | Apply to jobs, track status |

---

## 🧭 Application Flow
- **Admin** → Monitors platform metrics  
- **Recruiter** → Posts jobs → Reviews applications  
- **Candidate** → Applies for jobs → Tracks status  

---

## 📂 Folder Structure (Simplified)
app/
├── controllers/
│ ├── admin/
│ ├── recruiter/
│ └── job_applications_controller.rb
├── models/
│ ├── user.rb
│ ├── job.rb
│ └── job_application.rb
├── views/
│ ├── admin/
│ ├── recruiter/
│ ├── profiles/
│ └── job_applications/


---

## ⚡ Real-Time Features (Turbo)
Recruiters can update application status (Shortlist / Reject) without page reloads using Turbo Streams, improving UX and performance.

---

## 📊 Admin Analytics
Admin dashboard provides:  
- Users by role  
- Applications by status  
- Jobs posted over time  
- Visual charts using Chart.js  

---

## 🐳 Running with Docker (Recommended)

### Prerequisites
- Docker  
- Docker Compose  

```bash
docker-compose build
docker-compose up
