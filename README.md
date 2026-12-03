# AWS CloudFormation CI/CD Pipeline with Sectigo ACME SSL

## Project Overview

This project demonstrates automated AWS infrastructure deployment
using AWS CloudFormation, GitHub, AWS CodePipeline, and AWS CodeBuild.

## Architecture

GitHub
  |
AWS CodePipeline
  |
AWS CodeBuild
  |
AWS CloudFormation
  |
AWS Infrastructure

## SSL Certificate Workflow

- Certbot is used as the ACME client.
- Sectigo ACME uses External Account Binding (EAB).
- Route 53 performs DNS-01 validation.
- EAB credentials are stored in AWS Secrets Manager.
- The certificate is imported into AWS Certificate Manager.
- The ACM certificate is configured on an Application Load Balancer.
- Certbot renewal is handled separately from infrastructure deployment.

## Environment

- Operating System: Ubuntu Server 24.04 LTS
- AWS Region: ap-south-1
- Domain: securitytest.site
- Certificate Authority: Sectigo
- ACME Client: Certbot
- Infrastructure as Code: AWS CloudFormation

## Security

Never commit EAB credentials, private keys, SSL certificates,
AWS access keys, or other sensitive information.

## CI/CD Pipeline Workflow

The automated infrastructure deployment workflow is:

1. Developer pushes changes to the GitHub main branch.
2. AWS CodePipeline detects the repository change.
3. AWS CodeBuild retrieves the source code.
4. CodeBuild validates the CloudFormation template.
5. CodeBuild retrieves the ACM certificate ARN from AWS Systems Manager Parameter Store.
6. AWS CloudFormation deploys or updates the infrastructure stack.

## Certificate Renewal Workflow

1. Certbot checks certificate renewal on the scheduled systemd timer.
2. Sectigo ACME performs certificate renewal using EAB.
3. The Certbot deploy hook runs after successful renewal.
4. The renewed certificate is imported into AWS Certificate Manager.
5. The Application Load Balancer continues using the ACM certificate ARN.

