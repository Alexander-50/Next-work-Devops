# Connect a GitHub Repository to an AWS EC2 Application

**Project:** NextWork – Connect a GitHub Repo with AWS  
**Project guide:** [NextWork project](https://nextwork.ai/projects/7e90bd3d-4280-57c7-ba1f-0fb7cf5673f3)

---

## 1. Project Overview

This project establishes version control for the web application hosted on an Amazon EC2 instance by connecting the application directory to a GitHub repository.

Git is used to track application changes locally, while GitHub hosts the repository and supports collaboration through branches, pull requests, code review and merges. This workflow provides the source-control foundation required for the later CI/CD stages.

The work includes installing Git on EC2, initializing a local repository, committing and pushing application changes, configuring Git identity, and authenticating to GitHub using a Personal Access Token (PAT).

## 2. Tools and Concepts

| Area | Services and tools | Concepts applied |
|---|---|---|
| Cloud environment | Amazon EC2 | Remote application environment |
| Version control | Git | Repository initialization, staging, commits and branches |
| Source-code hosting | GitHub | Remote repositories, authentication and collaboration |
| Collaboration workflow | GitHub Pull Requests | Code review, merging and branch management |
| Remote access | SSH | Administration of the EC2 instance |

## 3. Project Reflection

**Time spent:** Approximately two hours.

The main challenge was understanding and completing the pull-request and merge workflow between the `master` and `main` branches. Working through this process improved my understanding of Git branch management and how changes move from a development workflow into the target repository branch.

This project was also an opportunity to revise Git and GitHub fundamentals and connect the cloud-hosted application to source control as preparation for the wider DevOps project.

---

## 4. Install Git on the EC2 Instance

Git was installed on the EC2 instance so that the application could be managed using version control directly from the server.

The following commands were used:

```bash
sudo dnf update -y
sudo dnf install git -y
```

Git records changes to files over time. This makes it possible to review the project's history and return to earlier versions when required.

![Git and GitHub](https://nextwork.ai/happy_olive_shy_tui/uploads/7e90bd3d-4280-57c7-ba1f-0fb7cf5673f3_efaadbf7)

## 5. Create a GitHub Repository

A GitHub account and repository were set up to host the web application's source code.

GitHub provides remote repository hosting and collaboration features. Hosting the repository remotely makes the project version history accessible outside the EC2 instance and supports workflows such as branch-based development and pull requests.

## 6. Initialize the Local Git Repository

The Git repository was initialized inside the web application directory on the EC2 instance.

```bash
git init
```

This creates the local Git repository and enables version tracking for the application files.

### 6.1 Understand Git branches

A branch is an independent line of development within a repository. Branches make it possible to work on changes separately before integrating them into another branch.

In this project, the work involved the `master` and `main` branches, with changes ultimately made available through the pull-request and merge workflow.

![My local repository](https://nextwork.ai/happy_olive_shy_tui/uploads/7e90bd3d-4280-57c7-ba1f-0fb7cf5673f3_7bf21bae)

---

## 7. Stage, Commit and Push Changes

The application changes were transferred from the local repository to GitHub using Git's staging, commit and push operations.

### 7.1 Stage changes

```bash
git add .
```

This stages the changes in the current directory so they can be included in the next commit.

### 7.2 Commit changes

```bash
git commit -m "message"
```

The `-m` option supplies a commit message describing the change. A commit records the staged changes in the local repository history.

### 7.3 Push changes to GitHub

```bash
git push -u origin master
```

This pushes the local `master` branch to the remote repository named `origin`. The `-u` option sets the upstream tracking relationship for the branch, making subsequent push and pull operations easier.

![To push local changes to GitHub](https://nextwork.ai/happy_olive_shy_tui/uploads/7e90bd3d-4280-57c7-ba1f-0fb7cf5673f3_c92fbe05)

---

## 8. Configure Git Identity and Review Commit History

Git records author information in commit metadata. A local Git identity helps ensure that commits are associated with the intended author name and email address.

The repository history was reviewed using:

```bash
git log
```

The output displays commit information such as the author, date and commit message. This provides a record of the changes made throughout the project.

A second set of application changes was committed and pushed to the `master` branch as part of the workflow.

![Authentication](https://nextwork.ai/happy_olive_shy_tui/uploads/7e90bd3d-4280-57c7-ba1f-0fb7cf5673f3_9a27ee3b)

---

## 9. Authenticate to GitHub Using a Personal Access Token

The initial GitHub authentication attempt using an account password failed. GitHub's Git operations require an appropriate supported authentication method rather than the normal account password.

A GitHub Personal Access Token (PAT) was created and used for Git authentication.

A PAT acts as a credential for authorized Git operations. It should be scoped to the required repository permissions and stored securely.

![GitHub tokens](https://nextwork.ai/happy_olive_shy_tui/uploads/7e90bd3d-4280-57c7-ba1f-0fb7cf5673f3_fa11169d)

> **Security note:** Never commit a Personal Access Token to the repository or include it in screenshots, shell history shared publicly, or documentation. Use an appropriately scoped token and follow secure credential-storage practices.

---

## 10. Update the Application and Complete the Pull Request

To validate the Git workflow, the `index.jsp` application file was updated and the changes were committed and pushed.

The changes did not initially appear in the expected GitHub branch because a pull request was still awaiting a merge.

After the pull request was merged into the target branch, the updated application changes became visible in the GitHub repository.

This demonstrated how branch-based changes and pull-request review affect when updates become part of the target branch.

![Making changes again](https://nextwork.ai/happy_olive_shy_tui/uploads/7e90bd3d-4280-57c7-ba1f-0fb7cf5673f3_6becb2bc)

---

## 11. Implementation Outcome

The EC2-hosted web application was connected to GitHub and managed through a basic version-control workflow.

The implementation covered:

- Installing Git on the EC2 instance.
- Creating a remote GitHub repository.
- Initializing a local repository in the application directory.
- Staging and committing application changes.
- Pushing commits to the remote `master` branch.
- Reviewing commit history with `git log`.
- Configuring GitHub authentication using a Personal Access Token.
- Updating the application and integrating changes through a pull request and merge.

This established the source-control foundation for the later CI/CD stages, where repository changes are connected to AWS build and deployment services.

---

**Credit:** This project was completed as part of the [NextWork DevOps project series](https://nextwork.ai/).
