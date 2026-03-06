variable "ssh_authorized_keys_path" {
  description = "Public SSH keys path to be included in the ~/.ssh/authorized_keys file for the default user on the instance."
  type        = string
}

variable "compartment_ocid" {
  description = "Compartment's OCID where VCN will be created."
  type        = string
}

variable "subnet_id" {
  description = "Subnet Id from networks"
  type        = string
}

variable "tenancy_ocid" {
  description = "Tenancy's OCID"
  type        = string
}

variable "ad_index" {
  description = "Availability Domain index to deploy instances"
  type        = number
  default     = 0
}

variable "instance_ocpus" {
  description = "Number of OCPUs per ARM instance"
  type        = number
  default     = 1
}

variable "instance_memory_in_gbs" {
  description = "Memory in GBs per ARM instance"
  type        = number
  default     = 1 # 6
}

variable "boot_volume_size_in_gbs" {
  description = "Boot volume size in GBs"
  type        = number
  default     = 50
}