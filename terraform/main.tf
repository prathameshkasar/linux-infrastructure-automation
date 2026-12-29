resource "aws_key_pair" "project_key" {
  key_name = var.key_name

  # Preserve the existing PROD public key.
  public_key = var.environment == "prod" ? "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFVHxSif4WXuU+L/BVU2Text2XY6cPV3/o9EmFUd2Eu1 devops-project-ec2" : file(var.public_key_path)

  tags = merge(local.common_tags, {
    Name = "${local.instance_name}-key"
  })
}

resource "aws_key_pair" "project_key_rotated" {
  key_name   = "${var.key_name}-rotated"
  public_key = file(var.public_key_path)

  tags = merge(local.common_tags, {
    Name = "${local.instance_name}-rotated-key"
  })
}

resource "aws_instance" "dev" {
  ami                         = data.aws_ami.rhel9.id
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.project_key.key_name
  subnet_id                   = data.aws_subnets.default.ids[0]
  vpc_security_group_ids      = [aws_security_group.dev_sg.id]
  associate_public_ip_address = true

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = merge(local.common_tags, {
    Name = local.instance_name
  })
}
