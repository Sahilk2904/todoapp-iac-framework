variable "rgs" {
  type = map(object({
    name       = string
    location   = string
    managed_by = optional(string)
    tags       = optional(map(string))
  }))
}

variable "networks" {}
variable "public-ips" {}
variable "key_vaults" {}
variable "vms" {
  type = map(object({
    nic_name       = string
    location       = string
    rg_name        = string
    vnet_name      = string
    subnet_name    = string
    pip_name       = string
    vm_name        = string
    size           = string
    kv_name        = string
    admin_username = optional(string)
    admin_password = optional(string)
    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
  }))
}






