# 🖥️ System Health & Resource Monitor

A lightweight, interactive Linux shell script designed to monitor system health and resource usage. It provides real-time, color-coded reports on CPU, memory, disk space, network, and active processes.

## ✨ Features

- **Interactive Menu:** Easy-to-use command-line interface.
- **Resource Monitoring:** Real-time checks for:
  - CPU usage and load average
  - Memory (RAM) and swap usage
  - Disk space and inodes
  - Network interfaces and open ports
  - Top resource-consuming processes
- **Color-Coded Output:** Instantly see warnings (Yellow) and critical alerts (Red).
- **Logging:** Automatically saves health reports to `logs/health_YYYYMMDD.log`.
- **CLI Automation:** Run one-shot reports via `--report` flag (perfect for cron jobs).
- **Configurable:** Easily adjust warning/critical thresholds in `config/thresholds.conf`.

## 🚀 Installation & Setup

1. **Clone the repository** (or download the folder):
   ```bash
   git clone https://github.com/usman-max123/system-health-monitor.git
   cd system-health-monitor


## 👤 Author

**Muhammad Usman Ghani**
- GitHub: [usman-max123](https://github.com/usman-max123)
- Email: mu2355382usman@gmail.com

## 📄 License

This project is licensed under the MIT License.
