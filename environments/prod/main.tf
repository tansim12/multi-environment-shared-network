provider "aws" {
  region = "ap-southeast-1"
}

# Reference the shared network
data "terraform_remote_state" "network" {
  backend = "local"
  config = {
    path = "../../shared-network/terraform.tfstate"
  }
}

# Deploy the EC2 instance in the shared network
module "web_server" {
  source        = "../../modules/aws-instance"
  ami_id        = "ami-060e277c0d4cce553"
  instance_type = "t2.micro"
  instance_name = "prod-web-server"
  vpc_id        = data.terraform_remote_state.network.outputs.vpc_id
  subnet_id     = data.terraform_remote_state.network.outputs.subnet_id
}
