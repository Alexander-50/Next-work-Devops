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
