resource "aws_instance" "rancher_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y docker
              systemctl enable --now docker
              usermod -aG docker ec2-user
              mkdir -p /opt/rancher-data
              EOF

  tags = {
    Name = "Rancher-Server"
  }
}

resource "aws_eip" "rancher_eip" {
  instance = aws_instance.rancher_server.id
  domain   = "vpc"

  tags = {
    Name = "rancher-server-eip"
  }
}

resource "aws_instance" "k8s_nodes" {
  count                  = 3
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y docker
              systemctl enable --now docker
              usermod -aG docker ec2-user
              EOF

  tags = {
    Name = "k8s-${count.index + 1}"
  }
}
