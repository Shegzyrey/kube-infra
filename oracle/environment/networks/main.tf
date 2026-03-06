module "oci_network" {
    source = "../../modules/oracle/vnc"

    tenancy_ocid = var.tenancy_ocid
    compartment_ocid = var.compartment_ocid
}