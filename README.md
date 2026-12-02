# SpeedTracker

**A free internet speed monitoring solution for Raspberry Pi.**

SpeedTracker provides an easy way to monitor your internet connection using a web dashboard powered by Speedtest Tracker.

## Features

- Automatic internet speed tests every 15 minutes
- Web-based dashboard
- Download and upload speed monitoring
- Ping monitoring
- Historical test results
- Docker-based installation
- Automatic container restart
- Simple command-line management
- Persistent data storage
- Easy updates

## Requirements

- Raspberry Pi 4 or Raspberry Pi 5
- Raspberry Pi OS / Debian-based Linux
- Docker Engine
- Docker Compose
- Internet connection

## Installation

Install SpeedTracker with one command:

```bash
curl -fsSL https://raw.githubusercontent.com/Sylt1996/speedtracker/main/install.sh | sudo bash
```

The installer checks Docker, downloads the management command and starts the application.

**Note:** Docker and Docker Compose must already be installed.

## Dashboard

After installation, open:

```text
http://YOUR-RASPBERRY-PI-IP:8088
```

## Commands

| Command | Description |
|---|---|
| `sudo speedtracker install` | Install application |
| `sudo speedtracker start` | Start application |
| `sudo speedtracker stop` | Stop application |
| `sudo speedtracker restart` | Restart application |
| `sudo speedtracker status` | Show status |
| `sudo speedtracker update` | Update application |
| `sudo speedtracker logs` | View logs |
| `sudo speedtracker uninstall` | Uninstall application |

## Data storage

Configuration and measurement data are stored locally:

```text
/opt/speedtracker/config
```

The data directory is preserved when uninstalling the application.

Back up this directory regularly.

## Technology

SpeedTracker uses:

- Docker
- LinuxServer.io Speedtest Tracker
- SQLite
- Bash

The underlying Speedtest Tracker application is developed by LinuxServer.io. This repository provides the Raspberry Pi installation and management scripts.

## License

This project's original scripts are licensed under the MIT License.

See [LICENSE](LICENSE) for details.

## Project

GitHub: https://github.com/Sylt1996/speedtracker

**Created by Sylt1996**

Free and open source software.
