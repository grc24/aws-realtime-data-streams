# LocalStack Configuration
# Use this file for local development with LocalStack
provider "aws" {
  region = var.region

  # LocalStack endpoint configuration
  endpoints {
    lambda     = "http://localhost:4566"
    iam        = "http://localhost:4566"
    logs       = "http://localhost:4566"
    cloudwatch = "http://localhost:4566"
    sts        = "http://localhost:4566"
    kinesis = "http://localhost:4566"
  }

  # Skip AWS account ID validation for LocalStack
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  # LocalStack uses fixed credentials
  access_key        = "test"
  secret_key        = "test"
  s3_use_path_style = true
  #profile = "localstack"

  default_tags {
    tags = {
      Project     = "Real-Time-Analytics-with-Kinesis"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
