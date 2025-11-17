variable "db_username" {
  description = "prod-db-username"
  type = string
  sensitive = true
}

variable "db_password" {
  description = "prod-db-password"
  type = string
  sensitive = true
}

variable "allocated_storage" {
  description = "prod-db-allocated-storage"
  type = number
  default = 25
}

variable "instance_class" {
  description = "prod-db-instance-class"
  type = string
  default = "db.t3.medium"
}