variable "aws_region" {
  description = "AWS Region for bootstrap resources"
  type        = string
  default     = "us-east-1"

  validation {
    condition     = contains(["us-east-1"], var.aws_region)
    error_message = "Only us-east-1 is supported for this project."
  }
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "terraform-self-service-platform"
}

variable "owner" {
  description = "Platform team owner"
  type        = string
  default     = "Platform-Team"
}