# A Terraform and AWS Lambda Coding Assignbment

## Requirements for running the software
This project should run on an environment where bash is available. Do not use git 
bash.

The following software must be installed:
    - awscli2
    - terraform cli
    - conda|miniconda|miniforge

The following environment variables must be set:
    - `AWS_ACCESS_KEY`
    - `AWS_SECRET_ACCESS_KEY`
The account selected must have IAM access key creation permissions.

Internet access is required.

The terraform codee provisions resources in us-west-1 by default.

## Step 1. Create a user with lambda execution permissions.
    1.  run aws_profile_create.sh 
     - user 'pennymac_code_assignment' will be 
        created and will assume a role where 
        `arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole` is 
        assigned
    2. Use the $access_key variable to set the `AWS_ACCESS_KEY`, `AWS_SECRET_ACCESS_KEY`
        for your new user
        - Note: I chose not to parse this .json because I'd need to download the js interpreter 
        stack to do so, or create a very ugly regex.
    3. run `aws_configure.sh`
        - The profile will be selected and configured to be used by the terraform file.

## Step 2. Create Lambda resources


## Step 2. Deploy the lambda function.



## General Questions:
1. IaC tool of choice: Terraform. 
    I used Terraform because it seemed like the interviewers were interested in this 
    technology. I was also interested in learning to use it for something practical.
2. How to execute the terraform code.

3. How to execute the lambda. There are multiple options:

4. How to configure the lambda function within the vpc

5. Assumptions:

    Initial build environment has internet access.
    
    AWS region=us-west-2
6. Monitoring
You should be able to see this on Cloudwatch logs to this instance

