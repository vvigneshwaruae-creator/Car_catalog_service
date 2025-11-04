terraform {
  backend "s3" {
    bucket  = "boli-task"
    key     = "car-catalog-service/dev/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}