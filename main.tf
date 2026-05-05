# ─────────────────────────────────────────────
# Provider Configuration
# ─────────────────────────────────────────────
# We tell Terraform we are using AWS and which region
# to deploy resources in. The region is pulled from
# variables.tf so it can be changed easily.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}


# ─────────────────────────────────────────────
# EC2 Instance (Web Server)
# ─────────────────────────────────────────────
# This simulates a basic application server.
# t3.micro is free-tier eligible but we also
# define a t3.medium option in variables to
# show how instance size affects monthly cost.

resource "aws_instance" "web_server" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name    = "devops-web-server"
    Project = "infracost-demo"
    Owner   = "Faizan-Geeti"
  }
}


# ─────────────────────────────────────────────
# S3 Bucket (Static File Storage)
# ─────────────────────────────────────────────
# S3 is used to store static files, logs, or
# backups. On its own it costs very little, but
# when combined with other resources it adds up.
# Infracost will show us the per-GB cost.

resource "aws_s3_bucket" "storage" {
  bucket = var.bucket_name

  tags = {
    Name    = "devops-storage"
    Project = "infracost-demo"
  }
}

# Block all public access to the bucket — best practice
resource "aws_s3_bucket_public_access_block" "storage_acl" {
  bucket = aws_s3_bucket.storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


# ─────────────────────────────────────────────
# RDS MySQL Database
# ─────────────────────────────────────────────
# This is where costs start to get noticeable.
# Even a small db.t3.micro RDS instance runs
# ~$15-25/month. Infracost will catch this and
# show the breakdown clearly before we deploy.

resource "aws_db_instance" "database" {
  identifier        = "devops-demo-db"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = var.db_instance_class
  allocated_storage = var.db_storage_gb
  db_name           = "appdb"
  username          = "admin"
  password          = var.db_password
  skip_final_snapshot = true

  tags = {
    Name    = "devops-demo-db"
    Project = "infracost-demo"
  }
}
