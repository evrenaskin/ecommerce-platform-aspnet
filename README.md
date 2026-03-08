<h1 align="center">E-Commerce Platform</h1>

<p align="center">
  <strong>A comprehensive, secure, and user-friendly online marketplace.</strong>
</p>

---

This project is a web-based e-commerce platform developed using ASP.NET Web Forms. Designed for seamless online trading, it caters to individual sellers and buyers by providing a structured, secure, and visually appealing environment.

The platform streamlines the process of evaluating, listing, and purchasing items, ultimately promoting an efficient digital economy.

## 📸 Platform Previews

Here are some glimpses into the platform:

### Home Page (Ad Listings)
*The main hub where approved products are displayed to users.*
![Home Page](screenshots/Home.png)

### User Registration
*Secure and intuitive account creation process.*
![Registration](screenshots/Register.png)

### Post an Advertisement
*A detailed form allowing users to upload item photos, set pricing, and write descriptions.*
![Post Ad](screenshots/PostAd.png)

### Admin Approval Dashboard
*A dedicated interface for administrators to monitor, approve, or reject user-submitted ads.*
![Admin Dashboard](screenshots/AdminApprove.png)

---

## 🌟 Key Features

### For Guest Users:
- **Open Browsing:** View all active, admin-approved product listings without needing an account.
- **Direct Communication:** Seamlessly send support or feedback messages to administrators via the built-in Contact module.

### For Registered Users:
- **Secure Authentication:** Hassle-free login and registration processes with SHA-256 password hashing.
- **Effortless Selling:** Post extensive product advertisements complete with high-quality photo uploads.
- **Smart Data Handling:** Form fields auto-populate user details (like Name and Phone Number) directly from the database for faster submission.

### For Administrators:
- **Content Moderation:** Review incoming ad submissions and safely approve or delete them to maintain platform quality.
- **Inbox Management:** View, organize, and respond to incoming user feedback/support messages.

---

## 🛠️ Technology Stack

This platform leverages robust backend architectures and responsive frontend frameworks:

- **Framework:** ASP.NET (Web Forms)
- **Programming Languages:** C#, HTML5, CSS3
- **Database Architecture:** Microsoft SQL Server (ADO.NET)
- **Frontend Libraries:** Bootstrap 5, jQuery
- **IDE:** Visual Studio 2022

---

## ⚙️ Getting Started & Installation

To run this project locally on your machine for development or testing, follow these steps:

### Prerequisites:
- Visual Studio 2022 (or newer).
- Microsoft SQL Server Management Studio (SSMS).

### Setup Instructions:

1. **Clone the Repository:**
   ```bash
   git clone https://github.com/evrenaskin/ecommerce-platform-aspnet.git
   ```

2. **Database Configuration:**
   - Open **Microsoft SQL Server Management Studio (SSMS)**.
   - Execute the included `sahidencom.sql` script located in the root directory. This will automatically set up the database alongside essential tables (`Users`, `Products`, `Categories`, `Contact`).
   - Navigate to `Sahidencom/Classes/SqlConnectionClass.cs` and update the SQL Server connection string to match your local desktop's server instance (e.g., change `Data Source=EVREN` to your actual server path).

3. **Launch the Application:**
   - Open the solution file via Visual Studio.
   - Press **Start** (or `F5`) to build dependencies and launch the platform in your browser.

---

## 👨💻 Developer
- **Evren Aşkın**
