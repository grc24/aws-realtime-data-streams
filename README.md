# Backup Stack - LocalStack Deployment

This project deploys a complete backup infrastructure on LocalStack using AWS CloudFormation.

## Architecture

The stack creates the following resources:

### S3 Bucket
- **Name:** `backup-<AccountId>` (auto-generated)
- **Features:**
  - Private access control
  - Versioning enabled
  - Lifecycle policy: Expires objects after 3 days

### SQS Queue
- **Name:** `backup-queue`
- **Configuration:**
  - Visibility timeout: 30 seconds
  - Message retention: 14 days (1209600 seconds)
  - Long poll: 20 seconds

### SNS Topic
- **Name:** `backup-topic`
- **Display Name:** SNS Topic For Backup Notifications

### Integration
- SNS topic automatically sends messages to SQS queue
- SQS queue policy allows SNS service to deliver messages

## Deployment

### Prerequisites
- LocalStack running on `http://localhost:4566`
- AWS CLI configured
- CloudFormation, S3, SQS, and SNS services enabled

### Automatic Deployment (Recommended)
```bash
cd /home/cloudenv/PERSONAL-PROJECT/localstack/Projet2
./deploy.sh
```

The script automatically:
- Checks if LocalStack is running
- Verifies the template file exists
- Creates or updates the stack
- Displays all created resources

### Manual Deployment
```bash
cd /home/cloudenv/PERSONAL-PROJECT/localstack/Projet2

aws cloudformation create-stack \
  --stack-name backup-stack \
  --template-body file://stack.yaml \
  --endpoint-url http://localhost:4566 \
  --region eu-west-3
```

### Verify Deployment
```bash
# List S3 buckets
aws s3 ls --endpoint-url http://localhost:4566 --region eu-west-3

# List SQS queues
aws sqs list-queues --endpoint-url http://localhost:4566 --region eu-west-3

# List SNS topics
aws sns list-topics --endpoint-url http://localhost:4566 --region eu-west-3
```

## Deployment Status

✅ **Stack deployed successfully to LocalStack**

**Created Resources:**
- S3 Bucket: `backup-000000000000`
- SQS Queue: `backup-queue` (eu-west-3)
- SNS Topic: `backup-topic` (eu-west-3)
- SNS→SQS Subscription: Active

## Files

- `deploy.sh` - Automated deployment script
- `stack.yaml` - CloudFormation template with all resource definitions
- `main.tf` - Terraform configuration (base setup)
- `cloudformation.tf` - Terraform CloudFormation provider (for future use)
- `variables.tf` - Terraform variables (for future use)
