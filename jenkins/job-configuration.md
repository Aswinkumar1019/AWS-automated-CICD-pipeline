# Jenkins Job Configuration

## Objective

Configure Jenkins jobs to automate source code
retrieval, build execution and application
updates using GitHub and distributed Jenkins agents.

## Prerequisites

- Running Jenkins controller.
- Configured test and production agents.
- Git and Docker installed on agent nodes.
- GitHub application repository.
- Master and develop branches.
- Required Jenkins plugins.

## Job 1 - Master Branch Build

### Configuration

1. Navigate to Jenkins Dashboard.
2. Click New Item.
3. Enter the job name as Job-1.
4. Select Freestyle Project.
5. Enable Restrict where this project can run.
6. Specify the test agent label.
7. Select Git under Source Code Management.
8. Enter the application repository URL.
9. Specify the branch as */master.

### Build Trigger

Enable GitHub hook trigger for GITScm polling.

### Build Steps

Select Execute Shell and add:

    hostname
    pwd
    git branch -a
    git log -1
    ls -la
    cat index.html

### Verification

- Run Build Now.
- Verify the Jenkins console output.
- Modify index.html in the master branch.
- Commit the changes to GitHub.
- Verify automatic job execution.
- Confirm the updated file on the test node.

## Job 2 - Develop Branch Build

### Configuration

1. Create another Freestyle Project named Job-2.
2. Restrict execution to the test agent.
3. Configure the GitHub repository.
4. Specify the branch as */develop.
5. Enable the GitHub webhook build trigger.

### Build Steps

    hostname
    pwd
    git log -1
    ls -la
    cat index.html

### Verification

- Modify application code in the develop branch.
- Commit the changes to GitHub.
- Verify Jenkins build execution.
- Validate the retrieved source code.

## Job 3 - Pipeline Automation

### Configuration

1. Navigate to Jenkins Dashboard.
2. Click New Item.
3. Enter the job name as Job-3.
4. Select Pipeline.
5. Configure the source code repository.
6. Configure GitHub webhook integration.
7. Define the pipeline stages.

### Proposed Pipeline Stages

- Source Code Checkout
- Environment Verification
- Application Build
- Test Environment Deployment
- Application Validation

### Verification

- Verify source code checkout.
- Confirm execution on the test agent.
- Review Jenkins console output.
- Investigate failed pipeline stages.

## Build Troubleshooting

### Job Not Triggered

Verify:

- GitHub webhook delivery status.
- Jenkins build trigger configuration.
- Repository URL and branch specification.
- Network connectivity.

### Agent Offline

Verify:

- SSH connectivity.
- Jenkins agent credentials.
- Java installation.
- EC2 security groups.
- Agent logs.

### Build Failure

Verify:

- Jenkins console output.
- Workspace permissions.
- Source code availability.
- Shell command exit status.
- Docker service status.

## Project Results

- Configured multiple Jenkins jobs.
- Implemented master and develop branch workflows.
- Verified automatic webhook-based job execution.
- Verified source code updates on the test server.
- Explored Jenkins pipeline automation.

## Implementation Note

This documentation is a reconstructed configuration
guide based on the original DevOps capstone project.

Pipeline execution requires further validation
before claiming successful production deployment.
