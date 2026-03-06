module "prov_networks" {
  source = "./networks"

  compartment_ocid = var.compartment_ocid
  tenancy_ocid     = var.tenancy_ocid
}