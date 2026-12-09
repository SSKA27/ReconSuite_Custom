## ReconSuite – Network Reconnaissance Toolkit

ReconSuite is a lightweight, Bash-based network reconnaissance toolkit designed to simplify basic network and web reconnaissance tasks through a simple, interactive terminal interface.

It combines common tools like curl, ping, and nmap into one menu-driven script.

## Features
Directory Checker: Checks common website paths such as admin, login, images, and robots.txt and displays their HTTP status codes.
Auto Ping: Sends four ICMP ping requests to a specified IP address or domain to check network connectivity.
Nmap Scanner: Provides three scanning options:
Fast Scan (-F)
Service Version Detection (-sV)
OS Detection (-O)
Run All: Runs all three reconnaissance tools sequentially.
Colored Terminal Interface: Provides colored messages and a simple ASCII banner.
Basic Input Validation: Checks target strings before running network commands.
## Technologies Used
Tool	Purpose
Bash	Main scripting language
cURL	HTTP requests and status checking
Ping	Network connectivity testing
Nmap	Network scanning and service detection
## Requirements
Linux operating system
Bash
cURL
Ping
Nmap
## Installation

1. Clone the repository

bash
git clone https://github.com/SSKA27/ReconSuite_Custom


2. Navigate to the project directory

bash
cd ReconSuite


3. Give execution permission

bash
chmod +x reconsuite.sh


4. Run the toolkit

bash
./reconsuite.sh

## Usage

After launching ReconSuite, an interactive menu appears:

text
╔══════════════════════════╗
║      RECON SUITE         ║
║    Network Toolkit       ║
╚══════════════════════════╝

1. Directory Checker
2. Auto Ping
3. Nmap Scanner
4. Run All
5. Exit


Choose an option by entering its corresponding number.

1. Directory Checker

Checks common website paths and displays their HTTP response codes.

2. Auto Ping

Tests connectivity to an IP address or domain using four ping requests.

3. Nmap Scanner

Allows users to select a basic Nmap scan type.

4. Run All

Runs the available reconnaissance functions sequentially.

📂 Project Structure
text
ReconSuite/
├── reconsuite.sh
└── README.md

📸 Screenshot

Add a screenshot of the ReconSuite terminal interface here.

⚠️ Disclaimer

ReconSuite is intended for educational purposes, authorized security testing, and network administration.
Only scan websites, servers, and networks that you own or have explicit permission to test.
The tool performs basic input validation, which does not guarantee that a target is safe or authorized.
The developer is not responsible for misuse or unauthorized activity.

👨‍💻 Author

GitHub: https://github.com/SSKA27

⭐ Support

If you find this project useful, consider giving the repository a star!
