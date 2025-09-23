#!/bin/bash

##########################
# Author: Pooja Anjaneyulu
# Version: v1
# Date: 23rd sept 2025
# This script will report the aws resource usage.
###########################

# AWS S3
# AWS EC2
# AWS IAM Users
# AWS LAMBDA



set -x
#set -e
#set -o

# aws configure
export AWS_SHARED_CREDENTIALS_FILE=/home/ubuntu/.aws/credentials
export AWS_CONFIG_FILE=/home/ubuntu/.aws/config
export HOME=/home/ubuntu

# list s3 buckets
echo "Print list of S3 buckets"
aws s3 ls >> /home/ubuntu/aws_shell_scripting_project/resourceTracker

# list ec2 instances
echo "Print list of EC2 INSTANCES"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >> /home/ubuntu/aws_shell_scripting_project/resourceTracker

# list lambda functions
echo "Print list of Lambda fucntions"
aws lambda list-functions >> /home/ubuntu/aws_shell_scripting_project/resourceTracker

#list Iam users
echo "Print list of IAM USERS"
aws iam list-users >> /home/ubuntu/aws_shell_scripting_project/resourceTracker

echo "Writing to resourceTracker at $(date)" >> /home/ubuntu/aws_shell_scripting_project/script.log
