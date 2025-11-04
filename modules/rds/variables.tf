variable "instance_class" {
  description = "The size/class of the RDS DB instance (e.g., db.t3.micro, db.m5.large)."
  type        = string
}

variable "db_name" {
  description = "The name of the database to create inside the RDS instance."
  type        = string
}

variable "db_user" {
  description = "The username for the database master user."
  type        = string
}

variable "db_password" {
  description = "The password for the database master user."
  type        = string
  sensitive   = true 
}

variable "security_group_id" {
  description = "The ID of the VPC security group to associate with the RDS DB instance."
  type        = string
  # Since this is an existing resource ID, you likely won't have a default here.
}

variable "private_subnets" {
  description = "A list of private subnet IDs."
  type        = list(string)
}
