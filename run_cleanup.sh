#!/bin/bash

cd ./project_image_dependencies/terraform; \
    terraform init; && \
    terraform apply -yes; &&\
    terraform state list; &&\
    terraform output; && \
    aws configure list; && \
    conda env create -f dev_environment.yml -y; && \
    conda activate pennymac_code_assignment -y; && \
    terraform destroy -auto-approve