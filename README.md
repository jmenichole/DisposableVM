# DisposableVM

🔒 **Your Disposable Bug Bounty Security Lab**

A comprehensive learning platform and VM setup for bug bounty hunters and security researchers. Access the interactive tutorial online or set up a local testing environment with pre-configured security tools.

## 🌐 Live Tutorial

**Visit the interactive tutorial:** [https://jmenichole.github.io/DisposableVM/](https://jmenichole.github.io/DisposableVM/)

Learn bug bounty hunting fundamentals, common vulnerability types, ethical hacking practices, and get started with practical testing prompts - all through an interactive, step-by-step tutorial.

## 💻 Local VM Setup

Want to practice locally with a fully-equipped security testing environment? Follow these steps:

### Prerequisites

- [Vagrant](https://www.vagrantup.com/downloads) (2.0+)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads) (6.0+)
- At least 4GB free RAM
- 20GB free disk space

### Quick Start

```bash
# Clone the repository
git clone https://github.com/jmenichole/DisposableVM.git
cd DisposableVM

# Start the VM (first run will take 10-15 minutes)
vagrant up

# Access the tutorial
# Open your browser to: http://localhost:8080

# SSH into the VM
vagrant ssh
```

### Pre-installed Security Tools

The VM comes with:

- 🔍 **OWASP ZAP** - Web application security scanner
- 🐋 **Docker & Docker Compose** - Containerized testing environments
- 🐍 **Python 3** - With security libraries (requests, beautifulsoup4, pwntools, scapy)
- 📦 **Node.js** - JavaScript runtime
- 🗺️ **Nmap** - Network scanning and discovery
- 💉 **SQLMap** - Automated SQL injection tool
- 🔧 **Nikto** - Web server scanner
- 🌐 **Dirb** - Web content scanner
- 🔐 **Hydra** - Password cracking tool
- 🔑 **John the Ripper** - Password cracking
- ⚡ **Hashcat** - Advanced password recovery

### Throwaway User

For safe testing, a throwaway user account is pre-configured:

- **Username:** `bugbounty`
- **Password:** `disposable123`

⚠️ **Never use these credentials in production!**

### Helper Scripts

The VM includes convenient helper scripts:

```bash
# Create a VM snapshot (run from host)
./scripts/snapshot.sh my-baseline

# Restore from a snapshot (run from host)
./scripts/repro.sh my-baseline

# Destroy the VM (run from host)
./scripts/destroy.sh
```

### Workflow Example

```bash
# 1. Start the VM
vagrant up

# 2. Create a baseline snapshot
./scripts/snapshot.sh baseline

# 3. SSH into the VM
vagrant ssh

# 4. Do your testing...
# Run scans, test vulnerabilities, etc.

# 5. When done, restore to baseline
exit
./scripts/repro.sh baseline
```

## 🎯 What You'll Learn

The interactive tutorial covers:

1. **Bug Bounty Fundamentals** - What is bug bounty hunting and why it matters
2. **Reconnaissance Techniques** - Information gathering and target analysis
3. **Common Vulnerabilities** - XSS, SQL Injection, CSRF, IDOR, SSRF, and more
4. **Tool Usage** - How to use OWASP ZAP, nmap, sqlmap, and other tools
5. **Best Practices & Ethics** - Responsible disclosure and ethical hacking
6. **Workflow Setup** - Systematic approach to bug hunting
7. **Starting Prompts** - Practical first steps to begin testing

## 🚀 Getting Started (Quick)

**For Learning Only (No VM Required):**
- Visit [https://jmenichole.github.io/DisposableVM/](https://jmenichole.github.io/DisposableVM/)
- Click "Start Tutorial"
- Follow the interactive guide

**For Hands-On Practice:**
- Clone this repository
- Run `vagrant up`
- Access the tutorial at http://localhost:8080
- Start testing in a safe, isolated environment

## 📋 Practice Targets

Once you've completed the tutorial, try these legal practice targets:

- **OWASP Juice Shop** - Run locally with Docker:
  ```bash
  docker run -d -p 3000:3000 bkimminich/juice-shop
  ```
- **HackTheBox** - [https://www.hackthebox.com](https://www.hackthebox.com)
- **TryHackMe** - [https://tryhackme.com](https://tryhackme.com)
- **Bug Bounty Platforms:**
  - HackerOne - [https://hackerone.com](https://hackerone.com)
  - Bugcrowd - [https://bugcrowd.com](https://bugcrowd.com)
  - Intigriti - [https://intigriti.com](https://intigriti.com)

## ⚠️ Legal & Ethical Notice

**IMPORTANT:** This tool is for educational purposes and authorized testing only.

- ✅ Only test systems you own or have explicit permission to test
- ✅ Follow bug bounty program rules and scope
- ✅ Practice responsible disclosure
- ❌ Never access or exfiltrate real user data
- ❌ Never perform destructive testing (DoS, data deletion)
- ❌ Unauthorized hacking is illegal

## 🛠️ Troubleshooting

**VM won't start:**
- Ensure VirtualBox and Vagrant are installed correctly
- Check you have enough RAM (4GB minimum)
- Try: `vagrant destroy && vagrant up`

**Port conflicts:**
- Edit the Vagrantfile to change port mappings
- Default ports: 8080 (web), 8090 (ZAP)

**Tutorial not loading:**
- Check if port 8080 is available
- Try accessing: http://127.0.0.1:8080

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs or issues
- Suggest new tools or features
- Improve documentation
- Add tutorial content

## 📄 License

This project is provided as-is for educational purposes. Use responsibly and ethically.

## 🙏 Acknowledgments

- OWASP for ZAP and security resources
- Bug bounty platforms for fostering security research
- The security community for shared knowledge

---

**Happy Hunting! Stay Ethical! 🎯🔒**