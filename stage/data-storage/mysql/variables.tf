variable "db_username" {
  description = "database username for stage"
  default = string
  sensitive = true
}

variable "db_password"{
  description = "database password for stage"
  default = string
  sensitive = true
}

variable "allocated_storage" {
  description = "stage-db-allocated-storage"
  type = number
  default = 10
}

variable "instance_class"{
  description = "stage-db-instance-class"
  type = string
  default = "db.t3.micro"
}