resource "aws_instance" "server1" {
  subnet_id                   = aws_subnet.public_zone1.id
  ami                         = "ami-0317b0f0a0144b137"
  instance_type               = "t3.micro"
  key_name                    = "linux-all-key-pair"
  vpc_security_group_ids      = [aws_security_group.auto_scaling_sg.id]
  associate_public_ip_address = true
  tags = {
    Name = "server1"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl enable httpd
sudo systemctl start httpd
sudo echo "<html><head><title>karwat</title></head><body bgcolor ="skyblue"><h1>Welcome to the beaches of karwar have fun</h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF 
}

resource "aws_instance" "server2" {
  subnet_id              = aws_subnet.public_zone2.id
  ami                    = "ami-0317b0f0a0144b137"
  instance_type          = "t3.micro"
  key_name               = "linux-all-key-pair"
  vpc_security_group_ids = [aws_security_group.auto_scaling_sg.id]
  tags = {
    Name = "server2"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl enable httpd
sudo systemctl start httpd
sudo echo "<html><head><title>karwat</title></head><body bgcolor ="orange"><h1>Welcome to the beaches of karwar have fun</h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}

resource "aws_instance" "server3" {
  subnet_id              = aws_subnet.public_zone3.id
  ami                    = "ami-0317b0f0a0144b137"
  instance_type          = "t3.micro"
  key_name               = "linux-all-key-pair"
  vpc_security_group_ids = [aws_security_group.auto_scaling_sg.id]
  tags = {
    Name = "server3"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl enable httpd
sudo systemctl start httpd
sudo echo "<html><head><title>karwat</title></head><body bgcolor ="lime"><h1>Welcome to the beaches of karwar have fun</h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}
