#!/bin/bash

# GitHub Project Upload Automation Script
# This script creates project structure, documentation, and uploads to GitHub

echo "=== GitHub Project Upload Script ==="
echo ""

# Get GitHub credentials
read -p "Enter your GitHub username: " GITHUB_USER
read -p "Enter repository name (default: network-reconnaissance-project): " REPO_NAME
REPO_NAME=${REPO_NAME:-network-reconnaissance-project}

read -sp "Enter your GitHub Personal Access Token (or password): " GITHUB_TOKEN
echo ""

# Create project structure
echo ""
echo "Creating project structure..."
mkdir -p results
mkdir -p screenshots

# Create README.md
echo "Creating README.md..."
cat > README.md << 'EOF'
# Network Reconnaissance Mini Project

## Overview
My first network scanning project to learn about network enumeration and security assessment.

## Objective
Perform reconnaissance on a local network to identify active devices, open ports, and potential security issues.

## Tools Used
- *scanner.py* - Custom Python port scanner
- *curl* - HTTP banner grabbing and service enumeration
- *Target Network*: 192.168.1.0/24

## Methodology
1. Automated network scanning using Python script
2. Manual service enumeration using curl
3. Vulnerability identification

## Scan Results
- *Total IPs Scanned*: 254 (192.168.1.1-254)
- *Ports Checked*: 80 (HTTP), 443 (HTTPS)
- *Scanning Tool*: Custom Python scanner with socket library

## Key Findings

### Primary Target: Router (192.168.1.1)
- *Web Server*: Boa/0.94.13 (embedded web server)
- *Login Interface*: /cgi-bin/login.asp
- *Open Ports*: 80 (HTTP), 443 (HTTPS)

### Security Issues Discovered
1. *Weak SSL Certificate*: EE certificate key too weak
   - Modern security standards require RSA 2048-bit minimum
   - Current certificate uses outdated encryption
2. *Outdated Software*: Boa 0.94.13 may have known vulnerabilities
3. *Multiple web interfaces exposed* on local network

## Technical Details

### curl Banner Grabbing Results

HTTP/1.0 302 Moved Temporarily
Server: Boa/0.94.13
Location: /cgi-bin/login.asp
X-Frame-Options: SAMEORIGIN
Content-Type: text/html; charset=ISO-8859-1

SSL Error: (60) SSL certificate problem: EE certificate key too weak


## Security Recommendations
1. *Update router firmware* to latest version
2. *Regenerate SSL certificates* with stronger encryption (RSA 2048-bit or higher)
3. *Review exposed services* and disable unnecessary web interfaces
4. *Check for Boa web server vulnerabilities* in CVE databases
5. *Implement network segmentation* if multiple devices have web interfaces

## Skills Demonstrated
✅ Network enumeration  
✅ Automated port scanning with Python  
✅ Service fingerprinting  
✅ HTTP banner grabbing  
✅ Security vulnerability detection  
✅ Technical documentation  
✅ Command-line tool proficiency  

## Learning Outcomes
- Understanding of TCP/IP networking fundamentals
- Experience with Python socket programming
- Knowledge of common network services (HTTP/HTTPS)
- Security assessment methodology
- Vulnerability identification and reporting

## Tools & Environment
- *OS*: Linux (WSL - Windows Subsystem for Linux)
- *Python*: Python 3 with virtual environment
- *Libraries*: socket, mdurl, pygments, markdown-it-py
- *Additional Tools*: curl, nano

## Project Structure

network-reconnaissance-project/
├── scanner.py              # Main port scanning script
├── README.md              # Project documentation
├── results/               # Scan output files
└── screenshots/           # Terminal screenshots


## Disclaimer
⚠ *Important*: This project was conducted on my own home network for educational purposes only. 

*Always ensure you have proper authorization before scanning any network.* Unauthorized network scanning may be illegal in your jurisdiction.

## Future Improvements
- Add service version detection
- Implement multi-threading for faster scanning
- Add output formatting (JSON, CSV)
- Include vulnerability database lookup
- Add OS fingerprinting capabilities

## Author
*Zaid Khan*  
Date: September 30, 2025  
Project Type: Educational Network Security Assessment

## References
- Nmap Documentation
- OWASP Testing Guide
- Python Socket Programming Documentation
- CVE Database for vulnerability research

---

This is a learning project demonstrating fundamental network reconnaissance techniques.
EOF

# Create .gitignore
echo "Creating .gitignore..."
cat > .gitignore << 'EOF'
# Python
_pycache_/
*.py[cod]
*$py.class
*.so
.Python
env/
venv/
.venv/
ENV/

# Virtual Environment
.env
.venv

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Project specific
*.log
results/*.txt
!results/.gitkeep
EOF

# Create placeholder for results directory
touch results/.gitkeep
touch screenshots/.gitkeep

# Create a sample scan results file
echo "Creating sample results file..."
cat > results/scan_summary.md << 'EOF'
# Scan Results Summary

## Scan Parameters
- Date: September 30, 2025
- Network: 192.168.1.0/24
- Total IPs: 254
- Ports Scanned: 80, 443

## Active Hosts Found
Multiple active hosts detected with web services running.

## Notable Findings
- Router at 192.168.1.1 with Boa web server
- Weak SSL certificate detected
- Multiple devices with open HTTP/HTTPS ports

See README.md for detailed analysis.
EOF

# Initialize git repository
echo ""
echo "Initializing Git repository..."
git init

# Add all files
echo "Adding files to Git..."
git add .

# Commit
echo "Creating initial commit..."
git commit -m "Initial commit: Network reconnaissance mini project

- Added scanner.py (port scanning tool)
- Added comprehensive README with findings
- Documented security vulnerabilities
- Included scan results and methodology"

# Create repository on GitHub (using GitHub API)
echo ""
echo "Creating repository on GitHub..."
curl -H "Authorization: token $GITHUB_TOKEN" \
     -H "Accept: application/vnd.github.v3+json" \
     https://api.github.com/user/repos \
     -d "{\"name\":\"$REPO_NAME\",\"description\":\"My first network scanning mini project - automated host discovery and service enumeration\",\"private\":false}"

# Add remote and push
echo ""
echo "Pushing to GitHub..."
git branch -M main
git remote add origin "https://${GITHUB_USER}:${GITHUB_TOKEN}@github.com/${GITHUB_USER}/${REPO_NAME}.git"
git push -u origin main

echo ""
echo "=== SUCCESS! ==="
echo ""
echo "Your project has been uploaded to:"
echo "https://github.com/${GITHUB_USER}/${REPO_NAME}"
echo ""
echo "Next steps:"
echo "1. Visit your repository on GitHub"
echo "2. Add any screenshots to the screenshots/ folder"
echo "3. Update results/ with actual scan output"
echo "4. Commit and push updates: git add . && git commit -m 'Added results' && git push"
echo ""
