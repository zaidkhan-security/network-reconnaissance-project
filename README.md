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
