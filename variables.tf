variable "aws_region" {
  description = "Región de AWS"
  type        = string
  default     = "us-east-1"
}

variable "instance_ami" {
  description = "AMI para las instancias EC2"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t2.micro"
}

variable "key_pair_name" {
  description = "Nombre del key pair SSH"
  type        = string
  default     = "my-key"
}

variable "db_password" {
  description = "Contraseña de la base de datos"
  type        = string
  sensitive   = true
}

variable "web_servers" {
  description = "Configuración de los servidores web"
  type = map(object({
    name_suffix = string
  }))
  default = {
    server1 = {
      name_suffix = "web-1"
    }
    server2 = {
      name_suffix = "web-2"
    }
  }
}