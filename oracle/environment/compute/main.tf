module "oracle_vm" {
    source = "../../modules/oracle/vm"

    compartment_ocid = var.compartment_ocid
    subnet_id = var.subnet_id
    tenancy_ocid = var.tenancy_ocid
    ssh_authorized_keys_path = var.ssh_authorized_keys_path
}
