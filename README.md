---

## 🏗️ Architecture Design

This project implements a **2-tier AWS architecture using Terraform (Infrastructure as Code)**.

---

### 📌 Components Used:
- VPC (Virtual Private Cloud)
- Public Subnet (Web Tier)
- Private Subnet (Database Tier)
- EC2 Instance (Web Server)
- RDS MySQL Database
- Bastion Host (Secure Access Point)
- Internet Gateway
- NAT Gateway
- Security Groups

---

### 🔄 Architecture Flow:

- Users access the application through the Internet Gateway
- Web server (EC2) runs in the public subnet
- Database (RDS MySQL) is deployed in the private subnet and is not directly accessible from the internet
- Bastion Host in the public subnet is used as a secure gateway to access private resources via SSH

---

### 🔐 Security Design:

- Database is fully isolated from the public internet
- Only Bastion Host allows controlled access to private instances
- Security Groups enforce strict inbound and outbound traffic rules
- NAT Gateway enables secure outbound internet access for private subnet resources


## Author

**Kisan Deep Lamichhane**
