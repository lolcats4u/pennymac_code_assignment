<<<<<<< HEAD
=======
<<<<<<<< HEAD:project_image_dependencies/terraform/main.tf
provider "aws" {
  region = "us-west-2"
========
>>>>>>> c59c29f (Getting better with terraform.)
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.27"
    }
  }
<<<<<<< HEAD
=======
>>>>>>>> c59c29f (Getting better with terraform.):terraform/main.tf
>>>>>>> c59c29f (Getting better with terraform.)
}
provider "aws" {
  profile = "default"
  region  = "us-west-1"
}

resource "aws_iam_role" "basic_lambda_role" {
name   = "basic-lambda-role"
assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF
}
resource "aws_iam_policy" "basic_lambda_policy" {
 
name         = "basic_lambda_policy"
path         = "/"
description  = "Basic IAM Policy for Lambda"
policy = <<EOF
{
 "Version": "2012-10-17",
 "Statement": [
   {
     "Action": [
       "logs:CreateLogGroup",
       "logs:CreateLogStream",
       "logs:PutLogEvents"
     ],
     "Resource": "arn:aws:logs:*:*:*",
     "Effect": "Allow"
   }
 ]
}
EOF
}

resource "aws_iam_role_policy_attachment" "policy_role_attachment" {
role        = aws_iam_role.basic_lambda_role.name
policy_arn  = aws_iam_policy.basic_lambda_policy.arn
}


<<<<<<< HEAD
data "archive_file" "code_zip" {
type        = "zip"
source_dir  = "${path.module}/code/"
output_path = "${path.module}/code/lambda.zip"
}

resource "aws_lambda_function" "terraform_pennymac_code_assignment" {
filename                       = "${data.archive_file.code_zip.output_path}"
function_name                  = "Pennymac Code Assignment"
role                           = aws_iam_role.basic_lambda_role.arn
handler                        = "index.lambda_handler"
runtime                        = "python3.12"
depends_on                     = [aws_iam_role_policy_attachment.policy_role_attachment]
}
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.19.0"

  name = "pennymac_code_assignment_vpc"
  cidr = "10.0.0.0/16"

  azs             = ["us-west-1a", "us-west-1b", "us-west-1c"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24"]

  enable_dns_hostnames    = true
}

resource "aws_group" "pennymac_code_assignment_group" {
  name        = "pennymac_code_assignment_group"
  description = "Security group for python function."
  vpc_id      = pennymac_code_assignment_vpc

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_lambda_function" "instance_cleanup" {
  function_name = "main"
  role          = aws_iam_role.lambda_exec.arn
  handler       = "main.handler"
  runtime       = "python3.12"
  filename      = "lambda.zip"

  vpc_config {
    subnet_ids         = data.aws_subnets.private.ids
    security_group_ids = [aws_security_group.pennymac_code_assignment_group.id]
  }
}

resource "aws_iam_role_addition" "lambda_vpc_access" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}
=======




















data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"

  tags = {
    Name = "pennymac_code_assignment"
  }
}
>>>>>>> c59c29f (Getting better with terraform.)
