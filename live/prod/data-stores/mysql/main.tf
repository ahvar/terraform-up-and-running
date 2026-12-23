provider "aws" {
    region = "us-east-2"
}

resource "aws_db_instance" "example" {
    identifier_prefix = "terraform-up-and-running-prod"
    engine = "mysql"
    allocated_storage = 10
    instance_class = "db.t4g.micro"
    skip_final_snapshot = true
    db_name = "example_database"

    username = var.db_username
    password = var.db_password
}

terraform {
  backend "s3" {
    region = "us-east-2"
    bucket = "terraform-up-and-running-state-e573a1d856f8"
    key = "prod/data-stores/mysql/terraform.tfstate"
    dynamodb_table = "terraform-up-and-running-locks"
    encrypt = true
  }
}