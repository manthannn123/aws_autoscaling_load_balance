resource "aws_ami_from_instance" "image_for_scaling" {
  name               = "image_for_scaling"
  source_instance_id = aws_instance.server1.id
}

resource "aws_launch_template" "template_for_scaling" {
  image_id      = aws_ami_from_instance.image_for_scaling.id
  instance_type = "t3.micro"
  key_name      = "linux-all-key-pair"
  network_interfaces {
    associate_public_ip_address = true
    subnet_id                   = aws_subnet.public_zone1.id
  }
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "server1"
    }
  }
}
