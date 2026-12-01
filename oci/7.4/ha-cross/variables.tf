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

# FOS 7.4.13
#BYOL
#X64: ocid1.image.oc1..aaaaaaaafhcjtajej2meec2zg64scsn6fjykmodh2udbufefvl7dah5jaexq
#ARM64: ocid1.image.oc1..aaaaaaaaqmzqwfzp2a2p2hycqsz3wj4j5rntqgfqjpaylwbd5dgakukh6j6q
#
#2core
#X64: ocid1.image.oc1..aaaaaaaaa2vag4cv7deqizwjdbjvxs7fjwwigtqlwy73pshpjgmesc53sjaa
#ARM64: ocid1.image.oc1..aaaaaaaafdd7fl6ldpw6anxcpqycfclrdzuwceelmuirg474bbw6inq3i63q
#
#4core
#X64: ocid1.image.oc1..aaaaaaaamlhh23ucxv64fk6jcxgw3fd3vntbnf5ejxn7sohjxr3a3gb4ru3q
#ARM64: ocid1.image.oc1..aaaaaaaaqzfmefksnykzm7jkcylwf3kyqgwrkw7qhjmgcm3zi6ftdq67isnq
#
#8core
#X64: ocid1.image.oc1..aaaaaaaa2xt7qdeajuxaawkc3pdjzvyzkad2frrjhkr5xpn7hryzl2sn3a3a
#ARM64: ocid1.image.oc1..aaaaaaaa4vxxlw4ecveoyg4z7qzgvpqkifyjmhunvpqpxwf22fyufphor7cq
#
#16core
#X64: ocid1.image.oc1..aaaaaaaanz6dyemjei4slqnsp3zl4hfab7tvgw2dxowifzt2qc53ds7j5e3q
#ARM64: ocid1.image.oc1..aaaaaaaanqrlexp7zha6hq5npq4gsstvjauklmhsrr4egz5tnps5b7mp5l5q
#
#24core
#X64: ocid1.image.oc1..aaaaaaaa3i4rspar73qxh6u2zqcu6acvsnuwgwpmsmar2nqbyo2xpmyza3ma
#ARM64: ocid1.image.oc1..aaaaaaaa5yw6cobjg5kafy3wd4bbwwo7irxh2th7qxsngzagbjafagyuedbq

// Image
variable "mp_listing_resource_id" {
  default = "ocid1.image.oc1..aaaaaaaamlhh23ucxv64fk6jcxgw3fd3vntbnf5ejxn7sohjxr3a3gb4ru3q" //x86
  //   default = "ocid1.image.oc1..aaaaaaaaqzfmefksnykzm7jkcylwf3kyqgwrkw7qhjmgcm3zi6ftdq67isnq"
}

// Version
variable "mp_listing_resource_version" {
  default = "7.4.13_(_X64_)"
  //  default = "7.4.13_(_ARM64_)"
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
