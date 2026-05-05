# ─────────────────────────────────────────────
# outputs.tf
# ─────────────────────────────────────────────
# Outputs let us see important values after
# Terraform applies the configuration. These
# are printed in the terminal and can also be
# used by other Terraform modules.

output "ec2_instance_id" {
  description = "The ID of the created EC2 instance"
  value       = aws_instance.web_server.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.web_server.public_ip
}

output "s3_bucket_name" {
  description = "Name of the created S3 bucket"
  value       = aws_s3_bucket.storage.bucket
}

output "rds_endpoint" {
  description = "Connection endpoint for the RDS database"
  value       = aws_db_instance.database.endpoint
  sensitive   = true
}
