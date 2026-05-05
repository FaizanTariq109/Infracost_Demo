# ─────────────────────────────────────────────
# variables.tf
# ─────────────────────────────────────────────
# All configurable values are defined here.
# This keeps main.tf clean and makes it easy
# to change settings without touching the core
# infrastructure logic.

variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "Amazon Machine Image ID for the EC2 instance (Amazon Linux 2 in us-east-1)"
  type        = string
  default     = "ami-0c02fb55956c7d316"
}

variable "instance_type" {
  description = "EC2 instance type. Change to t3.medium to see cost difference in Infracost"
  type        = string
  default     = "t3.micro"
  # Try changing this to "t3.medium" and re-running:
  #   infracost breakdown --path .
  # You will see the monthly cost jump in the output.
}

variable "bucket_name" {
  description = "S3 bucket name — must be globally unique"
  type        = string
  default     = "devops-infracost-demo-bucket-faizan"
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_storage_gb" {
  description = "Allocated storage for the RDS instance in GB"
  type        = number
  default     = 20
}

variable "db_password" {
  description = "Master password for the RDS instance"
  type        = string
  sensitive   = true
  default     = "Demo1234!"
  # In a real project, never hardcode passwords.
  # Use environment variables or AWS Secrets Manager.
}
