locals {
  ssh_key = file(var.ssh_authorized_keys_path)
}

data "oci_identity_availability_domains" "ads" {
  compartment_id = var.tenancy_ocid
}

# Fetch the latest Oracle Linux 8 image compatible with ARM (A1.Flex)
data "oci_core_images" "arm_images" {
  compartment_id           = var.compartment_ocid
  operating_system         = "Oracle Linux"
  operating_system_version = "8"
  shape                    = "VM.Standard.A1.Flex"
  sort_by                  = "TIMECREATED"
  sort_order               = "DESC"
}


# Create 3 ARM-based VMs using the Always Free A1 Flex shape
resource "oci_core_instance" "arm_nodes" {
  count               = 3
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[var.ad_index % length(data.oci_identity_availability_domains.ads.availability_domains)].name
  compartment_id      = var.compartment_ocid
  display_name        = "arm-node-${count.index + 1}"
  shape               = "VM.Standard.A1.Flex"

  shape_config {
    ocpus         = var.instance_ocpus
    memory_in_gbs = var.instance_memory_in_gbs
  }

  source_details {
    source_type             = "image"
    source_id               = data.oci_core_images.arm_images.images[0].id
    boot_volume_size_in_gbs = var.boot_volume_size_in_gbs
  }

  metadata = {
    ssh_authorized_keys = local.ssh_key
  }

  preserve_boot_volume = false

  create_vnic_details {
    assign_public_ip = true
    subnet_id        = var.subnet_id
    hostname_label   = "arm-node-${count.index + 1}"
  }

  timeouts {
    create = "15m"
  }
}
