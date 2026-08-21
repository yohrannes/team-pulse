module "gchat_scheduler" {
  source = "git::https://github.com/yohrannes/terraform-aws-gchat-scheduler.git?ref=v0.0-beta"

  aws_region            = var.aws_region
  aws_profile           = var.aws_profile
  function_name         = var.gchat_function_name
  function_cron         = var.function_cron
  subnet-id             = var.subnet_id
  security-group-id     = var.security_group_id
  google_token_json     = var.google_token_json
  space_name            = var.gchat_space_name
  image_bucket          = var.image_bucket
  image_prefix          = var.image_prefix
  image_index_ssm_param = var.gchat_image_index_ssm_param
  message_text          = var.gchat_message_text
}

module "email_scheduler" {
  source = "git::https://github.com/yohrannes/terraform-aws-email-scheduler.git?ref=v0.1-beta"

  aws_region            = var.aws_region
  aws_profile           = var.aws_profile
  function_name         = var.email_function_name
  function_cron         = var.function_cron
  subnet-id             = var.subnet_id
  security-group-id     = var.security_group_id
  google_token_json     = var.google_token_json
  destination_email     = var.email_destination
  image_bucket          = var.image_bucket
  image_prefix          = var.image_prefix
  image_index_ssm_param = var.email_image_index_ssm_param
  email_body_text       = var.email_body_text
}
