# 🅿️ Smart Parking Management System

A Flask + MySQL parking management system with customer booking and admin panel.

---

## 📁 Project Structure

```
parking_project/
│
├── app.py                    ← Flask app entry point
├── db.py                     ← Database connection
├── requirements.txt          ← Python dependencies
├── parking_system.sql        ← Database setup SQL
│
├── modules/
│   ├── __init__.py           ← Makes modules a package
│   ├── auth.py               ← Register, Login, Logout routes
│   ├── customer.py           ← Customer dashboard, book, exit routes
│   ├── admin.py              ← Admin dashboard, slots, reports routes
│   └── calculations.py       ← Billing calculation logic
│
├── templates/
│   ├── index.html            ← Home page
│   ├── register.html         ← Customer registration
│   ├── login.html            ← Customer login
│   ├── admin_login.html      ← Admin login
│   ├── customer_dashboard.html ← Customer dashboard + booking
│   ├── admin_dashboard.html  ← Admin panel (slots + records + customers)
│   └── reports.html          ← Reports with search
│
└── static/
    ├── style.css             ← All styles
    └── script.js             ← Form validation + JS
```

---

## ⚙️ Setup Steps

### Step 1 — Install Python dependencies
```bash
pip install -r requirements.txt
```

### Step 2 — Set up MySQL database
Open MySQL and run:
```bash
mysql -u root -p < parking_system.sql
```
Or paste the contents of `parking_system.sql` into MySQL Workbench / phpMyAdmin.

### Step 3 — Configure database password
Open `db.py` and set your MySQL password:
```python
password = ""   # ← put your password here if you have one
```

### Step 4 — Run the app
```bash
python app.py
```

### Step 5 — Open in browser
```
http://127.0.0.1:5000
```

---

## 🔑 Default Admin Login
- **Username:** admin
- **Password:** admin123

---

## 💡 Features
- Customer register & login (passwords hashed with werkzeug)
- View available parking slots
- Book a slot with vehicle number
- Auto billing on exit (₹10/hour)
- Admin dashboard with live stats
- Add / delete parking slots
- View all parking records
- Reports page with search by vehicle number or customer name
- Flash messages for success/error feedback
- Responsive design
