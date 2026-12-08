# Automated CI/CD Workflow on AWS

## Project Overview

A hands-on DevOps capstone project demonstrating
infrastructure configuration and automated build
execution using AWS, Ansible, Jenkins, Docker
and GitHub webhooks.

## Architecture Diagram

![AWS CI/CD Architecture](./Automated%20AWS%20CI_CD%20Workflow.png)

The architecture consists of three AWS EC2 instances:

- Controller Node: Ansible, Java and Jenkins.
- Test Node: Jenkins Agent, Java and Docker.
- Production Node: Jenkins Agent, Java and Docker.

Ansible automates server configuration, while GitHub
webhooks trigger Jenkins build jobs automatically
when changes are committed to the repository.

## Objectives

- Automate server configuration using Ansible.
- Configure distributed Jenkins architecture.
- Establish test and production environments.
- Automate build execution using GitHub webhooks.
- Implement Git branching workflows.
- Explore Jenkins pipeline automation.

## Technologies Used

- AWS EC2
- Ubuntu Linux
- Ansible
- Jenkins
- Docker
- Git and GitHub
- Bash Scripting

## Infrastructure Architecture

| Server | Components |
|---|---|
| Controller Node | Ansible, Java, Jenkins |
| Test Node | Java, Docker, Jenkins Agent |
| Production Node | Java, Docker, Jenkins Agent |

## Implementation Workflow

### Phase 1 - Infrastructure Setup

Provisioned three AWS EC2 instances for
controller, test and production environments.

### Phase 2 - Configuration Management

Installed Ansible and created playbooks and
shell scripts for automated package installation.

### Phase 3 - Jenkins Configuration

Configured a Jenkins controller and separate
test and production agents.

### Phase 4 - Source Code Management

Configured the GitHub repository with master
and develop branches.

### Phase 5 - Build Automation

Created multiple Jenkins jobs and configured
GitHub webhooks for automated build triggering.

### Phase 6 - Pipeline Implementation

Explored Jenkins pipeline execution and
verified source code updates on the test server.

## Results

- Successful Ansible playbook execution.
- Zero failed and unreachable Ansible hosts.
- Distributed Jenkins agent configuration.
- Automated webhook-based build triggering.
- Verified source code updates on the test node.

## Implementation Screenshots

### AWS EC2 Infrastructure

![EC2 Instances](screenshots/ec2-instances.png)

### Successful Ansible Playbook Execution

![Ansible Execution](screenshots/ansible-execution.png)

### Jenkins Controller-Agent Configuration

![Jenkins Agents](screenshots/jenkins-agents.png)

### Jenkins Build Execution

![Jenkins Build](screenshots/jenkins-build-success.png)

### GitHub Webhook Integration

![GitHub Webhook](screenshots/github-webhook.png)

## Key Learnings

- Infrastructure configuration management.
- Distributed Jenkins architecture.
- Git branching strategies.
- Webhook-based automation.
- Jenkins pipeline troubleshooting.
- AWS infrastructure management.

## Project Documentation

| Component | Documentation |
|---|---|
| Ansible Inventory | [View File](ansible/inventory.ini) |
| Ansible Playbook | [View Playbook](ansible/project.yaml) |
| Controller Setup | [View Script](ansible/master.sh) |
| Agent Setup | [View Script](ansible/slaves.sh) |
| Jenkins Agent Configuration | [View Documentation](jenkins/agent-configuration.md) |
| Jenkins Job Configuration | [View Documentation](jenkins/job-configuration.md) |
| GitHub Webhook Integration | [View Documentation](jenkins/webhook-configuration.md) |
| Jenkins CI/CD Pipeline | [View Jenkinsfile](jenkins/Jenkinsfile) |
| Sample Web Application | [View HTML](application/index.html) |
| Docker Configuration | [View Dockerfile](application/Dockerfile) |

## Future Improvements

- Automated application testing.
- Production deployment validation.
- Manual deployment approval.
- Automated rollback.
- Terraform-based infrastructure provisioning.
- Secure credentials management.
