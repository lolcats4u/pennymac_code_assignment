#!/bin/bash
aws configure set aws_access_key_id "$AWS_ACCESS_KEY_ID" --profile pennymac_code_assignment; && \ 
aws configure set aws_secret_access_key "$AWS_ACCESS_KEY_SECRET" --profile pennymac_code_assignment; && \
aws configure set region "us-west-1" --profile pennymac_code_assignment; && \
aws configure set output "text" --profile pennymac_code_assignment;