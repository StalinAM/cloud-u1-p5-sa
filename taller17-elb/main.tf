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
//crear security group EC2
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
  ami           = "ami-03131b864b200af53"
  instance_type = "t2.medium"
  key_name      = "mi-primera-llave-sa"
  count         = 3
  user_data     = <<-USER_DATA
#!/bin/bash

dnf update -y
dnf install -y httpd

systemctl enable --now httpd

IP=$(hostname -I)
USUARIO=$(whoami)
HOSTNAME=$(hostname)
FECHA=$(date)

cat > /var/www/html/index.html <<HTML_EOF
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Instancia Stalin Acurio</title>
</head>
<body>
    <h1>Bienvenidos a mi instancia EC2</h1>
    <p>IP: $IP</p>
    <p>USUARIO: $USUARIO</p>
    <p>HOSTNAME: $HOSTNAME</p>
    <p>FECHA: $FECHA</p>
</body>
</html>
HTML_EOF

USER_DATA
  tags = {
    Name = "mi_instancia_ec2_elb_${count.index + 1}"
  }
  vpc_security_group_ids = [aws_security_group.mi_sg_ec2.id]
}

resource "aws_lb" "mi_elb" {
  name               = "mi-elb-terraform"
  internal           = false
  load_balancer_type = "application"
  ip_address_type    = "ipv4"

  security_groups = [
    aws_security_group.mi_sg_elb.id
  ]

  subnets = [
    "subnet-012b268b7b9205624",
    "subnet-0021c7eafe22041c4",
    "subnet-02537d7a78a742b33",
    "subnet-06630085bb443dba9",
    "subnet-01b7e89472c618337",
    "subnet-0757fa4589c3af9ac"
  ]
  tags = {
    Name = "mi_elb_terraform"
  }
}

resource "aws_lb_target_group" "mi_target_group" {
  name                          = "mi-target-group-terraform"
  port                          = 80     //puerto en el que el target group escuchará el tráfico
  protocol                      = "HTTP" //protocolo que el target group utilizará para comunicarse con las instancias EC2
  protocol_version              = "HTTP1"
  target_type                   = "instance"
  vpc_id                        = "vpc-0c2f784562003c0df"
  load_balancing_algorithm_type = "round_robin"

  health_check {
    enabled             = true
    protocol            = "HTTP"
    port                = 80 //puerto en el que el target group escuchará el tráfico y realizará los chequeos de salud
    path                = "/"
    interval            = 30    //intervalo entre chequeos de salud
    timeout             = 5     //tiempo de espera para el chequeo de salud
    healthy_threshold   = 2     //numero de chequeos exitosos antes de marcar la instancia como saludable
    unhealthy_threshold = 2     //numero de chequeos fallidos antes de marcar la instancia como no saludable
    matcher             = "200" //codigo de respuesta HTTP esperado para considerar la instancia saludable
  }

  tags = {
    Name = "mi_target_group_terraform"
  }
}
//Asociar las instancias EC2 al target group
resource "aws_lb_target_group_attachment" "mi_target_group_attachment" {
  count = 3
  //identificador del target group al que se asociarán las instancias EC2
  target_group_arn = aws_lb_target_group.mi_target_group.arn
  //identificador de la instancia EC2 que se asociará al target group
  target_id = aws_instance.mi_instancia_ec2_elb[count.index].id
  //puerto en el que la instancia EC2 escuchará el tráfico del target group
  port = 80
}

resource "aws_lb_listener" "mi_listener" {
  //identificador del load balancer al que se asociará el listener
  load_balancer_arn = aws_lb.mi_elb.arn
  //puerto en el que el listener escuchará el tráfico entrante
  port     = 80
  protocol = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.mi_target_group.arn
  }
}
