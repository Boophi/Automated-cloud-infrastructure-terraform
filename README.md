# Automated Cloud Infrastructure Deployment Using Terraform

## Overview
The project demonstrates how to automate **AWS cloud infrastructure provisioning** using **Terraform**.
Instead of manually creating cloud resources through the AWS Console, here Terraform is used to define and deploy the infrastructure.



## **Technologies Used**

- Amazon Web Services (AWS)
- Terraform
- Amazon EC2
- Amazon VPC
- Linux (Amazon Linux 2023)
- Apache HTTP Server
- Git and GitHub



## AWS Infrastructure Created

The project provisions the following resources:

- **VPC**: Creates an isolated virtual network.
- **Public Subnet**: Hosts resources that require public connectivity.
- **Internet Gateway**: Enables internet connectivity for the VPC.
- **Route Table**: Routes internet-bound traffic through the Internet Gateway.
- **Security Group**: Controls inbound and outbound traffic.
- **EC2 Instance**: Deploys an Amazon Linux 2023 virtual server.



## **Project Implementation**

- Configured AWS CLI and Terraform.
- Created AWS infrastructure using Terraform configuration files.
- Provisioned a VPC, public subnet, Internet Gateway, route table and security group.
- Launched an EC2 instance running Amazon Linux 2023.
- Connected to the EC2 instance using SSH.
- Installed and configured Apache HTTP Server.
- Hosted a test webpage and verified access through a web browser.
- Destroyed the infrastructure using Terraform to avoid unnecessary AWS charges.



## Architecture

                 Internet
                    |
             Internet Gateway
                    |
                AWS VPC
              10.0.0.0/16
                    |
              Public Subnet
              10.0.1.0/24
                    |
              Security Group
                    |
                EC2 Instance
              Amazon Linux 2023
                    |
               Apache Server
                    |
               Hosted Web Page
               



## Cleanup

AWS resources were destroyed using **Terraform Destroy** after testing to prevent unnecessary resource charges.



## Project Screenshots

### AWS EC2 Instance Running
![EC2 Instance](aws-ec2-instance-running.png)

### Apache Web Server Running
![Apache Web Server](apache-web-server-running.png)

## Author

Cloud Engineering Portfolio Project
