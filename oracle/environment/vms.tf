module "prov_vm" {
  source = "./compute"

  compartment_ocid         = var.compartment_ocid
  tenancy_ocid             = var.tenancy_ocid
  subnet_id                = module.prov_networks.public_subnet_id
  ssh_authorized_keys_path = var.ssh_authorized_keys_path
  
}