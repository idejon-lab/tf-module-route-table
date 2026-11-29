<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0, < 2.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_route_table.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/route_table) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_context"></a> [context](#input\_context) | Existing resource group placement and caller-owned tags. | `object({ resource_group_name = string, location = string, tags = map(string) })` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Caller-selected resource name; never silently truncated. | `string` | n/a | yes |
| <a name="input_next_hop_ip"></a> [next\_hop\_ip](#input\_next\_hop\_ip) | Existing NVA IPv4 address. | `string` | n/a | yes |
| <a name="input_routes"></a> [routes](#input\_routes) | Routes keyed by stable names. | `map(object({ prefix = string }))` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | n/a |
<!-- END_TF_DOCS -->