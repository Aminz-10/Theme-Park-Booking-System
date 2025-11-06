# 🎢 Theme Park Booking System

**Theme Park Booking System** is a web-based platform developed to simplify the process of **ticket reservations, customer management, and payment handling** for theme park visitors.  
The system allows users to book tickets online while administrators can manage bookings, schedules, and park capacity efficiently through a centralized dashboard.

---

## 🧠 Project Overview

This project was developed as part of the **CSC584 – Technology Entrepreneurship** course.  
It aims to digitalize the traditional, manual ticketing process often used at theme parks — improving convenience, reducing queue times, and enhancing operational efficiency.

The system benefits both **visitors** (easy booking and payment) and **staff** (simplified record keeping and customer tracking).

---

## ✨ Key Features

### 🎟️ User Features
- 🧾 Register and log in securely  
- 🎫 Book tickets for different attractions or packages  
- 💳 Make online payments and receive digital receipts  
- 🔍 Check booking status and ticket details  
- 📅 Cancel or modify existing bookings  

### 🧑‍💼 Admin Features
- 📋 Manage park ticket categories and pricing  
- 🧍 View and approve or cancel user bookings  
- 💰 Generate financial and booking reports  
- 📊 Monitor daily visitor capacity and ticket sales  
- 🔐 Role-based login for administrators and customers  

---

## 🏗️ System Architecture

| Layer | Description |
|--------|-------------|
| 🎨 **Frontend** | User interface for customers and admins (HTML, CSS, Bootstrap) |
| ⚙️ **Backend** | Handles booking logic, authentication, and payment operations (PHP / C#) |
| 🗄️ **Database** | Stores user data, booking details, and transaction history (MySQL) |

---

## ⚙️ Tech Stack

| Component | Technology |
|------------|-------------|
| **Language** | PHP / C# |
| **Frontend** | HTML, CSS, JavaScript, Bootstrap |
| **Database** | MySQL |
| **Tools** | XAMPP, Visual Studio / VS Code, MySQL Workbench |
| **Architecture** | 3-Tier MVC Structure |

---

## 🧩 System Modules

| Module | Description |
|---------|-------------|
| 🧍‍♂️ **User Management** | Handles user registration, authentication, and profiles |
| 🎢 **Ticket Booking** | Allows users to select packages, dates, and number of tickets |
| 💳 **Payment Module** | Processes online payments and generates receipts |
| 📅 **Booking Management** | Manages available dates, capacity, and cancellations |
| 📊 **Report Module** | Provides insights on visitor statistics and sales performance |

---

## 🧮 Database Design

| Table | Description |
|--------|-------------|
| `Users` | Stores customer and admin login credentials |
| `Bookings` | Records all ticket reservations and booking dates |
| `Tickets` | Contains ticket type, price, and attraction details |
| `Payments` | Stores transaction amounts and methods |
| `Reports` | Generates summaries for admin dashboards |

---

## 🧠 Benefits

- ⏱️ **Reduces queue time** through online booking  
- 💻 **Paperless and efficient** ticket management  
- 💳 **Secure online payment system** with real-time confirmation  
- 📊 **Centralized data tracking** for admin decision-making  
- 📈 **Improved visitor experience** through automation  

---

## 🚀 Installation & Setup

### Requirements
- **XAMPP** or **WAMP Server**
- **Web browser** (Chrome / Edge)
- **Code editor** (Visual Studio or VS Code)


##Screenshoot
<h2 align="center">🎢 Theme Park Booking System – Visual Showcase</h2>

<p align="center">
  <img src="https://github.com/user-attachments/assets/816d87f5-fa11-40bb-8f4e-b918468d23cb" width="70%">
  <img src="https://github.com/user-attachments/assets/b7eb9d8e-6863-4798-807a-bedb47955367" width="70%">
  <img src="https://github.com/user-attachments/assets/05b3e0bb-c8e8-4019-a38d-379bd63a337d" width="70%">
  <img src="https://github.com/user-attachments/assets/0bb5127e-b3bf-4495-9f43-fdaf05e87670" width="70%">
  <img src="https://github.com/user-attachments/assets/09e733c8-4dc2-4c6e-b988-fe52aaf22f19" width="70%">
  <img src="https://github.com/user-attachments/assets/91a56489-e839-4cd8-9db4-511e6b0b76f2" width="70%">
  <img src="https://github.com/user-attachments/assets/38ca4a10-fa98-459f-8d6f-240cd91f3941" width="70%">
  <img src="https://github.com/user-attachments/assets/bf429a53-316b-40bc-8e54-32a4283094e3" width="70%">
  <img src="https://github.com/user-attachments/assets/7b2caa77-70d3-4a67-a7a8-74921793f0f1" width="70%">
  <img src="https://github.com/user-attachments/assets/0266f244-aa8a-46e6-990d-b82be3c691b4" width="70%">
  <img src="https://github.com/user-attachments/assets/b9ae96d2-e831-4c03-b877-229b58f83160" width="70%">
  <img src="https://github.com/user-attachments/assets/b5089bd5-8128-4c14-876d-1550acf32682" width="70%">
</p>



### Steps
```bash
# Clone this repository
git clone https://github.com/yourusername/ThemeParkBookingSystem.git

# Move to server directory
C:\xampp\htdocs\ThemeParkBookingSystem

# Import the database
1. Open phpMyAdmin
2. Create a new database named `themepark_db`
3. Import `themepark_db.sql` from the project folder

# Run the system
http://localhost/ThemeParkBookingSystem
