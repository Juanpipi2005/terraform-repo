variable "aws_region" {
  default = "us-east-1"
}

variable "key_name" {
  description = "Nombre de la llave SSH"
}

variable "instance_type" {
  default = "t3.micro"
}