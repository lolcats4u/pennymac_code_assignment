# 1. Terraform apply first (creates ECR repo and everything else)
terraform init && terraform apply

# 2. Build and push the container image
export AWS_REGION=us-east-1
export PROJECT=myproject
chmod +x build_and_push.sh && ./build_and_push.sh latest

# 3. If you used a non-"latest" tag, re-apply with the new tag
terraform apply -var="image_tag=<your-tag>"

