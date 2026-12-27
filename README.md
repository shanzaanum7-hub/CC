# Automated FJWU Tech Fest Website on AWS (IaC & CM)

## 📌 Architectural Decisions (Open-Ended Justifications)
1. **Network Design:** Custom VPC (`10.0.0.0/16`) with 2 Public Subnets across 2 Availability Zones (`ap-southeast-2a` and `ap-southeast-2b`) for High Availability and Fault Tolerance.
2. **Web Server Choice:** Nginx installed via Ansible due to its lightweight performance and efficient handling of high concurrent web requests.
3. **Load Balancing:** AWS Application Load Balancer (ALB) configured to distribute student traffic dynamically between EC2 instances.
4. **Security & Cost Optimization:** State stored remotely in S3. SSH is restricted and `.gitignore` prevents private keys (`*.pem`) or state files from being pushed. Free-tier eligible `t3.micro` instances used.
5. **Extra Feature:** GitHub Actions CI workflow to automatically validate Terraform formatting and Ansible playbook syntax on code push.
