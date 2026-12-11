# Continuous Deployment with AWS CodeDeploy

**Project:** [NextWork – Deploy a Web App with CodeDeploy](https://nextwork.ai/projects/836cda66-f725-5082-bdb3-0152b1d7a61b)

---

## Project Overview

This stage focused on integrating AWS CodeDeploy into the CI/CD workflow to deploy the Java web application to a separate EC2 deployment instance.

I used AWS CloudFormation to provision the deployment environment as Infrastructure as Code (IaC), prepared deployment lifecycle scripts, configured the CodeDeploy application and deployment group, and tested the deployment and rollback behaviour.

## Objectives

- Provision a separate deployment environment using AWS CloudFormation.
- Configure the network and supporting AWS resources required by the deployment instance.
- Prepare scripts for installing dependencies and managing application services.
- Define deployment instructions in `appspec.yml`.
- Configure the CodeDeploy application, deployment group, and IAM permissions.
- Deploy the application from an artifact stored in Amazon S3.
- Test deployment failure and rollback behaviour.

## Key Tools and Concepts

**Services and tools**
- AWS CodeDeploy
- AWS CloudFormation
- Amazon EC2
- Amazon VPC
- Amazon S3
- AWS IAM
- Amazon CloudWatch
- Apache Tomcat
- Apache HTTP Server (httpd)
- Bash shell scripts

**Concepts**
- Automated application deployment
- Infrastructure as Code
- Deployment applications and deployment groups
- EC2 instance targeting
- `appspec.yml` configuration
- Deployment lifecycle hooks
- In-place deployment
- Deployment monitoring and troubleshooting
- Rollback and failure recovery

## 1. Provision the Deployment Environment

I created a separate EC2 instance to act as the deployment server. This kept the deployment environment distinct from the development instance.

Rather than creating the infrastructure manually, I used AWS CloudFormation to provision the resources through a template. The template included:

- A VPC
- An Internet Gateway
- A subnet
- A route table and internet route
- An IAM server role and instance profile
- A security group
- An EC2 web server

These resources provide the deployment instance with its network environment, connectivity, security controls, and IAM permissions.

CloudFormation manages the provisioned resources as a stack, making the infrastructure easier to create and manage consistently.

![Deployment Environment](https://nextwork.ai/happy_olive_shy_tui/uploads/836cda66-f725-5082-bdb3-0152b1d7a61b_val-5)

## 2. Prepare the Deployment Scripts

I created shell scripts to prepare the server and manage the application services during deployment.

### `install_dependencies.sh`

This script installs the required server dependencies, including Tomcat and httpd, and configures `tomcat_manager.conf` to set up the reverse proxy.

### `start_server.sh`

This script starts the Tomcat and httpd services and enables them to start automatically after a system reboot.

### `stop_server.sh`

This script checks whether the httpd and Tomcat services are active and stops them when necessary.

The stop script is used during deployment so that the relevant services can be stopped before the application files are updated.

## 3. Configure `appspec.yml`

I created an `appspec.yml` file to define how AWS CodeDeploy should handle the application deployment on the target instance.

The file connects the deployment lifecycle to the scripts prepared in the previous step. The lifecycle sections referenced in my configuration included:

- `BeforeInstall`
- `ApplicationStop`
- `ApplicationStart`

I also updated `buildspec.yml` so that the deployment specification file and required scripts were included in the build artifact. This ensures that the files needed by CodeDeploy are available when the artifact is deployed.

![AppSpec configuration](https://nextwork.ai/happy_olive_shy_tui/uploads/836cda66-f725-5082-bdb3-0152b1d7a61b_val-12)

## 4. Create the CodeDeploy Application and Deployment Group

I configured a CodeDeploy application to represent the web application being deployed.

I then created a deployment group to define the target environment and deployment settings. The deployment group identifies which EC2 instances should receive the application and how the deployment should be performed.

I also configured the required IAM permissions so CodeDeploy could perform its deployment operations, including accessing the target EC2 instances and retrieving application artifacts from Amazon S3.

I used the `web-server` tag to identify the deployment instance and make it easier to target and manage within the deployment configuration.

![CodeDeploy application and deployment group](https://nextwork.ai/happy_olive_shy_tui/uploads/836cda66-f725-5082-bdb3-0152b1d7a61b_val-18)

## 5. Configure and Run the Deployment

For the deployment configuration, I selected `CodeDeployDefault.AllAtOnce`. This configuration deploys the application to all instances in the deployment group at once, which was suitable for this small project environment.

The CodeDeploy agent on the EC2 deployment instance receives deployment instructions from the CodeDeploy service and executes the required actions locally.

I configured the revision location as:

```text
s3://nextwork-codebuild-s3/nextwork-devops-cicd
```

This is the S3 location CodeDeploy used to retrieve the application revision.

![Deployment configuration](https://nextwork.ai/happy_olive_shy_tui/uploads/836cda66-f725-5082-bdb3-0152b1d7a61b_val-20)

## 6. Verify the Deployment

After starting the deployment, I monitored its execution in CodeDeploy. I then accessed the web application using the public IPv4 DNS address of the deployment EC2 instance.

The application loaded successfully on the deployment server, confirming that the deployment process had completed and the application was accessible.

![Successful deployment](https://nextwork.ai/happy_olive_shy_tui/uploads/836cda66-f725-5082-bdb3-0152b1d7a61b_val-27)

## 7. Test Failure Handling and Rollback

As an extension, I intentionally introduced an error into the command used by the stop script. The purpose was to test how CodeDeploy handled a failed deployment.

The faulty command caused the deployment to fail with a non-zero exit code. I had enabled the rollback option for the deployment, so CodeDeploy attempted to roll back after the failure.

However, the automatic rollback also failed. In this test, the rollback did not restore the application to a working state because the underlying deployment script problem remained. I had to manually correct the faulty script on the EC2 instance and restore the proper stop command.

This exercise demonstrated an important operational point: enabling rollback does not guarantee recovery when the deployment process itself is broken. The deployment scripts and recovery path also need to be valid.

![Disaster recovery and rollback test](https://nextwork.ai/happy_olive_shy_tui/uploads/836cda66-f725-5082-bdb3-0152b1d7a61b_rollback-validation-upload)

## Outcome

I provisioned a separate deployment environment using CloudFormation, prepared the CodeDeploy lifecycle scripts and `appspec.yml`, configured the deployment application and group, and deployed the web application from its S3 revision.

I also deliberately tested a deployment failure and observed that the configured automatic rollback could fail when the underlying deployment script contained an error. Manual correction was required to recover the deployment environment.

---

*This is part five of the NextWork DevOps project series.*
