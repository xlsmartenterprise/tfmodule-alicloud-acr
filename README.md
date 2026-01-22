# tfmodule-alicloud-acr

Terraform module for creating and managing Alibaba Cloud Container Registry Enterprise Edition (ACR EE) instances. This module provides a simplified interface for deploying container registry instances with support for various instance types, and automatic renewal configurations.

## Features

- Support for Container Registry Enterprise Edition instance types (Basic, Standard, Advanced)
- Only Subscription payment types are supported
- Automatic and manual renewal configuration
- Custom OSS bucket configuration
- Image scanner integration
- KMS encryption support

## Usage

### Basic Example - Subscription Billing
```hcl
module "acr" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-acr"

  instance_name   = "my-registry"
  instance_type   = "Advanced"
  payment_type    = "Subscription"
  period          = 1
  renewal_status  = "ManualRenewal"
  image_scanner   = "ACR"
}
```

### Advanced Example - With Auto Renewal
```hcl
module "acr" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-acr"

  instance_name   = "prod-registry"
  instance_type   = "Advanced"
  payment_type    = "Subscription"
  period          = 12
  renew_period    = 12
  renewal_status  = "AutoRenewal"
  image_scanner   = "ACR"

  resource_group_id = "rg-xxxxxxxxxxxx"
  
  tags = {
    Environment = "Production"
    Project     = "ContainerPlatform"
    ManagedBy   = "Terraform"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| instance_name | The name of the Container Registry instance. A random suffix will be appended automatically | `string` | n/a | yes |
| instance_type | The type of the Container Registry instance. Valid values: `Basic`, `Standard`, `Advanced` | `string` | n/a | yes |
| payment_type | The billing method of the instance. Valid values: `Subscription`, `PayAsYouGo` | `string` | n/a | yes |
| period | The subscription period in months. Valid values: 1-12, 24, 36, 48, 60. Required when payment_type is `Subscription` | `number` | `1` | no |
| renew_period | The renewal period in months. Required when renewal_status is `AutoRenewal` | `number` | `0` | no |
| renewal_status | The renewal status of the instance. Valid values: `AutoRenewal`, `ManualRenewal`, `NotRenewal`. Only applicable when payment_type is `Subscription` | `string` | `"ManualRenewal"` | no |
| custom_oss_bucket | The custom OSS bucket name for storing container images. If not specified, ACR will use the default bucket | `string` | `null` | no |
| default_oss_bucket | Indicates whether to use the default OSS bucket created by ACR | `bool` | `null` | no |
| image_scanner | The image scanner type. Valid values: `ACR` (Alibaba Cloud Scanner). Enables vulnerability scanning for container images | `string` | `null` | no |
| password | The password for accessing the registry. Must be 8-32 characters and contain at least three types: uppercase, lowercase, numbers, and special characters | `string` | `null` | no |
| kms_encrypted_password | The KMS encrypted password for the registry. If specified, `password` will be ignored | `string` | `null` | no |
| kms_encryption_context | The KMS encryption context for decrypting the encrypted password | `map(string)` | `null` | no |
| resource_group_id | The ID of the resource group to which the instance belongs | `string` | `null` | no |
| tags | A mapping of tags to assign to the resource | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| instance_id | The ID of the Container Registry instance |
| instance_name | The name of the Container Registry instance (with random suffix) |
| instance_type | The type of the Container Registry instance |
| payment_type | The billing method of the instance |
| status | The status of the Container Registry instance |
| created_time | The time when the instance was created |
| end_time | The time when the instance expires (for Subscription instances) |
| instance_specification | The specification of the Container Registry instance |
| domains | The domain names of the instance for accessing the registry |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| alicloud | >= 1.120.0 |

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.