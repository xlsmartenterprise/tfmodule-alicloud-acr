# Container Registry Enterprise Edition Instance
resource "alicloud_cr_ee_instance" "default" {
  payment_type   = var.payment_type
  period         = var.payment_type == "Subscription" ? var.period : null
  renew_period   = var.renewal_status == "AutoRenewal" ? var.renew_period : null
  renewal_status = var.payment_type == "Subscription" ? var.renewal_status : null
  instance_type  = var.instance_type
  instance_name  = var.instance_name

  # Optional configurations
  custom_oss_bucket      = var.custom_oss_bucket
  default_oss_bucket     = var.default_oss_bucket
  image_scanner          = var.image_scanner
  password               = var.kms_encrypted_password == null ? var.password : null
  kms_encrypted_password = var.kms_encrypted_password
  kms_encryption_context = var.kms_encryption_context
  resource_group_id      = var.resource_group_id
}
