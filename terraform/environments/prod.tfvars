region           = "ap-south-1"
project_name     = "linux-infrastructure-automation"
environment      = "prod"
instance_type    = "t3.micro"
ssh_allowed_cidr = "0.0.0.0/0"
key_name         = "devops-project-key-prod"
public_key_path  = "/home/ubuntu/.ssh/devops-project-key-rotated.pub"
root_volume_size = 20
