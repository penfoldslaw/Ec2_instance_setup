data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical (Ubuntu) official account

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}




# 2. YOUR EXISTING CODE (No changes needed here)
resource "aws_instance" "ml_cpu" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.ml_sg.id]

  root_block_device {
    volume_size = 120
    volume_type = "gp3"
    iops        = 3000
    throughput  = 125
    delete_on_termination = true
  }

  tags = {
    Name        = "ml-nflsharp-training"
    Environment = "Development"
    Framework   = "PyTorch"
  }
}

# 3. ADD THIS RESOURCE AT THE BOTTOM
resource "aws_ec2_instance_state" "ml_cpu_state" {
  instance_id = aws_instance.ml_cpu.id
  state       = var.ec2_state
}

