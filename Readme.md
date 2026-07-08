# AWS ALB Path-Based Routing with NGINX

## 📌 Project Overview

This project demonstrates how to configure an AWS Application Load Balancer (ALB) to route incoming HTTP requests to different EC2 instances based on URL paths using Path-Based Routing.

Each EC2 instance runs an NGINX web server configured via EC2 User Data and serves a unique web page.

---

## 🏗️ Architecture

```
 Internet
 │
 ▼
 Application Load Balancer
 (HTTP Listener :80)
 │
 ┌─────────────────┼─────────────────┐
 │ │ │
 ▼ ▼ ▼
 Path: / Path: /images Path: /about
 │ │ │
 ▼ ▼ ▼
 Target Group A Target Group B Target Group C
 │ │ │
 ▼ ▼ ▼
 EC2 Instance A EC2 Instance B EC2 Instance C
 (Home Page) (Images Page) (About Page)
 │ │ │
 ▼ ▼ ▼
 NGINX NGINX NGINX
```

---

## 🚀 Technologies Used

- AWS VPC
- Public Subnets
- Internet Gateway
- Route Tables
- Security Groups
- Amazon EC2
- Application Load Balancer (ALB)
- Target Groups
- Listener Rules
- EC2 User Data
- NGINX
- Ubuntu Server

---

## 📂 Routing Configuration

| URL Path | Target Group | Backend Server |
|----------|--------------|----------------|
| `/` | Target Group A | Home Page |
| `/registration` | Target Group B | Registration Page |
| `/about` | Target Group C | About Page |

---

## ⚙️ Project Workflow

1. Created a custom VPC.
2. Configured Public Subnets across multiple Availability Zones.
3. Attached an Internet Gateway.
4. Configured Route Tables.
5. Created Security Groups.
6. Launched three Ubuntu EC2 instances.
7. Used EC2 User Data to:
 - Install NGINX
 - Start and enable NGINX
 - Deploy a custom HTML page
8. Created three Target Groups.
9. Registered each EC2 instance with its respective Target Group.
10. Created an Application Load Balancer.
11. Configured Listener Rules for Path-Based Routing.
12. Verified routing through the ALB DNS.

---

## 🌐 Output

### Home Page

```
http://<ALB-DNS>/
```

Displays:

- Home Page
- Hostname
- Private IP
- Public IP

---

### Images Page

```
http://<ALB-DNS>/images
```

Displays:

- Registration Page
- Hostname
- Private IP
- Public IP

---

### About Page

```
http://<ALB-DNS>/about
```

Displays:

- About Page
- Hostname
- Private IP
- Public IP

---

## 📸 Screenshots

```
screenshots/
├── architecture.png
├── home-page.png
├── images-page.png
├── about-page.png
├── target-groups.png
├── listener-rules.png
└── alb.png
```

---

## 📁 Repository Structure

```
aws-alb-path-routing/
│
├── README.md
├── home-userdata.sh
├── images-userdata.sh
├── about-userdata.sh
├── architecture.png
└── screenshots/
```

---

## 💡 Key Learnings

- AWS Networking fundamentals
- Application Load Balancer
- Path-Based Routing
- Target Groups
- Listener Rules
- EC2 User Data Automation
- NGINX Web Server
- High Availability using Multiple Availability Zones
- Infrastructure Automation

---

## 📈 Production Use Cases

- Microservices Architecture
- API Routing
- Multi-Application Hosting
- Web Application Load Balancing
- Highly Available Web Application
