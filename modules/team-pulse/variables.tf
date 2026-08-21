## ─── AWS Global Variables ───────────────────────────────────────────────────

variable "aws_region" {
  description = "The AWS region where resources will be deployed."
  type        = string
}

variable "aws_profile" {
  description = "The AWS profile used for deployment authentication."
  type        = string
}

variable "subnet_id" {
  description = "The VPC Subnet ID for Lambda VPC configuration."
  type        = string
}

variable "security_group_id" {
  description = "The Security Group ID for Lambda VPC configuration."
  type        = string
}

## ─── S3 Storage Variables ───────────────────────────────────────────────────

variable "image_bucket" {
  description = "The S3 bucket containing the images to be sent."
  type        = string
}

variable "image_prefix" {
  description = "The S3 folder prefix where images are located."
  type        = string
  default     = ""
}

## ─── Google API Variables ──────────────────────────────────────────
variable "google_token_json" {
  description = "The Google OAuth token JSON string with Google Chat scopes."
  type        = string
  sensitive   = true
}

### pulse scheduler
variable "function_cron" {
  description = "The cron expression for Gmail Lambda execution."
  type        = string
}

## ─── Google Chat Module Variables ──────────────────────────────────────────

variable "gchat_function_name" {
  description = "The Lambda function name for Google Chat automation."
  type        = string
}

variable "gchat_space_name" {
  description = "The Google Chat space resource name (e.g., spaces/AAAAxxxx)."
  type        = string
}

variable "gchat_image_index_ssm_param" {
  description = "The SSM Parameter Store name for tracking the Google Chat image index."
  type        = string
}

variable "gchat_message_text" {
  description = "The text message to accompany the image in Google Chat."
  type        = string
  default     = ""
}

## ─── Gmail Email Module Variables ──────────────────────────────────────────

variable "email_function_name" {
  description = "The Lambda function name for Gmail email automation."
  type        = string
}


variable "email_destination" {
  description = "The recipient email address for Gmail notifications."
  type        = string
}

variable "email_image_index_ssm_param" {
  description = "The SSM Parameter Store name for tracking the Gmail image index."
  type        = string
}

variable "email_body_text" {
  description = "The static body text for the automated email."
  type        = string
  default     = ""
}
