variable "log_alerts_topic_arn" {
  type = string 
}

variable "function_name" {
  type = string
}

variable "namespace" {
   type = string
}

variable "large_image_error_metric" {
   type = string
}

variable "log_name" {
   type = string
}

variable "critical_error" {
   type = string 
}

variable "s3_permission_error_metric" {
   type = string
}

variable "pil_error_metric" {
 type = string  
}

variable "memory_error_metric" {
  type = string
}

variable "timeout_error_metric" {
   type =string
}

variable "critical_error_metric" {
   type = string
}

variable "region"{
   type = string 
}