# 1. Buscar la AMI más reciente de Ubuntu 22.04
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # ID oficial de Canonical (Ubuntu)

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# 2. Crear un Key Pair para simular acceso SSH (Floci/LocalStack acepta cualquier llave pública válida)
resource "aws_key_pair" "deployer" {
  key_name   = "curso-key"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCs7... usuario@maquina" # Puedes poner un string simulado aquí para pruebas locales
}

# 3. Lanzar la Instancia EC2
resource "aws_instance" "web_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  # Ubicación de red: la ponemos en tu subred pública A
  subnet_id = aws_subnet.public_subnet_a.id

  # Seguridad: le asignamos el Security Group del módulo anterior
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  # Llave de acceso
  key_name = aws_key_pair.deployer.key_name

  # Un pequeño script para que el servidor local simule inicializar algo (UserData)
  user_data = <<-EOF
              #!/bin/bash
              echo "Hola desde Terraform en tu entorno local!" > index.html
              EOF

  tags = {
    Name = "servidor-web-curso"
  }
}