# Set Up a Web Application on AWS EC2

**Project:** NextWork – Set Up a Web App in the Cloud  
**Project guide:** [NextWork project](https://nextwork.ai/projects/b71d29bd-8a1b-5fe0-9572-1c575423d558)

---

## 1. Project Overview

This project establishes the initial AWS environment for a Java-based web application. An Amazon EC2 instance is provisioned as the application host, remote access is configured through SSH, and the development environment is prepared with Visual Studio Code, Java (Amazon Corretto 8), and Apache Maven.

This is the first implementation stage in the broader NextWork DevOps project series. The EC2-hosted application created here provides the foundation for the subsequent package-management, continuous-integration, continuous-deployment, and CI/CD pipeline work.

## 2. Tools and Concepts

| Area | Services and tools | Concepts applied |
|---|---|---|
| Cloud infrastructure | Amazon EC2, AWS Security Groups | Instance provisioning and network access control |
| Remote administration | SSH, SSH key pair | Key-based authentication and secure remote access |
| Development environment | Visual Studio Code, Remote - SSH | Remote editing and terminal access |
| Application build | Java (Amazon Corretto 8), Apache Maven | Java environment setup and Maven project generation |

## 3. Project Reflection

**Time spent:** Approximately four hours.

The main challenge was an issue with the Visual Studio Code Remote - SSH connection, during which the EC2 instance became unresponsive to the expected workflow. I recovered access by managing the instance from my local terminal using SSH connectivity.

This troubleshooting experience reinforced the importance of maintaining an alternative administrative access path when a remote development tool becomes unavailable.

---

## 4. Provision an EC2 Instance

An Amazon EC2 instance was launched to provide the compute environment and host location for the web application's files.

![Launching an EC2 instance](https://nextwork.ai/happy_olive_shy_tui/uploads/aws-devops-vscode_7852fbf3)

### 4.1 Configure SSH access

SSH (Secure Shell) provides an encrypted method of connecting to and administering a remote server. SSH access was enabled so that the instance could be managed remotely by an authorized user.

### 4.2 Create and download a key pair

A key pair was configured for SSH authentication. AWS generated the key pair and provided the private key as a `.pem` file for use when connecting to the instance.

The private key is sensitive authentication material and should be stored securely. It should not be committed to a source-code repository.

---

## 5. Prepare Visual Studio Code

Visual Studio Code (VS Code) was installed as the development environment for editing application files and connecting to the EC2 instance over SSH.

The Remote - SSH extension enables VS Code to connect to a remote machine, allowing files and terminal sessions on the EC2 instance to be accessed through the local editor.

![Set up VS Code](https://nextwork.ai/happy_olive_shy_tui/uploads/b71d29bd-8a1b-5fe0-9572-1c575423d558_53d05e68)

---

## 6. Initial Terminal Commands and Key Permissions

The first terminal command used during the setup was:

```bash
whoami
```

This identifies the current user in the terminal session.

### 6.1 Restrict private-key file permissions

The private key's permissions were restricted using:

```bash
chmod 400 filename
```

This sets the file so that only its owner can read it. Restricting private-key permissions helps protect the SSH credential and prevents unauthorized local users from reading it.

![My first terminal commands](https://nextwork.ai/happy_olive_shy_tui/uploads/aws-devops-vscode_9328ada1)

---

## 7. Connect to the EC2 Instance Using SSH

The EC2 instance was accessed from the local terminal using SSH.

```bash
ssh -i ssh-key.pem ec2-user@domain-address
```

Replace the key filename and host address with the values for the provisioned instance.

The connection uses:
- `-i ssh-key.pem` to specify the private key file.
- `ec2-user` as the remote login user used in this setup.
- `domain-address` as the EC2 instance's public DNS name or address.

The instance's public IPv4 DNS name provides a network address that can be used to reach the server, subject to the configured network access rules.

![SSH connection to EC2 instance](https://nextwork.ai/happy_olive_shy_tui/uploads/aws-devops-vscode_e3069dca)

---

## 8. Install and Configure Java and Maven

The EC2 environment was prepared with Apache Maven and Amazon Corretto 8.

### 8.1 Apache Maven

Apache Maven is a build and project-management tool for Java applications. It manages project structure and dependencies and provides a repeatable way to compile and package application code.

Maven archetypes were used in this project to generate the initial web application structure.

### 8.2 Java – Amazon Corretto 8

Amazon Corretto 8 provides the Java runtime and development environment required by the application build process. Java is required to run Maven commands and build the Java web application.

---

## 9. Generate the Java Web Application

A Maven web application project was generated from the terminal using the following command:

```bash
mvn archetype:generate -DgroupId=com.nextwork.app -DartifactId=nextwork-web-project -DarchetypeArtifactId=maven-archetype-webapp -DinteractiveMode=false
```

The generated project directory was named `nextwork-web-project`.

![Create the Application](https://nextwork.ai/happy_olive_shy_tui/uploads/b71d29bd-8a1b-5fe0-9572-1c575423d558_2939cf01)

### 9.1 Configure Remote - SSH

The Remote - SSH extension was installed to connect VS Code directly to the EC2 instance. This made it possible to edit remote application files and use the remote terminal through the local VS Code interface.

The SSH configuration used the following fields:

| Configuration field | Purpose |
|---|---|
| `Host` | A local alias for the remote connection |
| `HostName` | The EC2 instance's public DNS name or address |
| `IdentityFile` | Path to the SSH private key |
| `User` | Remote operating-system username |

---

## 10. Explore the Maven Project Structure

The generated project was inspected using the VS Code file explorer.

The project includes the `src` and `webapp` directories referenced during the setup.

- **`src`** – Contains the application's source-code files.
- **`webapp`** – Contains web application resources such as HTML, CSS, JavaScript, JSP files, and relevant web configuration or resource files.

![Create the Application](https://nextwork.ai/happy_olive_shy_tui/uploads/b71d29bd-8a1b-5fe0-9572-1c575423d558_45f91fd7)

---

## 11. Access and Update the Web Application

After connecting to the EC2 instance through Remote - SSH, the application files could be accessed and edited remotely.

The `index.jsp` file was used to update the web application's page. JSP (JavaServer Pages) combines page markup with server-side Java capabilities, allowing dynamic content to be generated.

The file was edited from the terminal using `nano` or `nvim`:

```bash
[ec2-user@ip-172-31-14-238 webapp]$ nano index.jsp
```

![Using Remote - SSH](https://nextwork.ai/happy_olive_shy_tui/uploads/b71d29bd-8a1b-5fe0-9572-1c575423d558_7a1de541)

---

## 12. Outcome

The initial application-hosting environment was prepared on AWS:

- An EC2 instance was provisioned for the web application.
- SSH key-based access was configured.
- VS Code Remote - SSH was used to work with the remote instance.
- Java (Amazon Corretto 8) and Apache Maven were installed for the Java application workflow.
- A Maven web application named `nextwork-web-project` was generated.
- The application files were accessed and updated on the EC2 instance.

This EC2-hosted application environment became the starting point for the later stages of the project, including dependency management with AWS CodeArtifact, builds with AWS CodeBuild, deployments with AWS CodeDeploy, and pipeline orchestration with AWS CodePipeline.

---

**Credit:** This project was completed as part of the [NextWork DevOps project series](https://nextwork.ai/).
