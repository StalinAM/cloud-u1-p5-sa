provider "aws" {
  region = "us-east-1"
}

//crear security group EC2
resource "aws_security_group" "mi_sg_ec2" {
  name        = "sg_ec2"
  description = "Security group for EC2 instances"
  vpc_id      = "vpc-0c2f784562003c0df"
}


//crear security group ELB
resource "aws_security_group" "mi_sg_elb" {
  name        = "sg_elb"
  description = "Security group for ELB"
  vpc_id      = "vpc-0c2f784562003c0df"
}
resource "aws_vpc_security_group_ingress_rule" "regla_entrada_elb_http" {
  security_group_id = aws_security_group.mi_sg_elb.id
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}
resource "aws_vpc_security_group_egress_rule" "regla_salida_elb_internet" {
  security_group_id = aws_security_group.mi_sg_elb.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "regla_entrada_ec2_http" {
  security_group_id            = aws_security_group.mi_sg_ec2.id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.mi_sg_elb.id
}
resource "aws_vpc_security_group_ingress_rule" "regla_entrada_ec2_ssh" {
  security_group_id = aws_security_group.mi_sg_ec2.id
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "regla_salida_ec2_internet" {
  security_group_id = aws_security_group.mi_sg_ec2.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}
resource "aws_instance" "mi_instancia_ec2_elb" {
  ami             = "ami-0c230065b91270bc6"
  instance_type   = "t2.medium"
  key_name        = "mi-primera-llave-sa"
  security_groups = [aws_security_group.mi_sg_ec2.name]
  count           = 3
  tags = {
    Name = "mi_instancia_ec2_elb_${count.index + 1}"
  }
  vpc_security_group_ids = [aws_security_group.mi_sg_ec2.id]
}
