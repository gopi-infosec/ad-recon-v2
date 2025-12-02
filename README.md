
# 🔍 AD-RECON

> **Advanced Reconnaissance Toolkit for Bug Bounty Hunters & Penetration Testers**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Bash](https://img.shields.io/badge/Bash-4.0+-brightgreen.svg)](https://www.gnu.org/software/bash/)
[![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20macOS-blue.svg)](#)
[![Status](https://img.shields.io/badge/Status-Active-success.svg)](#)

<img width="1100" height="576" alt="Screenshot From 2025-12-02 12-45-35" src="https://github.com/user-attachments/assets/cdf398bb-cf37-438d-8cee-e7aa5bc47cf2" />

---

## 📋 Table of Contents

- [🎯 Overview](#-overview)
- [✨ Features](#-features)
- [⚡ Quick Start](#-quick-start)
- [📦 Installation](#-installation)
- [🚀 Usage](#-usage)
- [🛠️ Configuration](#️-configuration)
- [📚 Tools Included](#-tools-included)
- [🔧 Requirements](#-requirements)
- [📝 License](#-license)
- [👤 Author](#-author)

---

## Overview:

**AD-RECON** is a comprehensive reconnaissance toolkit designed to streamline the information gathering phase of security assessments. Whether you're conducting a bug bounty hunt, penetration test, or security research, AD-RECON automates multiple reconnaissance techniques in one powerful tool.

With 14+ built-in reconnaissance modules and automated dependency installation, AD-RECON helps you:
- 🔎 Discover target infrastructure
- 📊 Gather comprehensive intelligence
- 🛡️ Identify security misconfigurations
- ⚙️ Detect web application firewalls
- 🔐 Analyze SSL/TLS certificates

---

## ✨ Features

### Core Reconnaissance

| Feature | Module | Description |
|---------|--------|-------------|
| 🌐 **IP Lookup** | `[1]` | Resolve domain names to IP addresses using DNS |
| 📡 **Ping** | `[2]` | Check target host availability and latency |
| 🏢 **Whois** | `[3]` | Extract domain registration and ownership details |
| 🗺️ **GeoIP** | `[4]` | Determine geographic location of target IP |
| 🛣️ **Traceroute** | `[5]` | Map network path to target |
| 🔎 **DNS Lookup** | `[6]` | Query A, AAAA, MX, NS, TXT, SOA, CNAME records |
| 🔌 **Nmap** | `[7]` | Comprehensive port scanning & service detection |

### Web Intelligence

| Feature | Module | Description |
|---------|--------|-------------|
| 🎯 **Subdomain Enum** | `[8]` | Discover subdomains using ProjectDiscovery's subfinder |
| 📂 **Directory Bruteforce** | `[9]` | Enumerate web directories with gobuster |
| 📋 **HTTP Headers** | `[10]` | Analyze HTTP response headers for technologies |
| 🔬 **HTTP Fingerprint** | `[11]` | Identify web technologies & frameworks |
| 🛡️ **WAF Detection** | `[12]` | Detect and identify WAF/IDS solutions |
| 🔐 **SSL/TLS Analysis** | `[13]` | Extract and verify SSL certificates |

### Advanced Features

| Feature | Module | Description |
|---------|--------|-------------|
| 📊 **Batch Mode** | `[14]` | Run all reconnaissance modules automatically |
| 📁 **Report Generation** | Auto | Save all findings to structured reports |
| 🎨 **Colored Output** | Default | Beautiful, easy-to-read terminal output |
| ⚙️ **Environment Config** | Optional | Customize behavior with environment variables |

---

## ⚡ Quick Start

```bash
# Clone the repository
git clone https://github.com/gopi-infosec/ad-recon-v2.git
cd ad-recon-v2

# Make installer executable & run
chmod +x install.sh
./install.sh

# Run the tool
./ad-recon.sh
```

That's it! The installer handles all dependencies automatically. ✨

---

## 📦 Installation

### Automatic Installation (Recommended)

The `install.sh` script automatically detects your system and installs all required dependencies:

```bash
chmod +x install.sh
./install.sh
```

**Supports:**
- ✅ Ubuntu / Debian
- ✅ macOS (Homebrew)

### Manual Installation

If you prefer manual installation:

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install -y dnsutils nmap openssl whois traceroute curl
sudo apt install -y wafw00f whatweb gobuster

# Install Go (if not present)
sudo apt install golang-go

# Install subfinder
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest

# Add Go bin to PATH
export PATH="$HOME/go/bin:$PATH"
```

---

## 🚀 Usage

### Interactive Menu

Simply run the tool and follow the menu:

```bash
./ad-recon.sh
```

```
[~] Available Actions to perform are:

[1] IPlookup           [6] DNSlookup         [11] http fingerprint
[2] Ping               [7] Nmap              [12] WAF Detection
[3] Whois              [8] Subdomains        [13] SSL/TLS cert info
[4] GeoIP              [9] Gobuster          [14] All of the Above
[5] Traceroute         [10] http header      [Q] Exit

[#] Enter your choice:
```

### Examples

#### 1️⃣ Perform IP Lookup
```bash
./ad-recon.sh
# Select: 1
# Enter hostname: example.com
```

#### 2️⃣ Run Nmap Scan
```bash
./ad-recon.sh
# Select: 7
# Enter hostname: example.com
```

#### 3️⃣ Enumerate Subdomains
```bash
./ad-recon.sh
# Select: 8
# Enter hostname: example.com
# Results saved to: ./reports/sub_domains.txt
```

#### 4️⃣ Run All Reconnaissance
```bash
./ad-recon.sh
# Select: 14
# Enter hostname: example.com
# Complete report saved to: ./reports/output_report.txt
```

---

## ⚙️ Tools Included

AD-RECON integrates with industry-standard reconnaissance tools:

| Tool | Purpose | Package |
|------|---------|---------|
| **nslookup** | DNS resolution | dnsutils |
| **dig** | Advanced DNS queries | dnsutils |
| **ping** | Host availability | iputils-ping |
| **whois** | WHOIS lookups | whois |
| **traceroute** | Network path tracing | traceroute |
| **curl** | HTTP requests & APIs | curl |
| **nmap** | Port scanning & service detection | nmap |
| **wafw00f** | WAF detection | wafw00f |
| **whatweb** | Web technology fingerprinting | whatweb |
| **gobuster** | Directory & subdomain enumeration | gobuster |
| **subfinder** | Subdomain discovery | go package |
| **openssl** | SSL/TLS certificate inspection | openssl |

---

## 🔧 Requirements

### Minimum Requirements
- **OS:** Linux or macOS
- **Shell:** Bash 4.0+
- **Internet:** Active connection

### Package Managers (one required)
- `apt` (Ubuntu/Debian)
- `yum` (Fedora/CentOS)
- `pacman` (Arch Linux)
- `brew` (macOS)
### Supported Systems
```
✅ Ubuntu 18.04+
✅ Debian 10+
✅ CentOS 7+
✅ Fedora 30+
✅ Arch Linux
✅ macOS 10.14+
```

---

## 📋 Output Examples

### Geo IP Lookup

<img width="1018" height="533" alt="Screenshot From 2025-12-02 12-53-49" src="https://github.com/user-attachments/assets/d56dcdc5-00f3-4367-a28a-9dc73a1e67e9" />

### WAF Detection

<img width="1199" height="549" alt="Screenshot From 2025-12-02 13-01-03" src="https://github.com/user-attachments/assets/be4e7904-2c16-4d30-98c8-2aa9fdc73e76" />

---

## 🎓 Use Cases

- 🐛 **Bug Bounty Hunting** - Quick reconnaissance before vulnerability assessment
- 🔐 **Penetration Testing** - Initial information gathering phase
- 🔍 **Security Research** - Infrastructure analysis and threat intelligence
- 📊 **Compliance Testing** - Domain and infrastructure auditing
- 🛡️ **Asset Discovery** - Identify all organization assets

---

## 📂 Directory Structure

```
ad-recon-v2/
├── ad-recon.sh          # Main reconnaissance tool
├── install.sh           # Automated installer
├── README.md            # Documentation
├── LICENSE              # MIT License
└── reports/             # Output directory (auto-created)
    ├── sub_domains.txt
    ├── gobuster_output.txt
    └── output_report.txt
```

---

## ⚠️ Disclaimer

**IMPORTANT:** This tool is designed for **authorized security testing and educational purposes only**.

- ⚖️ Unauthorized access to computer networks is **illegal**
- 📜 Always obtain **explicit written permission** before conducting security assessments
- 🔒 Users are responsible for complying with all applicable laws and regulations
- 📋 Respect terms of service of target systems


---

## 📝 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2025 AD-RECON Contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software...
```

---

### Getting Help

- 📖 Check the [documentation](#-usage)
- 🐛 Open an [issue](https://github.com/yourusername/ad-recon/issues)
- 💬 Start a [discussion](https://github.com/yourusername/ad-recon/discussions)

---

## 📊 Statistics

- ⏱️ **14+** reconnaissance modules
- 🔧 **12+** integrated tools
- 🌍 **5+** operating systems supported
- 📈 **Auto-detection** for dependencies
- ⚡ **Fast** & lightweight

---

## 👤 Author

**GOPI . S**  (bughunter.gopi@gmail.com)



