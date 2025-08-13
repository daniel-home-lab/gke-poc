<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_google"></a> [google](#requirement\_google) | 6.47.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_google"></a> [google](#provider\_google) | 6.47.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [google_compute_firewall.fw_allow_ssh_personal](https://registry.terraform.io/providers/hashicorp/google/6.47.0/docs/resources/compute_firewall) | resource |
| [google_compute_network.vpc_gke](https://registry.terraform.io/providers/hashicorp/google/6.47.0/docs/resources/compute_network) | resource |
| [google_compute_subnetwork.subnet_gke_milano](https://registry.terraform.io/providers/hashicorp/google/6.47.0/docs/resources/compute_subnetwork) | resource |
| [google_container_cluster.gke_main](https://registry.terraform.io/providers/hashicorp/google/6.47.0/docs/resources/container_cluster) | resource |
| [google_container_node_pool.gke_main_pool](https://registry.terraform.io/providers/hashicorp/google/6.47.0/docs/resources/container_node_pool) | resource |
| [google_service_account.gke_node_sa](https://registry.terraform.io/providers/hashicorp/google/6.47.0/docs/resources/service_account) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_gcp_project_id"></a> [gcp\_project\_id](#input\_gcp\_project\_id) | GCP project ID | `string` | n/a | yes |
| <a name="input_node_machine_type"></a> [node\_machine\_type](#input\_node\_machine\_type) | Machine type for GKE node pool | `string` | n/a | yes |
| <a name="input_project_name"></a> [project\_name](#input\_project\_name) | Logical name for the project/application | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | Default region for resources | `string` | n/a | yes |
| <a name="input_zone"></a> [zone](#input\_zone) | Default zone for resources | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_gke_cluster_endpoint"></a> [gke\_cluster\_endpoint](#output\_gke\_cluster\_endpoint) | Endpoint for the GKE cluster API |
| <a name="output_gke_master_version"></a> [gke\_master\_version](#output\_gke\_master\_version) | Master version of the GKE cluster |
| <a name="output_gke_network_name"></a> [gke\_network\_name](#output\_gke\_network\_name) | Name of the VPC network used for GKE |
<!-- END_TF_DOCS -->