# 🖥️ System Health & Resource Monitor

A lightweight, interactive Linux shell script designed to monitor system health and resource usage. It provides real-time, color-coded reports on CPU, memory, disk space, network, and active processes.

## ✨ Features

- **Interactive Menu:** Easy-to-use command-line interface.
- **Resource Monitoring:** Real-time checks for CPU usage, Memory (RAM/Swap), Disk space, Network interfaces, Top processes, and Zombie processes.
- **Color-Coded Output:** Instantly see warnings (Yellow) and critical alerts (Red).
- **Logging:** Automatically saves health reports to `logs/health_YYYYMMDD.log` with timestamps.
- **CLI Automation:** Run one-shot reports via `--report` flag (perfect for cron jobs).
- **Configurable:** Easily adjust warning/critical thresholds in `config/thresholds.conf`.

## 🚀 How to Download and Run

### 1. Download the Project
Clone this repository using Git:
`git clone https://github.com/YOUR-USERNAME/system-health-monitor.git`
`cd system-health-monitor`

*(Alternatively, click the green "Code" button at the top of this page and select "Download ZIP").*

### 2. Make the Scripts Executable
Linux requires you to give permission for scripts to run. Run this command:
`chmod +x monitor.sh install.sh`

### 3. Run the Monitor
Start the interactive menu by running:
`./monitor.sh`

## 🛠️ Usage Options

### Interactive Mode
Simply run the script without any arguments to launch the menu:
`./monitor.sh`

### Automated Mode (CLI Flags)
You can bypass the menu and run specific commands:
- `./monitor.sh --report` : Runs a full health check and exits (great for cron).
- `./monitor.sh --version` : Shows version and author info.
- `./monitor.sh --help` : Shows the help menu.

### Automated Logging (Cron Job)
To run the monitor automatically every hour and save the output to a log file:
`./install.sh`

## 📂 Project Structure

- **monitor.sh** — Main entry point
- **install.sh** — Setup script for cron jobs
- **config/** — Configuration folder
  - **thresholds.conf** — Warning/Critical limits
- **lib/** — Library folder for modular scripts
  - **colors.sh** — Terminal color codes
  - **utils.sh** — Helper functions (logging, alerts)
  - **cpu.sh** — CPU check logic
  - **memory.sh** — Memory check logic
  - **disk.sh** — Disk check logic
  - **network.sh** — Network check logic
  - **processes.sh** — Process check logic
  - **system.sh** — System info logic
- **logs/** — Auto-generated logs folder

## ⚙️ Configuration
You can tweak the warning thresholds without touching the code. Open `config/thresholds.conf` to change limits:
- `CPU_WARN=70`
- `CPU_CRIT=90`
- `MEM_WARN=80`
- `DISK_WARN=85`

## 👤 Author
**Muhammad Usman Ghani**
- GitHub: (https://github.com/usman-max123)
- Email: mu2355382usman@gmail.com

## 📄 License
This project is licensed under the MIT License.
