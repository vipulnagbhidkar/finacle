variable "resource_group_name" {
    type = string
}
variable "vnetname" {
    type = string
}
variable "subnetname"{
    type = string
}
variable "address_prefixes" {
    type = list(string)
}