variable "instance_type" {
  description = "stage-launch-template-instance-type"
  type = string
  default = "t3.micro"
}

variable "min_size" {
  description = "stage-min-no-of-instances-in-asg"
  type = number
  default = 2
}

variable "max_size" {
  description = "stage-max-no-of-instances-in-asg"
  type = number
  default = 3
}