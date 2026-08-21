module "team_pulse_lgpd" {
    source = "./modules/team-pulse"
    ## ─── Autenticação AWS e Rede (Compartilhados) ──────────────────────────────
    aws_region        = var.aws_region
    aws_profile       = var.aws_profile
    subnet_id         = var.subnet_id
    security_group_id = var.security_group_id
    ## ─── Armazenamento S3 (Compartilhado) ──────────────────────────────────────
    image_bucket = var.image_bucket
    image_prefix = var.image_prefix_lgpd ### CHECK

    ## ─── Autenticação com API do google ────────────────────────────────────────
    google_token_json = var.google_token_json

    ## ─── Scheduler ─────────────────────────────────────────
    function_cron         = var.function_cron_lgpd
    
    ## ─── Módulo: Google Chat Scheduler ─────────────────────────────────────────
    gchat_function_name         = var.gchat_function_name_lgpd
    gchat_space_name            = var.gchat_space_name_lgpd
    gchat_image_index_ssm_param = var.gchat_image_index_ssm_param_lgpd
    gchat_message_text          = var.gchat_message_text_lgpd
  
    ## ─── Módulo: Gmail Email Scheduler ─────────────────────────────────────────
    email_function_name         = var.email_function_name_lgpd
    email_destination           = var.email_destination_lgpd
    email_image_index_ssm_param = var.email_image_index_ssm_param_lgpd
    email_body_text             = var.email_body_text_lgpd
}

module "team_pulse_notebooks" {
    source = "./modules/team-pulse"
    ## ─── Autenticação AWS e Rede (Compartilhados) ──────────────────────────────
    aws_region        = var.aws_region
    aws_profile       = var.aws_profile
    subnet_id         = var.subnet_id
    security_group_id = var.security_group_id
    ## ─── Armazenamento S3 (Compartilhado) ──────────────────────────────────────
    image_bucket = var.image_bucket
    image_prefix = var.image_prefix_notebooks

    ## ─── Autenticação com API do google ────────────────────────────────────────
    google_token_json = var.google_token_json

    ## ─── Scheduler ─────────────────────────────────────────
    function_cron         = var.function_cron_notebooks
    
    ## ─── Módulo: Google Chat Scheduler ─────────────────────────────────────────
    gchat_function_name         = var.gchat_function_name_notebooks
    gchat_space_name            = var.gchat_space_name_notebooks
    gchat_image_index_ssm_param = var.gchat_image_index_ssm_param_notebooks
    gchat_message_text          = var.gchat_message_text_notebooks
  
    ## ─── Módulo: Gmail Email Scheduler ─────────────────────────────────────────
    email_function_name         = var.email_function_name_notebooks
    email_destination           = var.email_destination_notebooks
    email_image_index_ssm_param = var.email_image_index_ssm_param_notebooks
    email_body_text             = var.email_body_text_notebooks
}