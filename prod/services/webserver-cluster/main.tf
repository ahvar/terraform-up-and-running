provider "aws" {
    region = "us-east-2"
}

module "webserver_cluster" {
    source = "../../../modules/services/webserver-cluster"
    cluster_name = "webservers-prod"
    db_remote_state_bucket = "terraform-up-and-running-state-e573a1d856f8"
    db_remote_state_key = "prod/data-stores/mysql/terraform.tfstate"

    instance_type = "m4.large"
    min_size = 2
    max_size = 10
}