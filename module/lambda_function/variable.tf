variable "lambda_function_name" {
   type = string 
}

variable "handler" {
    type = string 
    description = "Lambda habdler"
}

 variable "runtime" {
   type = string
   description = "Lambda Function Runtime"
 }

variable "filename"{
    type = string
    description = "Lambda function filename"
}

variable "timeout" {
    type = number
  description = "Lambda Funciton timeout"
  default = 300
} 

variable "memory_size"{
  type = number 
   description = "Lambda function memory size"
   default = 512
}

variable "environment" {
  type = map(any)
  description = "Environment variables map to merge into lambda environment"
  default = {}
}

variable "layers" {
  type = list(string)
  description = "List of layer ARNs to attach to the Lambda"
  default = []
}

variable "source_bucket_arn" {
  type = string
  description = "ARN of the source S3 bucket for permitting GetObject"
  default = ""
}

variable "destination_bucket_arn" {
  type = string
  description = "ARN of the destination S3 bucket for permitting PutObject"
  default = ""
}

variable "destination_bucket" {
  type = object({
    name = string
    id   = string
  })
  description = "Destination S3 bucket object with name and id"
}

