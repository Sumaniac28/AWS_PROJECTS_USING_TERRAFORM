# AWS Infrastructure with Terraform

A comprehensive collection of Terraform modules for deploying AWS infrastructure components. This project demonstrates various AWS services and best practices for Infrastructure as Code (IaC).

## 🏗️ Project Overview

This repository contains modular Terraform configurations for building a complete AWS infrastructure including:

- **VPC and Networking**: Virtual Private Cloud, Internet Gateway, Subnets
- **Load Balancing**: Application Load Balancer with Target Groups
- **Auto Scaling**: Auto Scaling Groups with Launch Configurations
- **Security**: Security Groups, Network ACLs
- **Compute**: EC2 instances with user data
- **Identity & Access**: IAM users, groups, and policies
- **NAT Gateway**: For private subnet internet access

## 📁 Project Structure

```
├── vpc_igw/                    # VPC and Internet Gateway
├── pub_subnet/                 # Public Subnets
├── private_nat/                # Private Subnet with NAT Gateway
├── ec2_userdata_sg/           # EC2 instances with Security Groups
├── nacl_sg/                   # Network ACLs
├── iam_user_and_policy/       # IAM Users and Policies
├── targetGroups_ELB_ELBListeners/ # Load Balancer and Target Groups
├── asg/                       # Auto Scaling Group
└── README.md
```

## 🚀 Getting Started

### Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 0.12
- AWS CLI configured with appropriate credentials
- An AWS account with necessary permissions

### AWS Credentials Setup

Ensure your AWS credentials are configured using one of these methods:

1. **AWS CLI Configuration** (Recommended):
   ```bash
   aws configure
   ```

2. **Environment Variables**:
   ```bash
   export AWS_ACCESS_KEY_ID="your-access-key"
   export AWS_SECRET_ACCESS_KEY="your-secret-key"
   export AWS_DEFAULT_REGION="us-east-1"
   ```

3. **IAM Roles** (for EC2 instances)

### Deployment Order

Deploy the modules in the following order due to dependencies:

1. **VPC and Internet Gateway**
2. **Public Subnets**
3. **Private Subnets with NAT**
4. **Security Groups and NACLs**
5. **EC2 Instances**
6. **Load Balancer and Target Groups**
7. **Auto Scaling Groups**
8. **IAM Resources**

## 📋 Module Details

### 1. VPC and Internet Gateway (`vpc_igw/`)

Creates the foundational network infrastructure:
- VPC with CIDR block 10.0.0.0/16
- Internet Gateway
- DNS support and hostnames enabled

```bash
cd vpc_igw
terraform init
terraform plan
terraform apply
```

### 2. Public Subnets (`pub_subnet/`)

Creates public subnets for internet-facing resources:
- Two public subnets in different AZs
- Route table with Internet Gateway
- Auto-assign public IPs enabled

```bash
cd pub_subnet
terraform init
terraform plan
terraform apply
```

### 3. Private Subnet with NAT (`private_nat/`)

Creates private subnet with NAT Gateway:
- Private subnet for backend resources
- NAT Gateway for outbound internet access
- Elastic IP for NAT Gateway

```bash
cd private_nat
terraform init
terraform plan
terraform apply
```

### 4. EC2 with Security Groups (`ec2_userdata_sg/`)

Deploys EC2 instances with:
- Security group allowing HTTP traffic
- User data script for web server setup
- Auto-scaling across availability zones

```bash
cd ec2_userdata_sg
terraform init
terraform plan
terraform apply
```

### 5. Network ACLs (`nacl_sg/`)

Implements network-level security:
- Custom Network ACL rules
- Allow HTTP and SSH traffic
- Subnet associations

```bash
cd nacl_sg
terraform init
terraform plan
terraform apply
```

### 6. Load Balancer (`targetGroups_ELB_ELBListeners/`)

Sets up application load balancing:
- Application Load Balancer
- Target groups for EC2 instances
- Health checks and listeners

```bash
cd targetGroups_ELB_ELBListeners
terraform init
terraform plan
terraform apply
```

### 7. Auto Scaling Group (`asg/`)

Implements auto scaling capabilities:
- Launch configuration with user data
- Auto Scaling Group with min/max instances
- Target group integration

```bash
cd asg
terraform init
terraform plan
terraform apply
```

### 8. IAM Resources (`iam_user_and_policy/`)

Creates identity and access management:
- IAM users and groups
- Custom policies for S3 access
- Group membership assignments

```bash
cd iam_user_and_policy
terraform init
terraform plan
terraform apply
```

## 🔧 Configuration

### Variables

Each module supports customization through variables. Key variables include:

- `aws_region`: AWS region for resource deployment (default: us-east-1)
- `instance_type`: EC2 instance type (default: t2.micro)
- VPC CIDR blocks and subnet configurations

### Customization

To customize the infrastructure:

1. Copy `terraform.tfvars.example` to `terraform.tfvars`
2. Modify variables according to your requirements
3. Run `terraform plan` to review changes
4. Apply with `terraform apply`

## 🛡️ Security Considerations

This project implements several security best practices:

- **Network Segmentation**: Separate public and private subnets
- **Security Groups**: Principle of least privilege
- **Network ACLs**: Additional network-level security
- **IAM Policies**: Granular permission management
- **No Hardcoded Credentials**: Uses AWS credential chain

### Security Groups Rules

- **Web Tier**: Allows HTTP (80) and HTTPS (443) from internet
- **App Tier**: Allows traffic only from web tier
- **SSH Access**: Restricted to specific IP ranges (configure as needed)

## 🧪 Testing

To validate your deployment:

1. **Infrastructure Testing**:
   ```bash
   terraform plan  # Check for configuration issues
   terraform validate  # Validate syntax
   ```

2. **Connectivity Testing**:
   - Access EC2 instances via Load Balancer DNS
   - Test SSH connectivity to instances
   - Verify internet connectivity from private subnets via NAT

## 🔄 Maintenance

### State Management

- State files are excluded from Git (see `.gitignore`)
- Consider using Terraform Cloud or S3 backend for production
- Regular state backups are recommended

### Updates

To update the infrastructure:
1. Modify Terraform configurations
2. Run `terraform plan` to review changes
3. Apply changes with `terraform apply`

### Cleanup

To destroy resources:
```bash
terraform destroy
```

**⚠️ Warning**: This will permanently delete all created resources.

## 📚 Learning Resources

This project covers the following AWS and Terraform concepts:

- **AWS Services**: VPC, EC2, ELB, ASG, IAM, NAT Gateway
- **Terraform**: Modules, data sources, variables, outputs
- **Infrastructure**: Network design, security, scalability
- **Best Practices**: Security, maintainability, reusability

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 🆘 Troubleshooting

### Common Issues

1. **Permission Errors**: Ensure your AWS credentials have necessary permissions
2. **Resource Conflicts**: Check for existing resources with same names
3. **Region Availability**: Verify chosen region supports all required services
4. **Dependency Issues**: Follow the deployment order specified above

### Getting Help

- Check Terraform documentation: https://www.terraform.io/docs/
- AWS documentation: https://docs.aws.amazon.com/
- Open an issue in this repository

## 🎯 Future Enhancements

Planned improvements:
- [ ] Add monitoring with CloudWatch
- [ ] Implement logging with CloudTrail
- [ ] Add SSL/TLS certificates
- [ ] Database layer with RDS
- [ ] Container support with ECS/EKS
- [ ] CI/CD pipeline integration

---

**Note**: This is a learning project. For production use, consider additional security hardening, monitoring, and compliance requirements.
