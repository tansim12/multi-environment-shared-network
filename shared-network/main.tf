provider "aws" {
  region = "ap-southeast-1"
}

module "network" {
  source            = "../modules/aws-network"
  network_name      = "shared-network"
  availability_zone = "ap-southeast-1a"
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "subnet_id" {
  value = module.network.subnet_id
}
