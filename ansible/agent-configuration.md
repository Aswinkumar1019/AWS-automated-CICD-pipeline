# Jenkins Controller-Agent Configuration

## Objective

Configure a distributed Jenkins environment
with separate test and production agents on AWS EC2.

## Prerequisites

- Three running EC2 instances.
- Jenkins installed on the controller.
- Java installed on both agent nodes.
- Docker and Git installed on both agent nodes.
- SSH connectivity between controller and agents.

## Infrastructure Details

| Node | Components | Label |
|---|---|---|
| Controller | Jenkins, Ansible, Java | controller |
| Test Node | Java, Docker, Git | test |
| Production Node | Java, Docker, Git | prod |

## Step 1: Install Required Jenkins Plugins

Navigate to Manage Jenkins > Plugins.

Install the following plugins if not available:

- SSH Build Agents
- Git
- Pipeline
- Credentials
- GitHub

## Step 2: Configure SSH Credentials

Navigate to:

Manage Jenkins > Credentials

Create a credential with the following configuration:

- Kind: SSH Username with private key
- Username: ubuntu
- Private Key: Jenkins agent SSH private key
- ID: ec2-agent-credentials

Store the private key securely in Jenkins.
Never upload private keys to GitHub.

## Step 3: Configure the Test Agent

Navigate to:

Manage Jenkins > Nodes > New Node

Create a Permanent Agent.

| Parameter | Value |
|---|---|
| Node Name | test |
| Number of Executors | 1 |
| Remote Root Directory | /home/ubuntu/jenkins |
| Labels | test |
| Usage | Only build jobs matching this label |
| Launch Method | Launch agents via SSH |
| Host | TEST_PRIVATE_IP |
| Credentials | ec2-agent-credentials |

Configure trusted SSH host key verification.

Save and launch the agent.

## Step 4: Configure the Production Agent

Repeat the same configuration for the production node.

| Parameter | Value |
|---|---|
| Node Name | prod |
| Number of Executors | 1 |
| Remote Root Directory | /home/ubuntu/jenkins |
| Labels | prod |
| Usage | Only build jobs matching this label |
| Launch Method | Launch agents via SSH |
| Host | PROD_PRIVATE_IP |
| Credentials | ec2-agent-credentials |

Save and launch the agent.

## Step 5: Validate Agent Connectivity

Navigate to Manage Jenkins > Nodes.

Verify that both test and production agents
are online and available for job execution.

## Step 6: Verify Agent Dependencies

Create a test Jenkins job restricted to
the test agent label.

Execute the following shell commands:

    hostname
    whoami
    java -version
    docker --version
    docker info
    git --version

Repeat the verification on the production agent.

## Security Considerations

- Restrict SSH access to the controller.
- Use private IP addresses for agent connectivity.
- Store credentials securely in Jenkins.
- Enable SSH host key verification.
- Avoid executing builds on the controller.
- Restrict production job execution to authorized users.

## Troubleshooting

If an agent fails to connect, verify:

- EC2 security group rules.
- SSH connectivity.
- SSH credentials and permissions.
- Java installation and compatibility.
- Remote root directory permissions.
- Jenkins agent logs.
- Docker group membership.

## Expected Result

Both test and production agents are connected
to the Jenkins controller and available for
label-based job execution.

## Reference

https://www.jenkins.io/doc/book/using/using-agents/
