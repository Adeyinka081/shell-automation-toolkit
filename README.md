# 🧰 Shell Automation Toolkit

A lightweight DevOps toolkit built with Bash to automate **backup, cleanup, and system health checks**.

---

## 🚀 Features

* 💾 Automated file backups with retention policy
* 🧹 System cleanup (temp files, logs, Docker)
* ❤️ Health monitoring (CPU, memory, disk usage)
* 📋 Centralized logging system
* ⏰ Cron-based automation

---

## 📁 Project Structure

```
shell-toolkit/
├── backup.sh
├── cleanup.sh
├── health_check.sh
├── config.sh
├── utils.sh
├── run_all.sh
├── logs/
└── README.md
```

---

## ⚙️ Setup

```bash
git clone https://github.com/YOUR_USERNAME/shell-toolkit.git
cd shell-toolkit
chmod +x *.sh
```

---

## ▶️ Usage

Run all tasks:

```bash
./run_all.sh
```

---

## ⏰ Automation (Cron)

```bash
crontab -e
```

Example:

```bash
0 2 * * * /path/to/shell-toolkit/run_all.sh
```

---

## 🧠 Why This Project

This project demonstrates:

* Linux & Bash scripting
* Automation of repetitive tasks
* System monitoring basics
* DevOps best practices

---

## 🔮 Future Improvements

* Slack/email alerts
* AWS S3 backup integration
* Docker containerization
* CI/CD pipeline

---

## 👨‍💻 Author

Adeyinka
