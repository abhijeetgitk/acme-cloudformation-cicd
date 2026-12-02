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
