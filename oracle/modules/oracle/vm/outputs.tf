output "instance_ids" {
  description = "OCIDs of the ARM instances"
  value       = oci_core_instance.arm_nodes[*].id
}

output "instance_public_ips" {
  description = "Public IPs of the ARM instances"
  value       = oci_core_instance.arm_nodes[*].public_ip
}

output "instance_private_ips" {
  description = "Private IPs of the ARM instances"
  value       = oci_core_instance.arm_nodes[*].private_ip
}

output "instance_display_names" {
  description = "Display names of the ARM instances"
  value       = oci_core_instance.arm_nodes[*].display_name
}