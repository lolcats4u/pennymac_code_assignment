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