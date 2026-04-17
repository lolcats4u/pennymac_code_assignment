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
Note, if you have a credential .csv file, you should be able to set these variables with the `set_env_vars.sh` script.

Internet access is required.

The terraform code provisions resources in us-west-1 by default.

## Step 1. Configure awscli2 to run with the profile set by `AWS_ACCESS_KEY` and `AWS_SECRET_ACCESS_KEY`
    1. Run the `aws_configure.sh` script.
    This configures the awscli to use the correct user, and specifies a default region.

## Step 2. Run the cleanup script.
    1. Run the `run_cleanup.sh ` script.
    This should provision the resources defined in ./terraform/main.tf, run the python script, and destroy the resources. It also specifies the vpc and networking interfaces. 

I made an attempt to create some Cloudwatch logs for this script.


