aws iam create-role \
  --role-name lambda-ex \
  --assume-role-policy-document '{"Version": "2012-10-17","Statement": [{ "Effect": "Allow", "Principal": {"Service": "lambda.amazonaws.com"}, "Action": "sts:AssumeRole"}]}' > lambda_ex.json;

aws iam attach-role-policy --role-name lambda-ex --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole;

aws iam create-user \
    --user-name pennymac_code_assignment \
    --region us-west-1 > lambda_user.json

export AWS_PROFILE=pennymac_code_assignment

aws iam create-access-key --user-name pennymac_code_assignment | $access_key;