variable "instance_type" {
   description = "prod-launch-template-instance-type"
   type = string
   default = "t3.medium"
}

variable "min_size" {
  description = "prod-asg-min-no-of-instances-in-asg"
  type = number
  default = 2
}

variable "max_size" {
  description = "prod-asg-max-no-of-instances-in-asg"
  type = number
  default = 3
}