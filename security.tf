resource "aws_security_group" "ec2_sg" {
  name        = "curso-ec2-sg"
  description = "Permitir trafico SSH y HTTP de entrada"
  vpc_id      = aws_vpc.main_vpc.id

  # Regla de entrada: SSH
  ingress {
    description = "SSH desde cualquier lugar"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Regla de entrada: HTTP
  ingress {
    description = "HTTP desde cualquier lugar"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Regla de salida: Permitir todo el tráfico hacia afuera
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # "-1" significa todos los protocolos
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "curso-ec2-sg"
  }
}