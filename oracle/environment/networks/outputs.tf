output "public_subnet_id" {
  value = module.oci_network.public_subnet_id
}

# optional: forward other things you’ll need later
# output "vcn_id" {
#   value = module.oci_network.vcn_id
# }
