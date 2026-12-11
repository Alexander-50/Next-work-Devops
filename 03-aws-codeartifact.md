# Secure Package Management with AWS CodeArtifact

**Project:** NextWork – Secure Packages with CodeArtifact  
**Project guide:** [NextWork project](https://nextwork.ai/projects/8c60d99f-e8ff-519e-a0d6-e8dfe8fa1b67)

---

## 1. Project Overview

This project integrates AWS CodeArtifact into the Java web application's development and build workflow to provide centralized package and dependency management.

The implementation covers the creation of a CodeArtifact domain and repository, configuration of an upstream repository connected to Maven Central, and access management through AWS IAM. The EC2 instance is assigned an IAM role with permissions to authenticate to CodeArtifact, retrieve dependencies and publish packages.

Maven is configured to communicate with CodeArtifact through `settings.xml`. The integration is validated by compiling the web application, checking the repository for retrieved packages, and publishing and retrieving a custom generic package.

## 2. Tools and Concepts

| Area | Services and tools | Concepts applied |
|---|---|---|
| Cloud environment | Amazon EC2 | Application and package-management environment |
| Package management | AWS CodeArtifact | Domains, repositories, packages and package versions |
| Build and dependency management | Apache Maven, `settings.xml` | Maven repository integration and dependency retrieval |
| Upstream dependencies | Maven Central, upstream repository | External dependency proxying and caching |
| Access management | AWS IAM users, roles and policies | Authorization, instance roles and least privilege |
| Source control | Git, GitHub | Application source-code management |
| Package validation | AWS CLI, archive tools, hash generation | Package publishing, retrieval and integrity checking |

## 3. Project Reflection

**Time spent:** Approximately six hours.

The main challenge was understanding how CodeArtifact integrates with Maven and upstream repositories. The most rewarding part was successfully publishing and validating a custom package and observing the package-management workflow working end to end.

This project developed practical understanding of how a managed artifact repository can be integrated into a CI/CD workflow.

---

## 4. Prepare the EC2 Application Environment

An EC2 instance was launched to host the web application and provide the environment for configuring Git, Maven and CodeArtifact access.

The web application was set up on the instance and accessed remotely through SSH. Git was installed, a GitHub repository was configured, and the local web application was connected to the repository.

These steps prepared the application environment before integrating the package repository.

---

## 5. Create the CodeArtifact Domain and Repository

AWS CodeArtifact provides managed storage for software packages and dependencies. It allows development environments and build processes to retrieve packages from a controlled repository rather than independently accessing external package sources.

### 5.1 CodeArtifact domain

A CodeArtifact domain provides a logical boundary for managing repositories and their access configuration.

The domain created for this project was:

```text
nextwork-devops-cicd
```

### 5.2 CodeArtifact repository

A repository stores packages and package versions. The project repository was configured with an upstream repository named:

```text
Maven-Central-Store
```

The upstream relationship allows CodeArtifact to retrieve dependencies from the upstream source when they are not already available in the repository, and retain them for subsequent retrieval.

![CodeArtifact Repository](https://nextwork.ai/happy_olive_shy_tui/uploads/8c60d99f-e8ff-519e-a0d6-e8dfe8fa1b67_n4o5p6q7)

---

## 6. Configure IAM Access to CodeArtifact

CodeArtifact access requires authorization. The project used AWS IAM to control which identities and resources could interact with the repository.

An IAM policy was created and associated with an IAM role intended for the EC2 instance. The policy covered the permissions required to retrieve a CodeArtifact authorization token, obtain the repository endpoint, read packages and publish a custom package.

### 6.1 Authorization issue

**Observed issue:** An attempt to retrieve a CodeArtifact authorization token failed.

**Investigation:** The IAM policy had not been attached to the IAM role associated with the EC2 instance. As a result, the instance did not have the required permissions to access CodeArtifact.

### 6.2 Resolution

The IAM role and its policy were configured for EC2 access. The role was attached to the EC2 instance, and the authorization-token command was executed again.

**Result:** The token retrieval operation returned successfully after the instance had the required IAM role and policy.

### 6.3 IAM role and least privilege

Using an IAM role for an EC2 workload avoids embedding long-term AWS credentials in the application environment. The instance can obtain temporary credentials through its assigned role.

Permissions should be limited to the actions and resources required for the task, following the principle of least privilege.

### 6.4 Policy permissions

The policy configured for the project included permissions to:

- Retrieve a CodeArtifact authorization token.
- Obtain the CodeArtifact repository endpoint.
- Read packages from the repository.
- Publish packages to the repository for the custom-package exercise.

The policy was attached to the EC2 role used by the instance.

![The JSON policy attached to my role](https://nextwork.ai/happy_olive_shy_tui/uploads/8c60d99f-e8ff-519e-a0d6-e8dfe8fa1b67_23rp7q8r9)

---

## 7. Integrate Maven with CodeArtifact

Maven was configured to use CodeArtifact as a package repository through the `settings.xml` configuration file.

This configuration allows Maven to authenticate to the repository and retrieve project dependencies through CodeArtifact during the build process.

The web application was compiled using the configured `settings.xml` file to test the integration.

![Maven and CodeArtifact](https://nextwork.ai/happy_olive_shy_tui/uploads/8c60d99f-e8ff-519e-a0d6-e8dfe8fa1b67_c17eace8)

### 7.1 Verify dependency retrieval

After compilation, the CodeArtifact repository was inspected to confirm that the dependencies retrieved during the Maven build were visible in the repository.

This provided evidence that Maven was successfully communicating with CodeArtifact and that the repository integration was working as expected.

![Verify Connection](https://nextwork.ai/happy_olive_shy_tui/uploads/8c60d99f-e8ff-519e-a0d6-e8dfe8fa1b67_1d79e699)

---

## 8. Publish a Custom Package

As an extension to the project, a custom generic package was created and published to CodeArtifact. This exercise demonstrates how internally developed packages can be stored and distributed through a private artifact repository.

### 8.1 Prepare the package

A custom `package.txt` file was created and packaged into a `.tar.gz` archive. A security hash was also generated to support package-integrity verification.

### 8.2 Publish the package

The package was published to the CodeArtifact repository using the AWS CLI from the EC2 terminal.

The published package was then inspected in CodeArtifact. Its package version, publication status and domain information were checked to confirm that the package had been registered.

**Package details recorded in the retrieval command:**

| Attribute | Value |
|---|---|
| Domain | `nextwork-devops-cicd` |
| Repository | `nextwork-devops-cicd` |
| Package format | `generic` |
| Namespace | `secret-mission` |
| Package name | `agent-package` |
| Package version | `1.0.0` |
| Asset | `secret-mission.tar.gz` |

### 8.3 Retrieve the published package

The published package asset was retrieved using:

```bash
aws codeartifact get-package-version-asset \
  --domain nextwork-devops-cicd \
  --repository nextwork-devops-cicd \
  --format generic \
  --namespace secret-mission \
  --package agent-package \
  --package-version 1.0.0 \
  --asset secret-mission.tar.gz \
  secret-mission.tar.gz
```

The retrieved archive was then extracted, and the contents of the package file were inspected.

This validated that the custom package could be published to CodeArtifact and retrieved from the repository.

![Uploading My Own Packages](https://nextwork.ai/happy_olive_shy_tui/uploads/8c60d99f-e8ff-519e-a0d6-e8dfe8fa1b67_sm12-upload)

---

## 9. Implementation Outcome

The CodeArtifact integration was configured and validated as part of the broader AWS CI/CD project.

The implementation covered:

- Creating the `nextwork-devops-cicd` CodeArtifact domain.
- Configuring the repository and its `Maven-Central-Store` upstream.
- Creating IAM permissions for CodeArtifact access.
- Attaching the IAM role to the EC2 instance.
- Resolving an authorization-token failure caused by missing role permissions.
- Configuring Maven repository access through `settings.xml`.
- Compiling the web application and verifying dependency retrieval.
- Creating and publishing a custom generic package.
- Retrieving the published package asset using the AWS CLI and inspecting its contents.

The completed integration provides a centralized package-management component for the later CodeBuild and CodePipeline stages.

---

**Credit:** This project was completed as part of the [NextWork DevOps project series](https://nextwork.ai/).
