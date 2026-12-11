# End-to-End CI/CD Pipeline with AWS CodePipeline

**Project:** [NextWork – Build a CI/CD Pipeline with AWS](https://nextwork.ai/projects/7ade5e2f-0020-55fb-9bba-abede6ce1de9)

---

## Project Overview

This stage brought the previous development, build, and deployment work together into an automated CI/CD workflow using AWS CodePipeline.

The objective was to connect the GitHub repository to CodePipeline, invoke CodeBuild when source changes were detected, and pass the generated build artifact to CodeDeploy for deployment to the EC2 environment.

I also tested the pipeline using an application code change, investigated an IAM authorization failure, and initiated a rollback to verify the recovery workflow.

## Objectives

- Create an AWS CodePipeline pipeline.
- Connect the GitHub repository and selected branch using AWS CodeConnections.
- Configure Source, Build, and Deploy stages.
- Integrate the existing CodeBuild project and CodeDeploy deployment group.
- Configure automatic pipeline execution when source changes are pushed.
- Troubleshoot an IAM permission error affecting the pipeline.
- Validate end-to-end deployment and test rollback behaviour.

## Services, Tools, and Concepts

**Services and tools**
- AWS CodePipeline
- AWS CodeConnections
- GitHub
- AWS CodeBuild
- AWS CodeDeploy
- AWS IAM
- Amazon S3

**Concepts**
- End-to-end CI/CD automation
- Source, Build, and Deploy stages
- GitHub push events and source changes
- Pipeline executions and deployment revisions
- Build and deployment artifacts
- IAM service roles and permissions
- Deployment rollback and failure recovery
- Troubleshooting authorization errors

## 1. Create the CodePipeline Pipeline

I created a new pipeline in AWS CodePipeline to automate the workflow from source code changes through build and deployment.

The pipeline connects the GitHub repository to the existing CodeBuild project and CodeDeploy deployment group. I selected the **Superseded** execution mode for the pipeline. Other available modes include **Queued** and **Parallel**.

During setup, CodePipeline also used a service role to access the AWS resources required to run the pipeline, including the build and deployment services and artifact storage.

![Starting a CI/CD Pipeline](https://nextwork.ai/happy_olive_shy_tui/uploads/7ade5e2f-0020-55fb-9bba-abede6ce1de9_gdnhtm)

## 2. Configure the CI/CD Stages

I configured three stages in the pipeline:

### Source stage

The Source stage connects CodePipeline to the selected GitHub repository and branch through AWS CodeConnections.

I enabled the source change trigger so that updates pushed to the configured branch could automatically start a pipeline execution.

### Build stage

The Build stage invokes the configured AWS CodeBuild project.

It receives the source artifact, runs the build process defined in `buildspec.yml`, performs the configured validation, and produces the application build artifact for the next stage.

I configured the build action as a single build.

### Deploy stage

The Deploy stage invokes AWS CodeDeploy using the deployment group configured in the previous project stage.

It receives the build artifact produced by CodeBuild and passes it to CodeDeploy for deployment to the target EC2 environment.

The output of each stage is passed forward as the input to the next stage, connecting source retrieval, application build, and deployment into one workflow.

![CI/CD stages](https://nextwork.ai/happy_olive_shy_tui/uploads/7ade5e2f-0020-55fb-9bba-abede6ce1de9_fbdetger)

## 3. Understand Pipeline Execution Details

CodePipeline provides execution details for each stage, which helps identify where a pipeline run succeeded or failed.

- **Source:** Displays information about source retrieval and the input and output artifacts.
- **Build:** Displays the build status, logs, and input and output artifacts.
- **Deploy:** Displays the deployment status, artifact details, and deployment group information.

Reviewing these details makes it easier to trace an execution across the pipeline and investigate issues at the relevant stage.

## 4. Verify the Source Stage

The Source stage monitors the branch configured in the pipeline.

I enabled the webhook-based source change trigger for the GitHub repository. When a new update was pushed to the monitored branch, the event triggered a new CodePipeline execution.

![Source stage](https://nextwork.ai/happy_olive_shy_tui/uploads/7ade5e2f-0020-55fb-9bba-abede6ce1de9_sergt)

## 5. Verify the Build and Deploy Stages

The Build stage receives the source artifact and runs the configured CodeBuild project to compile and package the application.

The Deploy stage then receives the build artifact and uses the configured CodeDeploy deployment group to deploy the application to the target environment.

![Build stage](https://nextwork.ai/happy_olive_shy_tui/uploads/7ade5e2f-0020-55fb-9bba-abede6ce1de9_j1k2l3m4)

![Deploy stage](https://nextwork.ai/happy_olive_shy_tui/uploads/7ade5e2f-0020-55fb-9bba-abede6ce1de9_m4n5o6p7)

## 6. Troubleshoot the IAM Permission Failure

During pipeline configuration and execution, I encountered an authorization error related to the CodePipeline service role.

I analysed the error and identified that the service role needed permission to call:

```text
codedeploy:GetApplicationRevision
```

I created an inline IAM policy granting this permission to the CodePipeline service role. After updating the role, I reran the pipeline and verified that the workflow could proceed.

This was an important troubleshooting exercise because it involved identifying the AWS service making the request, examining the authorization error, and updating the permissions of the relevant service role.

## 7. Test the End-to-End Workflow

To validate the pipeline, I modified `index.jsp` by adding a new line and pushed the change to the configured GitHub branch.

The source change automatically triggered CodePipeline. The execution proceeded through the three stages:

1. **Source:** CodePipeline retrieved the updated repository revision.
2. **Build:** CodeBuild compiled and packaged the updated application.
3. **Deploy:** CodeDeploy deployed the resulting artifact to the deployment EC2 instance.

After the pipeline completed successfully, I opened the deployed web application and confirmed that the new change was visible.

This verified that a code change in GitHub could trigger the build and deployment workflow without manually starting each service.

![Successful end-to-end pipeline execution](https://nextwork.ai/happy_olive_shy_tui/uploads/7ade5e2f-0020-55fb-9bba-abede6ce1de9_e1f2g3h4)

## 8. Test the Deployment Rollback

As an additional test, I initiated a rollback from the Deploy stage.

The rollback affected the deployment stage; the Source and Build stages did not execute again as part of that rollback. I verified this by opening the rollback execution details and checking that Source and Build displayed **No execution**.

I also reviewed the AWS CodeDeploy timeline, which identified the execution type as **Rollback**.

After the rollback completed, I accessed the web application and confirmed that it had reverted to the earlier version. The latest application change was no longer present.

![Pipeline rollback test](https://nextwork.ai/happy_olive_shy_tui/uploads/7ade5e2f-0020-55fb-9bba-abede6ce1de9_sdfgsdfgdf)

## Troubleshooting and Validation Summary

| Area | What I checked or changed | Result |
|---|---|---|
| GitHub source integration | Configured the repository, branch, and source change trigger. | A push to the monitored branch triggered the pipeline. |
| IAM authorization | Added `codedeploy:GetApplicationRevision` to the CodePipeline service role through an inline policy. | The pipeline was able to proceed after the permission update. |
| Build stage | Checked the CodeBuild execution and generated artifact. | The application was built and packaged for deployment. |
| Deploy stage | Checked the CodeDeploy execution and opened the application hosted on the deployment EC2 instance. | The updated application was accessible. |
| Rollback | Initiated rollback from the Deploy stage and inspected the execution details. | The earlier application version was restored; Source and Build did not rerun. |

## Outcome

I integrated GitHub, AWS CodeConnections, CodePipeline, CodeBuild, and CodeDeploy into an end-to-end CI/CD workflow.

A code change pushed to the configured GitHub branch automatically triggered source retrieval, application build, and deployment to the EC2 environment. I verified the updated application in the browser, resolved an IAM permission issue affecting the pipeline service role, and tested rollback from the Deploy stage.

This completed the core CI/CD pipeline implementation.

---

*This is part six of the NextWork DevOps project series.*
