data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# Web Tier Instance
resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.instance_type
  subnet_id              = var.web_subnet_ids[0]
  vpc_security_group_ids = [var.web_sg_id]

  tags = {
    Name = "${var.project_name}-web-tier"
  }
}

# App Tier Instance
resource "aws_instance" "app" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.instance_type
  subnet_id              = var.app_subnet_ids[0]
  vpc_security_group_ids = [var.app_sg_id]

  tags = {
    Name = "${var.project_name}-app-tier"
  }
}
