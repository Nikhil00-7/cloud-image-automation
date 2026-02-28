variable "function_name" {
  type = string
  default = "image-processing-function"
}
variable "environment" {
   type = string
   default = "dev"
}
variable "project_name" {
  type = string
  default = "image-processing"
}

variable "lambda_function_name" {
 type =string 
 default = "image-processing-function"
}

variable "region" {
   type = string 
   default = "us-east-1"
}
variable "endpoint" {
   type = string
   default = ""
}