# System Health Predictor (Shell Script + SAR)

This project is a **Shell Script** that uses the `sar` (System Activity Report) command to monitor system performance and tries to **predict potential future system issues** based on trends in CPU, Memory, Disk, and Network usage.  

## Features
- Monitors:
  - CPU utilization
  - Memory usage
  - Disk activity
  - Network stats
- Saves the data into log files for further analysis
- Prints **predicted issues + suggestions** (based on current trend)

## 🛠️ Requirements
- Linux (Ubuntu/Debian/CentOS, etc.)
- [`sysstat`](https://github.com/sysstat/sysstat) package (for `sar`)
- Bash Shell

Install sysstat:
```bash
sudo apt-get update
sudo apt-get install sysstat -y

Usage

Make the script executable:

chmod +x time-machine.sh


Run the script:

./time-machine.sh --past <time>
./time-machine.sh --future <time>


Output:

Shows live system monitoring (CPU, RAM, Disk, Network)

Predicts possible issues like:

CPU overload

Low memory

Disk bottleneck

High network load


