variable "region" {
  type    = string
  default = "ap-south-1"
}

# must be lowercase, letters/numbers/hyphens only
variable "prefix" {
  type    = string
  default = "priyanka-biswas-"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type        = string
  description = "Existing EC2 key pair name"
  default     = "priyanka1"
}

variable "admin_cidr" {
  type        = string
  description = "Your public IP in CIDR format for SSH (set to e.g. 1.2.3.4/32)"
  default     = "0.0.0.0/32"
}

variable "min_size" {
  type    = number
  default = 1
}

variable "desired_capacity" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 3
}
