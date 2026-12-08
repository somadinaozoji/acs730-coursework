# ACS730 Lab 2 – Web Server Deployment

## Overview
This lab deploys a simple web application on an Amazon Linux 2023 EC2 instance. The application runs as a dedicated, non-root Linux service account and is managed by systemd.

## AWS Resources
- Region: us-east-1
- EC2 instance: acs730-lab2-web
- Instance type: t3.micro
- Security group: acs730-lab2-web-sg

## Application Files
- `app/index.html` – Web application homepage.
- `scripts/deploy-web.sh` – Deployment script.
- `acs730-web.service` – systemd service configuration.
- `evidence/` – Lab verification evidence.

## Deployment Procedure
1. Created a security group allowing SSH access from the AWS workstation and HTTP access on port 80.
2. Created a custom SSH key pair and launched an Amazon Linux 2023 EC2 instance.
3. Created the `acs730admin` administrative account.
4. Created the dedicated system account `acs730web` to run the application without root privileges.
5. Transferred the application files to the EC2 instance.
6. Executed the deployment script to install the homepage under `/opt/acs730-web`.
7. Installed the systemd service, reloaded systemd, enabled the service, and started it.

## Service Management
- `systemctl start acs730-web` starts the service immediately.
- `systemctl enable acs730-web` configures the service to start automatically during system boot.
- `systemctl status acs730-web` checks the service status.

Starting and enabling are separate operations: starting runs the service now, while enabling configures automatic startup after reboot.

## Security Configuration
- SSH (TCP port 22) is restricted to the AWS workstation public IP address.
- HTTP (TCP port 80) is publicly accessible so the web application can be viewed in a browser.
- The application runs as the dedicated non-root `acs730web` account.
- The service uses systemd security restrictions, including `NoNewPrivileges` and `PrivateTmp`.

## Testing and Experiments
1. Tested the application locally using `curl http://localhost` and confirmed an HTTP 200 response.
2. Opened the public EC2 address in a browser and confirmed that the homepage loaded.
3. Rebooted the EC2 instance and confirmed that the service automatically restarted.
4. Tested HTTP again after reboot and confirmed the application remained accessible.

## Evidence
The `evidence/` directory contains:
- `http-after-reboot.txt` – HTTP response captured after reboot.
- `service-after-reboot.txt` – systemd service status captured after reboot.
- `security-group-rules.json` – security group configuration.

## Conclusion
The web application was successfully deployed on Amazon Linux 2023, configured to run under a dedicated non-root service account, and verified to persist after an EC2 reboot.
