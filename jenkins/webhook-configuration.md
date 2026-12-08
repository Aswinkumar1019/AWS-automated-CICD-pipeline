# GitHub Webhook Integration with Jenkins

## Objective

Automate Jenkins build execution whenever
source code changes are pushed to GitHub,
eliminating the need for manual build triggering.

## Prerequisites

- Running Jenkins controller on AWS EC2.
- Configured Jenkins test and production agents.
- GitHub application repository.
- Git and GitHub plugins installed in Jenkins.
- Jenkins webhook endpoint accessible from GitHub.

## Step 1: Configure Jenkins Build Trigger

1. Open the Jenkins dashboard.
2. Select the required build job.
3. Click Configure.
4. Navigate to Build Triggers.
5. Enable GitHub hook trigger for GITScm polling.
6. Save the configuration.

## Step 2: Configure GitHub Webhook

Navigate to the application repository in GitHub.

Settings > Webhooks > Add webhook

Configure the following parameters:

| Parameter | Value |
|---|---|
| Payload URL | https://JENKINS_HOST/github-webhook/ |
| Content Type | application/json |
| Secret | Secure shared webhook secret |
| SSL Verification | Enabled |
| Events | Just the push event |
| Active | Enabled |

Configure the matching webhook secret in Jenkins.

Click Add webhook to save the configuration.

## Step 3: Configure Branch Selection

Configure the Git branch specification
in the respective Jenkins jobs.

Job 1:

    */master

Job 2:

    */develop

When GitHub sends a push event, Jenkins
checks the configured repository and branch
for relevant source code changes.

## Step 4: Test Webhook Integration

Modify the index.html file in GitHub.

Commit and push the changes to the
configured branch.

Alternatively, use Git commands:

    git add index.html
    git commit -m "Update application webpage"
    git push origin master

GitHub sends an HTTP POST request containing
the push event to the Jenkins webhook endpoint.

Jenkins checks for source code changes
and schedules the corresponding build job.

## Step 5: Verify Webhook Delivery

Navigate to:

GitHub > Settings > Webhooks > Recent Deliveries

Verify the following:

- HTTP request delivery.
- Response status code.
- Push event payload.
- Delivery timestamp.
- Successful HTTP 2xx response.

## Step 6: Verify Jenkins Build

Open the Jenkins dashboard.

Check:

- Build history.
- Build trigger information.
- Console output.
- Agent execution status.
- Source code checkout.
- Updated application files.

## Troubleshooting

### Webhook Delivery Failed

Verify:

- Jenkins server availability.
- Webhook endpoint URL.
- AWS security group rules.
- Firewall configuration.
- DNS resolution.
- HTTPS certificate validity.

### Webhook Successful but Build Not Triggered

Verify:

- Jenkins GitHub plugin.
- Build trigger configuration.
- Repository URL.
- Branch specification.
- Availability of new commits.
- Jenkins system logs.

### Build Triggered but Execution Failed

Verify:

- Jenkins agent connectivity.
- Workspace permissions.
- Git credentials.
- Build console output.
- Script execution errors.

## Security Considerations

- Use HTTPS for webhook communication.
- Configure and validate webhook secrets.
- Restrict access to the Jenkins administration UI.
- Avoid exposing Jenkins directly to the internet.
- Use a secure reverse proxy for webhook traffic.
- Never commit credentials or secrets to GitHub.
- Disable unused webhook configurations.

## Results

The capstone implementation demonstrated
automatic Jenkins job execution following
source code changes in GitHub.

Source code updates were verified on
the configured test server.

## Implementation Note

This document is a reconstructed configuration
guide based on the original capstone project.

Endpoint URLs and secret configurations
are placeholders or recommended settings.

## References

https://plugins.jenkins.io/github/

https://docs.github.com/en/webhooks
