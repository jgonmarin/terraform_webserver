variable "aws_region" {
    description = "AWS Region where the resources will be deployed"
    type        = string
    default     = "us-east-1" 
}

variable "bucket_name" {
    description = "S3 bucket"
    type        = string
    default     = "final-tf-assigment-bucket-jg"
}

variable "project_tag" {
    description = "Project identifier label"
    type        = string
    default     = "StaticWebsiteProject"
}