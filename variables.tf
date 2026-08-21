## ─── Autenticação AWS e Rede (Compartilhados) ──────────────────────────────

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

## ─── Armazenamento S3 e Autenticação Google (Compartilhados) ───────────────

variable "image_bucket" {
  description = "The S3 bucket containing the images to be sent."
  type        = string
}

variable "google_token_json" {
  description = "The Google OAuth token JSON string with unified Chat and Gmail scopes."
  type        = string
  sensitive   = true
}

## ─── Pulse LGPD ────────────────────────────────────────────────────────────

variable "image_prefix_lgpd" {
  description = "The S3 directory prefix for LGPD images."
  type        = string
  default     = ""
}

variable "function_cron_lgpd" {
  description = "The cron expression for LGPD scheduler execution."
  type        = string
}

variable "gchat_function_name_lgpd" {
  description = "The Lambda function name for Google Chat LGPD automation."
  type        = string
}

variable "gchat_space_name_lgpd" {
  description = "The Google Chat space resource name for LGPD."
  type        = string
}

variable "gchat_image_index_ssm_param_lgpd" {
  description = "The SSM Parameter Store name for tracking the Google Chat LGPD image index."
  type        = string
}

variable "gchat_message_text_lgpd" {
  description = "The text message to accompany the LGPD image in Google Chat."
  type        = string
  default     = ""
}

variable "email_function_name_lgpd" {
  description = "The Lambda function name for Gmail LGPD automation."
  type        = string
}

variable "email_destination_lgpd" {
  description = "The recipient email address for LGPD Gmail notifications."
  type        = string
}

variable "email_image_index_ssm_param_lgpd" {
  description = "The SSM Parameter Store name for tracking the Gmail LGPD image index."
  type        = string
}

variable "email_body_text_lgpd" {
  description = "The static body text for the LGPD automated email."
  type        = string
  default     = ""
}

## ─── Pulse Notebooks ───────────────────────────────────────────────────────

variable "image_prefix_notebooks" {
  description = "The S3 directory prefix for Notebooks images."
  type        = string
  default     = ""
}

variable "function_cron_notebooks" {
  description = "The cron expression for Notebooks scheduler execution."
  type        = string
}

variable "gchat_function_name_notebooks" {
  description = "The Lambda function name for Google Chat Notebooks automation."
  type        = string
}

variable "gchat_space_name_notebooks" {
  description = "The Google Chat space resource name for Notebooks."
  type        = string
}

variable "gchat_image_index_ssm_param_notebooks" {
  description = "The SSM Parameter Store name for tracking the Google Chat Notebooks image index."
  type        = string
}

variable "gchat_message_text_notebooks" {
  description = "The text message to accompany the Notebooks image in Google Chat."
  type        = string
  default     = ""
}

variable "email_function_name_notebooks" {
  description = "The Lambda function name for Gmail Notebooks automation."
  type        = string
}

variable "email_destination_notebooks" {
  description = "The recipient email address for Notebooks Gmail notifications."
  type        = string
}

variable "email_image_index_ssm_param_notebooks" {
  description = "The SSM Parameter Store name for tracking the Gmail Notebooks image index."
  type        = string
}

variable "email_body_text_notebooks" {
  description = "The static body text for the Notebooks automated email."
  type        = string
  default     = ""
}
