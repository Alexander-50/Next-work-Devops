<<<<<<< HEAD
# AWS End-to-End CI/CD Pipeline for a Java Web Application

An automated CI/CD workflow built with AWS developer tools to retrieve application source code from GitHub, build and package the application, and deploy the resulting artifact to an Amazon EC2 web server.

This project brings together source control, dependency management, continuous integration, continuous deployment, infrastructure provisioning, and deployment rollback into one workflow.

> **Project learning path:** This implementation was completed as a series of six NextWork project stages. The individual documentation files are linked below.

## Project Overview

The project demonstrates an end-to-end CI/CD pipeline for a Java-based web application. Application source code and deployment configuration are maintained in GitHub. AWS CodePipeline coordinates the workflow, AWS CodeBuild compiles and packages the application, and AWS CodeDeploy deploys the generated artifact to a separate EC2 deployment server.

AWS CodeArtifact is used as the Maven package repository, while Amazon S3 stores the build artifact that is consumed by CodeDeploy. AWS CloudFormation provisions the deployment infrastructure, including the VPC and supporting network and instance resources.

The workflow is designed to reduce manual steps between a source-code update and the deployment of the updated application.

## Architecture


![AWS CI/CD Architecture](assets/architecture.png)

### End-to-End Workflow

1. **Development and source control**  
   The application is maintained in a development environment. The project includes the Maven configuration (`settings.xml`), CodeBuild instructions (`buildspec.yml`), CodeDeploy instructions (`appspec.yml`), deployment scripts, and application files such as `index.jsp`. Git is used to manage the source code, and GitHub hosts the repository.

2. **Dependency management with AWS CodeArtifact**  
   Maven is configured to use AWS CodeArtifact to retrieve the required packages. IAM permissions and CodeArtifact authentication allow the development/build workflow to access the repository.

3. **Source stage – GitHub and AWS CodeConnections**  
   AWS CodePipeline connects to the GitHub repository through AWS CodeConnections. A change pushed to the configured branch triggers a pipeline execution.

4. **Build stage – AWS CodeBuild**  
   CodePipeline invokes the configured CodeBuild project. CodeBuild follows `buildspec.yml` to configure the build environment, authenticate to CodeArtifact, compile the application with Maven, run the configured validation script, and package the application into a WAR artifact.

5. **Artifact storage – Amazon S3**  
   The build output is packaged and stored in the configured S3 bucket. This artifact is then made available to the deployment stage.

6. **Deploy stage – AWS CodeDeploy**  
   CodePipeline passes the build artifact to AWS CodeDeploy. CodeDeploy uses the deployment group and `appspec.yml` lifecycle instructions to deploy the application to the target EC2 instance. The deployment scripts manage the required server services, including Apache Tomcat and Apache HTTP Server.

7. **Deployment environment – Amazon EC2**  
   The web application runs on the deployment EC2 instance within the VPC provisioned using AWS CloudFormation. Once deployment succeeds, the updated application is accessible through the web server's public endpoint.

8. **Orchestration and recovery – AWS CodePipeline**  
   CodePipeline coordinates the Source, Build, and Deploy stages. The deployment rollback workflow was also tested to verify that the application could be returned to an earlier deployment revision.

### AWS Services and Their Responsibilities

| Service / Component     | Responsibility in this project                                                                                                   |
| ----------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| **GitHub**              | Hosts the application source code and tracks code changes.                                                                       |
| **AWS CodeConnections** | Establishes the connection between AWS and the GitHub repository.                                                                |
| **AWS CodePipeline**    | Orchestrates the Source, Build, and Deploy stages and starts executions when source changes are detected.                        |
| **AWS CodeBuild**       | Runs the build instructions, compiles the Java application, executes the configured checks, and creates the deployment artifact. |
| **AWS CodeArtifact**    | Provides the Maven package repository used to retrieve application dependencies.                                                 |
| **Amazon S3**           | Stores the packaged build artifact for the deployment workflow.                                                                  |
| **AWS CodeDeploy**      | Deploys the application artifact to the target EC2 instance using the deployment specification and lifecycle scripts.            |
| **Amazon EC2**          | Hosts the development and deployment environments; the deployment instance runs the web application.                             |
| **AWS CloudFormation**  | Provisions the deployment infrastructure as a CloudFormation stack.                                                              |
| **Amazon VPC**          | Provides the network environment for the deployment instance.                                                                    |
| **AWS IAM**             | Controls access between the user, EC2 instances, and AWS services through roles and policies.                                    |
| **Amazon CloudWatch**   | Captures build logs to support monitoring and troubleshooting.                                                                   |

## Implementation and Validation

The implementation was validated through practical tests across the individual stages:

- Connected the application repository to GitHub and used Git for source control.
- Configured Maven to retrieve packages from CodeArtifact.
- Created a CodeBuild project and resolved build failures caused by a missing `buildspec.yml` and insufficient CodeArtifact permissions.
- Verified successful build execution and artifact delivery to Amazon S3.
- Integrated a shell-based validation script into the CodeBuild process.
- Provisioned a separate deployment environment using CloudFormation.
- Configured CodeDeploy with an application, deployment group, `appspec.yml`, and lifecycle scripts.
- Deployed the web application to the EC2 deployment instance and verified it through the web endpoint.
- Tested a deployment failure scenario and observed that the configured automatic rollback could also fail when the underlying deployment script was faulty; manual correction was required.
- Integrated the Source, Build, and Deploy stages in CodePipeline.
- Resolved a CodePipeline service-role authorization issue by granting `codedeploy:GetApplicationRevision`.
- Pushed an application change to GitHub and verified that it triggered the pipeline and appeared on the deployed web application.
- Initiated a rollback from the Deploy stage and verified that the earlier application version was restored.

## Repository Documentation

The following documents describe the implementation stage by stage:

| Document                                                              | Description                                                                          |
| --------------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| [Day 01 – EC2 Web Application Setup](01-aws-ec2-web-app-setup.md)     | Preparing the EC2 development environment and setting up the Java web application.   |
| [Day 02 – GitHub and AWS Integration](02-github-aws-integration.md)   | Initializing Git, connecting the application to GitHub, and managing source changes. |
| [Day 03 – AWS CodeArtifact](03-aws-codeartifact.md)                   | Configuring CodeArtifact, IAM access, and Maven integration.                         |
| [Day 04 – AWS CodeBuild](04-aws-codebuild-continuous-integration.md)  | Configuring the build project, buildspec, artifact storage, and automated checks.    |
| [Day 05 – AWS CodeDeploy](05-aws-codedeploy-continuous-deployment.md) | Provisioning the deployment environment and configuring application deployment.      |
| [Day 06 – AWS CodePipeline](06-aws-codepipeline-end-to-end-cicd.md)   | Integrating and validating the end-to-end CI/CD workflow.                            |

## Technologies Used

`AWS` · `EC2` · `VPC` · `IAM` · `CloudFormation` · `CodeArtifact` · `CodeBuild` · `CodeDeploy` · `CodePipeline` · `CodeConnections` · `Amazon S3` · `CloudWatch` · `Git` · `GitHub` · `Java` · `Maven` · `Apache Tomcat` · `Apache HTTP Server` · `Bash`

## Acknowledgements

This project was completed by following and extending the **NextWork DevOps project series**. Credit to [NextWork](https://nextwork.ai/) for the guided learning resources and project structure that supported the implementation.

## Conclusion

This project brought together the core stages of an AWS-based CI/CD workflow. GitHub provides source control, CodePipeline coordinates the workflow, CodeBuild produces the application artifact, and CodeDeploy releases it to an EC2-hosted web application. CodeArtifact, Amazon S3, CloudFormation, IAM, and CloudWatch support dependency management, artifact storage, infrastructure provisioning, access control, and build monitoring.

The implementation provided practical experience configuring AWS developer services, troubleshooting IAM and build/deployment failures, validating automated deployments, and testing rollback behaviour.
=======
# Next-work-Devops
## Java web app set up on an EC2 instance

# DEVOPS EC2

The outcome of creating this ec2 was for managing a Apache maven : java based web application.


we have 2 branches 
- main
- master


in the master branch , we update the web-app , and requests PR to main , then we reviews the code, compares and merges it to main branch



```
Developer A
    │
    │ writes code
    ▼
┌─────────────┐
│ master      │
│ development │
└──────┬──────┘
       │
       │ push
       ▼
   ┌─────────┐
   │ GitHub  │
   └────┬────┘
        │
        │ Compare changes
        ▼
┌─────────────────┐
│ Pull Request    │
│ master → main   │
└────────┬────────┘
         │
         │ code review
         ▼
┌─────────────────┐
│ Approve & Merge │
└────────┬────────┘
         │
         ▼
┌─────────────┐
│ main        │
│ stable code │
└─────────────┘
```
>>>>>>> 2a1edb72043d8762e033c192a57f5643c38e0d5e
