variable "instance_name" {
  description = "The name of the Container Registry instance. A random suffix will be appended automatically to ensure uniqueness"
  type        = string
}

variable "instance_type" {
  description = "The type of the Container Registry instance. Valid values: Basic, Standard, Advanced. Advanced is recommended for production environments with full features including security scanning and geo-replication"
  type        = string

  validation {
    condition     = contains(["Basic", "Standard", "Advanced"], var.instance_type)
    error_message = "Instance type must be one of: Basic, Standard, Advanced."
  }
}

variable "payment_type" {
  description = "The billing method of the instance. Valid values: Subscription (prepaid)."
  type        = string
  default     = "Subscription"
}

variable "period" {
  description = "The subscription period in months. Valid values: 1-12, 24, 36, 48, 60. Only applicable when payment_type is Subscription. Default is 1 month"
  type        = number
  default     = 1
}

variable "renew_period" {
  description = "The renewal period in months. Required when renewal_status is AutoRenewal. Valid values: 1-12, 24, 36, 48, 60. Default is 0 (no auto renewal)"
  type        = number
  default     = 0

}

variable "renewal_status" {
  description = "The renewal status of the instance. Valid values: AutoRenewal (automatically renew before expiration), ManualRenewal (manual renewal required)."
  type        = string
  default     = "ManualRenewal"
}

variable "custom_oss_bucket" {
  description = "The custom OSS bucket name for storing container images. If not specified, ACR will create and use a default bucket. The bucket must be in the same region as the ACR instance"
  type        = string
  default     = null
}

variable "default_oss_bucket" {
  description = "Indicates whether to use the default OSS bucket created by ACR. If true, ACR automatically creates an OSS bucket for storing images"
  type        = bool
  default     = null
}

variable "image_scanner" {
  description = "The image scanner type for vulnerability scanning. Valid values: ACR (Alibaba Cloud Scanner). This feature is only available for Advanced instance type and enables automated security scanning of container images"
  type        = string
  default     = null
}

variable "password" {
  description = "The password for accessing the registry. Must be 8-32 characters and contain at least three of the following: uppercase letters, lowercase letters, numbers, and special characters. If kms_encrypted_password is specified, this will be ignored"
  type        = string
  default     = null
  sensitive   = true
}

variable "kms_encrypted_password" {
  description = "The KMS encrypted password for the registry. If specified, the password parameter will be ignored. Use this for enhanced security by storing encrypted passwords in KMS"
  type        = string
  default     = null
  sensitive   = true
}

variable "kms_encryption_context" {
  description = "The KMS encryption context used for decrypting the encrypted password. Required when kms_encrypted_password is specified. This is a map of key-value pairs used as additional authentication data"
  type        = map(string)
  default     = null
}

variable "resource_group_id" {
  description = "The ID of the resource group to which the instance belongs. This helps organize and manage resources by grouping them logically"
  type        = string
  default     = null
}
