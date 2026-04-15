# A Terraform and AWS Lambda Coding Assignbment
You must have docker installed for this to work.
AWS_ACCESS_KEY, and AWS_SECRET_ACCESS_KEY must be set in the environment
where Docker is building

## Step 1. Control the local execution environment.
I do not know much about the dev machines at Pennymac so I cannot assume much about their installed software.

### This project first creates a rockylinux image with the following installed
1. Amazon Credentials
2. Terraform cli
3. AWScli2
4. Miniforge

Then it creates a container from that image.
### Tests
There should be some tests to make sure these are properly installed.

##Step 2. Create AWS resources


## Step 3. Deploy the lambda function.



## General Questions:
1. IaC tool of choice: Terraform. 
    I used Terraform because it seemed like the interviewers were interested in this technology.
2. How to execute the terraform code.
    Build the image with the provided dockerfile.
    Create a container from the image.
3. How to execute the lambda. There are multiple options:
    a. Run the container from the image built by the included Dockerfile.
    b. Create a conda environment from the dev_environment.yml and run it inside.
    c. Import the file as a module.
4. How to configure the lambda function within the vpc
    The configuration is in the terraform main.tf file.
5. Assumptions:
    Docker engine is installed in a bash, or zsh environment.
    Initial build environment has internet access.
    Initial build environment has access to docker hub
    AWS region=us-west-2
6. Monitoring
You should be able to see this on Cloudwatch logs to this instance

