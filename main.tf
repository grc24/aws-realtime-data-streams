terraform {
    
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Disable remote state for LocalStack development
  # Uncomment the backend block when using real AWS
  backend "local" {
    path = "terraform.tfstate"
  }

}