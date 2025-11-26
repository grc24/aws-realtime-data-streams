variable "region" {
  description = "Region"
  type = string
  default = "us-east-1"
}

variable "stream_name" {
  description = "Name of the kinesis Data Stream"
  type = string
  default = "StockTicker"
}

variable "lambda_function_name" {
  description = "Name of the Lambda function"
  type = string
  default = "stock_ticker_lambda"
}

variable "lambda_handler" {
  description = "Handler for the Lambda function"
  type = string
  default = "index.handler"
}

variable "shard_count" {
  description = "Shard of data stream"
  type = number
  default = 1
}

variable "retention_period" {
  description = "Retention period of the data stream in hours"
  type = number
  default = 24
}

variable "lambda_runtime" {
  description = "Runtime environment for the Lambda function"
  type = string
  default = "python3.8"
}

variable "lambda_role_name" {
  description = "Name of the IAM role for Lambda execution"
  type = string
  default = "lambda_exec_role"
}

variable "lambda_policy_name" {
  description = "Name of the IAM policy attachment for Lambda"
  type = string
  default = "lambda_kinesis_policy"
}

variable "lambda_zip_file" {
  description = "Path to the Lambda function zip file"
  type = string
  default = "lambda-code.zip"
}

variable "environment" {
  description = "Environment tag for resources"
  type = string
  validation {
    condition     = contains(["local", "development", "production"], var.environment)
    error_message = "Environment must be one of 'local', 'development', or 'production'."  
  }
    default = "local"
}
