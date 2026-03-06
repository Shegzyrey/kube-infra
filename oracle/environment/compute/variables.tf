variable "compartment_ocid" {
  description = "Compartment's OCID where VCN will be created. "
}

variable "tenancy_ocid" {
  description = "Tenancy's OCID"
}
variable "subnet_id" {
  description = "Subnet Id from networks"
  type = string
}
variable "ssh_authorized_keys_path" {
  description = "Public SSH keys path to be included in the ~/.ssh/authorized_keys file for the default user on the instance."
  # default     = ""
  type = string
}