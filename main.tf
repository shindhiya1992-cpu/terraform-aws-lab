provider "aws" {
  region = "eu-north-1"
}

data "aws_ami" "latest_amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_instance" "multi_server" {
  count         = 3  # This tells Terraform to create 3 instances
  ami           = data.aws_ami.latest_amazon_linux.id
  instance_type = "t3.micro"

  tags = {
    # This gives each server a unique name using the index (0, 1, 2)
    Name = "Terraform-Server-${count.index}"
  }
}
