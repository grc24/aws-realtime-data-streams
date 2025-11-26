#!/bin/bash

# Backup Stack - LocalStack Deployment Script
# This script automatically deploys the CloudFormation stack to LocalStack

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
STACK_NAME="backup-stack"
TEMPLATE_FILE="stack.yaml"
ENDPOINT_URL="http://localhost:4566"
REGION="eu-west-3"

echo -e "${YELLOW}Starting LocalStack Backup Stack Deployment...${NC}\n"

# Check if LocalStack is running
echo "Checking if LocalStack is running..."
if ! docker ps | grep -q localstack; then
    echo -e "${RED}❌ LocalStack is not running. Please start it first.${NC}"
    exit 1
fi
echo -e "${GREEN}✅ LocalStack is running${NC}\n"

# Check if template file exists
if [ ! -f "$TEMPLATE_FILE" ]; then
    echo -e "${RED}❌ Template file '$TEMPLATE_FILE' not found!${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Template file found${NC}\n"

# Check if stack already exists
echo "Checking if stack already exists..."
if aws cloudformation describe-stacks \
    --stack-name "$STACK_NAME" \
    --endpoint-url "$ENDPOINT_URL" \
    --region "$REGION" \
    --output json &>/dev/null; then
    
    echo -e "${YELLOW}Stack already exists. Updating...${NC}"
    aws cloudformation update-stack \
        --stack-name "$STACK_NAME" \
        --template-body "file://$TEMPLATE_FILE" \
        --endpoint-url "$ENDPOINT_URL" \
        --region "$REGION"
    echo -e "${GREEN}✅ Stack updated${NC}\n"
else
    echo -e "${YELLOW}Creating new stack...${NC}"
    aws cloudformation create-stack \
        --stack-name "$STACK_NAME" \
        --template-body "file://$TEMPLATE_FILE" \
        --endpoint-url "$ENDPOINT_URL" \
        --region "$REGION"
    echo -e "${GREEN}✅ Stack created${NC}\n"
fi

# Wait a moment for resources to be created
sleep 2

# Verify deployment
echo "Verifying deployment..."
echo -e "\n${YELLOW}S3 Buckets:${NC}"
aws s3 ls --endpoint-url "$ENDPOINT_URL" --region "$REGION" || true

echo -e "\n${YELLOW}SQS Queues:${NC}"
aws sqs list-queues --endpoint-url "$ENDPOINT_URL" --region "$REGION" --output table || true

echo -e "\n${YELLOW}SNS Topics:${NC}"
aws sns list-topics --endpoint-url "$ENDPOINT_URL" --region "$REGION" --output table || true

echo -e "\n${GREEN}✅ Deployment completed successfully!${NC}"
echo -e "\n${YELLOW}Stack Details:${NC}"
echo "Stack Name: $STACK_NAME"
echo "Region: $REGION"
echo "Endpoint: $ENDPOINT_URL"
