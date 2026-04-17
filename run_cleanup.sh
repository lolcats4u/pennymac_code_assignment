#!/bin/bash
cd ./project_image_dependencies/terraform; && \
terraform init; && \
terraform plan; && \
terraform apply -yes; && \
terraform state list; && \
terraform destroy -auto-approve