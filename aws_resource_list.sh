#!/bin/bash
#############################################################
# This script will list all AWS resources in the current account and region.
# Author: Shashank
# Version: v0.0.1
#
# Following are the supported AWS services by the script
# 1. EC2
# 2. S3
# 3. RDS
# 4. Lambda
# 5. CloudFormation
# 6. CloudWatch
# 7. IAM
# 8. VPC
# 9. CloudFront
# 10. Route53
# 11. ELB
# 12. EBS
# 13. DynamoDB
# 14. SNS
# 15. SQS
#
# Usage: ./aws_resource_list.sh <region> <service_name>
# Example: ./aws_resource_list.sh us-east-1 EC2
###########################################################

# if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Usage: $0 <region> <service_name>"
    exit 1
fi

aws_region=$1
aws_service=$2


# check if the AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "AWS CLI not found. Please install it and configure your credentials."
    exit 1
fi

# check if the AWS CLI is configured
if [ ! -d ~/.aws ]; then
    echo "AWS CLI not configured. Please configure your credentials using 'aws configure'."
    exit 1
fi

# Execute the AWS CLI command to list resources based on the service name
case $2 in
    EC2)
        aws ec2 describe-instances --region $1
        ;;
    S3)
        aws s3 ls --region $1
        ;;
    RDS)
        aws rds describe-db-instances --region $1
        ;;
    Lambda)
        aws lambda list-functions --region $1
        ;;
    CloudFormation)
        aws cloudformation list-stacks --region $1
        ;;
    CloudWatch)
        aws cloudwatch list-metrics --region $1
        ;;
    IAM)
        aws iam list-users --region $1
        ;;
    VPC)
        aws ec2 describe-vpcs --region $1
        ;;
    CloudFront)
        aws cloudfront list-distributions --region $1
        ;;
    Route53)
        aws route53 list-hosted-zones --region $1
        ;;
    ELB)
        aws elb describe-load-balancers --region $1
        ;;
    EBS )
        aws ec2 describe-volumes --region $1
        ;;
    DynamoDB)
        aws dynamodb list-tables --region $1
        ;;
    SNS)
        aws sns list-topics --region $1
        ;;
    SQS)    
        aws sqs list-queues --region $1
        ;;
    *)
        echo "Unsupported service name. Please provide a valid service name."
        exit 1
        ;;
esac


