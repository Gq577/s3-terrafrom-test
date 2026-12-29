terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket       = "s3-for-git-hub"
    key          = "eu-north-1/ec2-micro/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "web" {
  ami           = "ami-040bf97b1644734d8"
  instance_type = "t3.micro"


  vpc_security_group_ids = ["sg-0afcb20947f896fc6"]
  key_name               = "serverkey_eu-north"

  tags = {
    Name = "tf test"
  }
}

output "public_ip" {
  value = aws_instance.web.public_ip
}