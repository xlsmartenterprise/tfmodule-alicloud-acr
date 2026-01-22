output "instance_id" {
  description = "The ID of the Container Registry instance. Use this ID to reference the instance in other resources or modules"
  value       = alicloud_cr_ee_instance.default.id
}

output "instance_type" {
  description = "The type of the Container Registry instance (Basic, Standard, or Advanced)"
  value       = alicloud_cr_ee_instance.default.instance_type
}

output "payment_type" {
  description = "The billing method of the instance (Subscription or PayAsYouGo)"
  value       = alicloud_cr_ee_instance.default.payment_type
}

output "status" {
  description = "The status of the Container Registry instance. Possible values: PENDING (being created), RUNNING (operational), EXPIRED (subscription expired), DISABLED (disabled)"
  value       = alicloud_cr_ee_instance.default.status
}


output "renewal_status" {
  description = "The renewal status of the instance (AutoRenewal, ManualRenewal, or NotRenewal). Only applicable for Subscription instances"
  value       = alicloud_cr_ee_instance.default.renewal_status
}

output "period" {
  description = "The subscription period in months. Only applicable for Subscription instances"
  value       = alicloud_cr_ee_instance.default.period
}

output "renew_period" {
  description = "The renewal period in months configured for automatic renewal. Only applicable when renewal_status is AutoRenewal"
  value       = alicloud_cr_ee_instance.default.renew_period
}
