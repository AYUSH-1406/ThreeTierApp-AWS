variable "aws_region" {
  default = "ap-south-1"
}

variable "app_name" {
  default = "wanderlust"
}

variable "instance_type" {
  default = "t3.small"
}

variable "mongo_uri" {
  description = "MongoDB Atlas connection string"
  sensitive   = true
}
