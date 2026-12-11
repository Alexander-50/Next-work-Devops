# Continuous Integration with AWS CodeBuild

**Project:** [NextWork – Continuous Integration with CodeBuild](https://nextwork.ai/projects/92664c9b-5395-50c5-82bc-e72e574a6140)

---

## Project Overview

This stage of the project introduced AWS CodeBuild into the CI/CD workflow. The objective was to connect the application repository to a managed build service, compile and package the Java web application, store the build artifact in Amazon S3, and validate the build through an automated test script.

The work involved preparing an EC2 development environment, configuring AWS CodeArtifact for Maven dependencies, creating the CodeBuild project, and troubleshooting build failures caused by missing configuration and IAM permissions.

## Objectives

- Prepare an EC2 development instance and clone the web application repository.
- Create an AWS CodeArtifact repository and configure Maven to use it.
- Connect CodeBuild to GitHub through AWS CodeConnections.
- Configure the build environment, artifact storage, and build logging.
- Define the build process in `buildspec.yml`.
- Resolve build configuration and IAM permission errors.
- Add an automated test script and verify it during the build.

## Services, Tools, and Concepts

**Services and tools**
- AWS CodeBuild
- AWS CodeArtifact
- Amazon S3
- AWS IAM
- Amazon CloudWatch
- AWS CodeConnections
- Git and GitHub
- Maven

**Concepts**
- Continuous integration (CI)
- `buildspec.yml` and build phases
- Maven compilation and WAR packaging
- CodeArtifact authentication
- IAM roles and permissions
- Build artifacts stored in Amazon S3
- Automated testing with shell scripts
- GitHub integration with CodeBuild

## 1. Prepare the Development Environment

The initial setup involved launching an EC2 instance, connecting to it over SSH, installing the required tools, and cloning the web application source code.

This instance served as the development environment used to prepare and manage the application code and its build configuration.

## 2. Configure AWS CodeArtifact

I created a CodeArtifact domain and repository, configured the required IAM policy and role for repository access, and updated Maven settings to use CodeArtifact.

The connection was verified from the development environment. This step established the package repository configuration needed by Maven during the build.

## 3. Create and Configure the CodeBuild Project

I created a CodeBuild project and connected it to the GitHub repository using AWS CodeConnections. I selected the GitHub App connection option for the integration.

The project configuration included:

### Build environment

- Operating system: Amazon Linux
- Runtime: Standard
- Image: Corretto 8
- A dedicated CodeBuild service role

### Build artifacts

The build produces a WAR package for the Java web application. I configured Amazon S3 as the artifact destination and selected ZIP packaging so the build output could be stored and passed on as a packaged artifact.

### Monitoring

I enabled Amazon CloudWatch Logs to capture build output and make it easier to inspect build phases and troubleshoot failures.

![Setting up a CodeBuild Project](https://nextwork.ai/happy_olive_shy_tui/uploads/92664c9b-5395-50c5-82bc-e72e574a6140_fewgrhte)

![Connecting CodeBuild with GitHub](https://nextwork.ai/happy_olive_shy_tui/uploads/92664c9b-5395-50c5-82bc-e72e574a6140_a7c98e2d)

## 4. Define the Build Process with `buildspec.yml`

The first build failed because the repository did not yet contain a configured `buildspec.yml`.

A buildspec file defines the commands CodeBuild executes during a build. It organizes those commands into phases such as `install`, `pre_build`, `build`, and `post_build`.

In this project, the buildspec was configured to:

1. Set up the Java build environment.
2. Authenticate with AWS CodeArtifact.
3. Compile the application using Maven.
4. Package the application into a WAR file.

Adding the buildspec addressed the missing build-instructions issue, allowing the project to proceed to the next stage of validation.

![buildspec.yml](https://nextwork.ai/happy_olive_shy_tui/uploads/92664c9b-5395-50c5-82bc-e72e574a6140_35588a47)

## 5. Troubleshoot IAM Permissions and Verify the Build

The next build attempt failed for a different reason: the CodeBuild service role did not have the required permissions to access CodeArtifact.

I reviewed the error, updated the IAM permissions associated with the CodeBuild project role, and retried the build. The subsequent build completed successfully.

To verify the result, I checked the configured Amazon S3 bucket and confirmed that the build artifact had been uploaded.

![Successful CodeBuild execution and artifact](https://nextwork.ai/happy_olive_shy_tui/uploads/92664c9b-5395-50c5-82bc-e72e574a6140_d9cc6191)

## 6. Add Automated Testing

As an extension, I added a shell-based test script to validate basic application structure requirements, including:

- Whether the expected project structure is present.
- Whether the required web application files exist.

I integrated the script into `buildspec.yml`, committed the changes to the GitHub branch, and triggered another CodeBuild execution.

The build completed successfully across its phases, and the test script ran as part of the build process. This verified that the checks were integrated into the CI workflow.

![Automated testing](https://nextwork.ai/happy_olive_shy_tui/uploads/92664c9b-5395-50c5-82bc-e72e574a6140_sm-test-script-upload)

## Troubleshooting Summary

| Issue | Cause | Resolution |
|---|---|---|
| Initial CodeBuild failure | The repository did not contain the required `buildspec.yml`. | Added the build instructions and configured the build phases. |
| Subsequent CodeBuild failure | The CodeBuild service role lacked access to CodeArtifact. | Added the required IAM permissions to the project role and reran the build. |

## Outcome

I configured CodeBuild to retrieve the application source from GitHub, use CodeArtifact for Maven dependency access, compile and package the application, and upload the build artifact to Amazon S3. I also integrated a shell-based validation script into the build process.

This completed the continuous integration stage and prepared the build artifact for the deployment workflow.

---

*This is part four of the NextWork DevOps project series.*
