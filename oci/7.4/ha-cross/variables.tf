// OCI configuration
variable "tenancy_ocid" {}
variable "user_ocid" {}
variable "private_key_path" {}
variable "fingerprint" {}
variable "compartment_ocid" {}
variable "region" {}

//BYOL  ocid1.appcataloglisting.oc1..aaaaaaaam7ewzrjbltqiarxukuk72v2lqkdtpqtwxqpszqqvrm7likfnpt5q
//2 OCPU   ocid1.appcataloglisting.oc1..aaaaaaaaif6zctibx6njnmob2a23l5if7voquhgsfqxi2ftog2yy3jxmuaba
//4 core ocid1.appcataloglisting.oc1..aaaaaaaabepjdf2sw2jkr77a7zrbog7ukzxepoexzgkoyvbw2j2jn7l4y7lq
//8 OCPU   ocid1.appcataloglisting.oc1..aaaaaaaa6e3iscizq3p24bfb5nr4wxsxzc3s6mzpekxgv7f2kse35akhg45q
//16 OCPU   ocid1.appcataloglisting.oc1..aaaaaaaawyxdympmdyxagwj2kr77zybopywouiivxd7vxfttwftkvnw2lqla
//24 core ocid1.appcataloglisting.oc1..aaaaaaaamc75m7b3rukv6vd573mdrdqnlqabrbhmz5fggvvtalq3ckfl3zqa

variable "mp_listing_id" {
  default = "ocid1.appcataloglisting.oc1..aaaaaaaabepjdf2sw2jkr77a7zrbog7ukzxepoexzgkoyvbw2j2jn7l4y7lq" //
}

# FOS 7.2.14
#BYOL
#X64: ocid1.image.oc1..aaaaaaaaigwkmtbkeozmnq6c2bb4fuuccs5aghns73txo53dtfliw4id3xaq
#ARM64: ocid1.image.oc1..aaaaaaaapn7rgcp4vguayx7m4ibaxzfy5prwzqaar53xckznbw6imdmjm2fa
#
#2core
#X64: ocid1.image.oc1..aaaaaaaar5sjiioof6eoaivgvrojtz2m2dn4ajb6q67h57ainvqk5jhc6yfa
#ARM64: ocid1.image.oc1..aaaaaaaaa7kst4as5cagwprl66vbjgna77wouqhfccs2rxosadz6x62wnboa
#
#4core
#X64: ocid1.image.oc1..aaaaaaaa2ubrwarvccqmvm6bb7xyrzldwixcbkupryfy3wgr3v7p4mczkj2q
#ARM64: ocid1.image.oc1..aaaaaaaa6qtboakhr7q4nsbaila7hbqicapucmcvn47ptxnv2p2vne63w2ma
#
#8core
#X64: ocid1.image.oc1..aaaaaaaaer52yepttdpgw2vmfmv7xcyqvpqy6jyjkcniioexr5l7tar26mca
#ARM64: ocid1.image.oc1..aaaaaaaau2qq7l73vdnfifriihy2uc35o6chgijdo4cvuwpxxbpf3xnyxtza
#
#16core
#X64: ocid1.image.oc1..aaaaaaaaga3ml7doluuk63peihc3dwndvk2iuaz3ooiicezcpvmmzq7kngea
#ARM64: ocid1.image.oc1..aaaaaaaacdttoetjj3atsua7rurvew3ozcefctoq6yvfqw5p5bk7va6lob3q
#
#
#24core
#X64: ocid1.image.oc1..aaaaaaaa3zux6fjj7r4wia3jkkxdln42bd2bw3sbvm3cjbf5k2pqrbmmrxxa
#ARM64: ocid1.image.oc1..aaaaaaaasxn27d65rfkhckak6wqnzd2ni65uuavjxc3acrnxgqxu7ldqujda

// Image
variable "mp_listing_resource_id" {
  default = "ocid1.image.oc1..aaaaaaaa2ubrwarvccqmvm6bb7xyrzldwixcbkupryfy3wgr3v7p4mczkj2q" //x86
//     default = "ocid1.image.oc1..aaaaaaaa6qtboakhr7q4nsbaila7hbqicapucmcvn47ptxnv2p2vne63w2ma"
}

// Version
variable "mp_listing_resource_version" {
  default = "7.2.14_(_X64_)"
//    default = "7.2.14_(_ARM64_)"
}

// Cert use for SDN Connector setting
variable "cert" {
  type    = string
  default = "Fortinet_Factory"
}

// Environment configuration
variable "vcn_cidr" {
  type    = string
  default = "10.1.0.0/16"
}

variable "mgmt_subnet_cidr" {
  type    = string
  default = "10.1.0.0/24"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.1.1.0/24"
}

variable "trust_subnet_cidr" {
  type    = string
  default = "10.1.2.0/24"
}

variable "hasync_subnet_cidr" {
  type    = string
  default = "10.1.3.0/24"
}

variable "mgmt_subnet_cidr_ad2" {
  type    = string
  default = "10.1.10.0/24"
}

variable "public_subnet_cidr_ad2" {
  type    = string
  default = "10.1.11.0/24"
}

variable "trust_subnet_cidr_ad2" {
  type    = string
  default = "10.1.12.0/24"
}

variable "hasync_subnet_cidr_ad2" {
  type    = string
  default = "10.1.13.0/24"
}

// private ip for active fgt on mgmt subnet
variable "mgmt_private_ip_active" {
  type    = string
  default = "10.1.0.3"
}

// private ip for passive fgt on mgmt subnet
variable "mgmt_private_ip_passive" {
  type    = string
  default = "10.1.10.4"
}


// private ip for active fgt for public subnet
variable "public_private_ip_active" {
  type    = string
  default = "10.1.1.3"
}

// private ip for acitve fgt's secondary ip, this is use for floating for failover
variable "public_private_ip_floating" {
  type    = string
  default = "10.1.1.4"
}

// private ip for passive fgt on public subnet
variable "public_private_ip_passive" {
  type    = string
  default = "10.1.11.5"
}


// private ip for active fgt on trust subnet
variable "trust_private_ip_active" {
  type    = string
  default = "10.1.2.3"
}

// private ip for active fgt's secondary ip on trust subnet for floating
variable "trust_private_ip_floating" {
  type    = string
  default = "10.1.2.4"
}

// private ip for passive fgt's primary ip on trust subnet
variable "trust_private_ip_passive" {
  type    = string
  default = "10.1.12.5"
}

// private ip for active fgt on hbdev
variable "hasync_private_ip_active" {
  type    = string
  default = "10.1.3.3"
}

// private ip for passive fgt on hbdev
variable "hasync_private_ip_passive" {
  type    = string
  default = "10.1.13.4"
}

// netmask for the subnets
variable "mgmt_private_mask" {
  type    = string
  default = "255.255.255.0"
}

variable "public_private_mask" {
  type    = string
  default = "255.255.255.0"
}

variable "trust_private_mask" {
  type    = string
  default = "255.255.255.0"
}

variable "hasync_private_mask" {
  type    = string
  default = "255.255.255.0"
}

// instance cpu
variable "instance_cpu" {
  type    = string
  default = "4"
}

// instance memory
variable "instance_memory" {
  type    = string
  default = "8"
}

// instance shape
// "VM.Standard.E4.Flex" //x86
// "VM.Standard.A1.Flex" //arm
variable "instance_shape" {
  type    = string
  default = "VM.Standard.E4.Flex" //x86
}

# Choose an Availability Domain (1,2,3)
variable "availability_domain" {
  type    = string
  default = "1"
}

variable "availability_domain2" {
  type    = string
  default = "2"
}

variable "volume_size" {
  type    = string
  default = "50" //GB; you can modify this, can't less than 50
}

// Bootstrap for the active fgt
variable "bootstrap-active" {
  // Change to your own path
  type    = string
  default = "config-active.conf"
}

// Bootstrap for the passive fgt
variable "bootstrap-passive" {
  // Change to your own path
  type    = string
  default = "config-passive.conf"
}

// license file for the active fgt
variable "license" {
  // Change to your own path
  type    = string
  default = "license.lic"
}

// license file for the passive fgt
variable "license2" {
  // Change to your own path
  type    = string
  default = "license2.lic"
}
