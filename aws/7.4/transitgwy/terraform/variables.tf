##############################################################################################################
#
# FortiGate Terraform deployment
# Active Passive High Availability MultiAZ with AWS Transit Gateway with VPC standard attachment -
#
##############################################################################################################

# Access and secret keys to your environment
variable "access_key" {}
variable "secret_key" {}

# Uncomment if using AWS SSO:
# variable "token"      {}

# Prefix for all resources created for this deployment in AWS
variable "tag_name_prefix" {
  description = "Provide a common tag prefix value that will be used in the name tag for all resources"
  default     = "TGW"
}

variable "tag_name_unique" {
  description = "Provide a unique tag prefix value that will be used in the name tag for each modules resources"
  default     = "terraform"
}

//license files for the two fgts
variable "licenses" {
  // Change to your own byol license files
  type    = list(string)
  default = ["license.lic", "license2.lic"]
}


// License Type to create FortiGate-VM
// Provide the license type for FortiGate-VM Instances, either byol or payg.
variable "license_type" {
  default = "payg"
}

// BYOL License format to create FortiGate-VM
// Provide the license type for FortiGate-VM Instances, either token or file.
variable "license_format" {
  default = "token"
}

// instance architect
// Either arm or x86
variable "arch" {
  default = "x86"
}

// instance type needs to match the architect
// c5.xlarge is x86_64
// c6g.xlarge is arm
// For detail, refer to https://aws.amazon.com/ec2/instance-types/
variable "instance_type" {
  description = "Provide the instance type for the FortiGate instances"
  default     = "c5.xlarge"
}

#############################################################################################################
#  AMI

// AMIs for FGTVM-7.4.14
variable "fgtami" {
  type = map(any)
  default = {
    af-south-1 = {
      arm = {
        byol = "ami-09799ea3deec2722b"
        payg = "ami-0e2d865e5b583aa22"
      },
      x86 = {
        byol = "ami-0161a2d9ee110c4bb"
        payg = "ami-09072f3226ec12d60"
      }
    },
    ap-east-1 = {
      arm = {
        byol = "ami-09a58b50037e232a4"
        payg = "ami-0cc4659abbf097bcf"
      },
      x86 = {
        payg = "ami-0302e910fa02722f1"
        byol = "ami-0a5cb1e282b98ae14"
      }
    },
    ap-east-2 = {
      arm = {
        byol = "ami-0530ef1f1e2d651d9"
        payg = "ami-073dc54302084e630"
      },
      x86 = {
        byol = "ami-00c8af6d82f3c1ab8"
        payg = "ami-0d7e2ad362e9d2412"
      }
    },
    ap-northeast-1 = {
      arm = {
        byol = "ami-06f6403c72726c0cb"
        payg = "ami-09d09738b3c66e659"
      },
      x86 = {
        byol = "ami-010c17199ebaaffdc"
        payg = "ami-0862c66e60da2a113"
      }
    },
    ap-northeast-2 = {
      arm = {
        payg = "ami-0135cab44fa29e72f"
        byol = "ami-0910764b5d5a6e0fe"
      },
      x86 = {
        byol = "ami-0702d78ec9d8c5d31"
        payg = "ami-08a6b567ea933919a"
      }
    },
    ap-northeast-3 = {
      arm = {
        byol = "ami-049a50883a4ec9881"
        payg = "ami-067c6c605732fffa2"
      },
      x86 = {
        byol = "ami-049735f3c1f71651e"
        payg = "ami-0dee897d6da346c71"
      }
    },
    ap-south-1 = {
      arm = {
        payg = "ami-00fa3256a783f491a"
        byol = "ami-0df1a557db8e6721f"
      },
      x86 = {
        byol = "ami-02b7108ef984f1a8d"
        payg = "ami-0589b3438130b6028"
      }
    },
    ap-south-2 = {
      arm = {
        byol = "ami-0c5e6dda0c2025cd8"
        payg = "ami-0f7ca360cb621c2bd"
      },
      x86 = {
        payg = "ami-01c1b7f0896b64e3f"
        byol = "ami-02c8cd13c6b8d67a1"
      }
    },
    ap-southeast-1 = {
      arm = {
        payg = "ami-06d81fc8341460edb"
        byol = "ami-07fc13ba37e873195"
      },
      x86 = {
        payg = "ami-0076281bf592e9ad0"
        byol = "ami-0018e183339e63e06"
      }
    },
    ap-southeast-2 = {
      arm = {
        byol = "ami-016a18f02c114fde3"
        payg = "ami-08be3ef0b343e4e3a"
      },
      x86 = {
        byol = "ami-0220942c2c2e5700a"
        payg = "ami-0cdd419eeacf9bad0"
      }
    },
    ap-southeast-3 = {
      arm = {
        byol = "ami-01cf6c556787f17a6"
        payg = "ami-08e6bc7b89a4f7e4b"
      },
      x86 = {
        payg = "ami-0b70d845a84d36f8b"
        byol = "ami-0c4d4659522faf655"
      }
    },
    ap-southeast-4 = {
      arm = {
        byol = "ami-00f630642e17778bb"
        payg = "ami-0530505aec73fd425"
      },
      x86 = {
        byol = "ami-0d4d6f8e2e188031c"
        payg = "ami-0ddde996090435974"
      }
    },
    ap-southeast-5 = {
      arm = {
        byol = "ami-02341630f919a4906"
        payg = "ami-068aa5393b715ba77"
      },
      x86 = {
        payg = "ami-0ff4fa17244f56e08"
        byol = "ami-0fd399dcf2f9e004b"
      }
    },
    ap-southeast-6 = {
      arm = {
        payg = "ami-060ce9a7964fc9215"
        byol = "ami-087080447db80ef4c"
      },
      x86 = {
        payg = "ami-09a6da0206c995c7d"
        byol = "ami-0e9fb5145059ebed5"
      }
    },
    ap-southeast-7 = {
      arm = {
        byol = "ami-0b8d39c312efd9efe"
        payg = "ami-0cc5c92fb80837fb8"
      },
      x86 = {
        payg = "ami-04960b75ec42fcf98"
        byol = "ami-0686257dcf6f337d1"
      }
    },
    ca-central-1 = {
      arm = {
        byol = "ami-07ff93c9ad6f06adb"
        payg = "ami-075f504c584189526"
      },
      x86 = {
        byol = "ami-023cca29b01f455ec"
        payg = "ami-06140f1c784b58deb"
      }
    },
    ca-west-1 = {
      arm = {
        payg = "ami-028dbd34dc4e579d1"
        byol = "ami-0f12ce8d3ed920116"
      },
      x86 = {
        payg = "ami-018cd98b383a80a0c"
        byol = "ami-031c430173241bdcb"
      }
    },
    eu-central-1 = {
      arm = {
        byol = "ami-0108dff86791849b9"
        payg = "ami-06187ac4919bc56ef"
      },
      x86 = {
        payg = "ami-0cc22edd5f3d5a8f8"
        byol = "ami-0e78ac0c425fe0967"
      }
    },
    eu-central-2 = {
      arm = {
        payg = "ami-025c827e4d34bed05"
        byol = "ami-0e626cdbbc10b37bd"
      },
      x86 = {
        payg = "ami-0b99978ee61da1a27"
        byol = "ami-0b9357923d0674409"
      }
    },
    eu-north-1 = {
      arm = {
        payg = "ami-072d4a25690133cd7"
        byol = "ami-0d9668735038eb86e"
      },
      x86 = {
        payg = "ami-06375f16d13e9fc37"
        byol = "ami-0f11096cabc322a14"
      }
    },
    eu-south-1 = {
      arm = {
        payg = "ami-00787d8fc4f036776"
        byol = "ami-06572ea3d8bd94999"
      },
      x86 = {
        payg = "ami-029670b8921b89528"
        byol = "ami-074af929ae00c6906"
      }
    },
    eu-south-2 = {
      arm = {
        byol = "ami-0ac9de6636e56b7d3"
        payg = "ami-0c77a410cc07566bc"
      },
      x86 = {
        byol = "ami-03b19ae7e2db33832"
        payg = "ami-03b7ff939663e5a37"
      }
    },
    eu-west-1 = {
      arm = {
        payg = "ami-04da98b5e1d8badba"
        byol = "ami-085f68f913e77c718"
      },
      x86 = {
        payg = "ami-0025d9a9a86948492"
        byol = "ami-08ef9456d7d67d01f"
      }
    },
    eu-west-2 = {
      arm = {
        byol = "ami-0c207203d54b5f857"
        payg = "ami-0ff14ea965dacdaf2"
      },
      x86 = {
        payg = "ami-0acc80a6a6550a2d0"
        byol = "ami-0ffd19616905d6230"
      }
    },
    eu-west-3 = {
      arm = {
        byol = "ami-0a76bc34f47b05edf"
        payg = "ami-0f68ec7cf6c7d4a49"
      },
      x86 = {
        payg = "ami-01b09050309244e09"
        byol = "ami-0f14fa3733846410e"
      }
    },
    il-central-1 = {
      arm = {
        byol = "ami-0353cfb546b66f0be"
        payg = "ami-0dee9762aa0c5f198"
      },
      x86 = {
        payg = "ami-0d33699a972a71708"
        byol = "ami-0eaf8b6903d1456ba"
      }
    },
    mx-central-1 = {
      arm = {
        byol = "ami-042cf3a56dbedaf24"
        payg = "ami-0b9fca9a93be38c4b"
      },
      x86 = {
        byol = "ami-0293fff07659200ed"
        payg = "ami-0513e67aef5d1b3b4"
      }
    },
    sa-east-1 = {
      arm = {
        payg = "ami-0a7859563b865e5a2"
        byol = "ami-0ea3f5099b9cbfb6f"
      },
      x86 = {
        byol = "ami-0e1e38ec41b7b408e"
        payg = "ami-0fa730e788b6e10ec"
      }
    },
    us-east-1 = {
      arm = {
        payg = "ami-0b5dc871bdc378b9a"
        byol = "ami-0b50969d5fda7f73a"
      },
      x86 = {
        byol = "ami-06174cdd37694b8a5"
        payg = "ami-0efb4896976fe6aef"
      }
    },
    us-east-2 = {
      arm = {
        byol = "ami-0179f15cd05c13472"
        payg = "ami-0fdf7f4db7c72e7af"
      },
      x86 = {
        byol = "ami-02a115bd458c244f3"
        payg = "ami-03a9531a3c1d38a48"
      }
    },
    us-west-1 = {
      arm = {
        byol = "ami-078831cffcd075be0"
        payg = "ami-077b4c99b983140e1"
      },
      x86 = {
        byol = "ami-067eab10f5c80477e"
        payg = "ami-07b4f1d1bde70c0ec"
      }
    },
    us-west-2 = {
      arm = {
        byol = "ami-0454fc8ebb6af47f7"
        payg = "ami-0dffe3229253a41b7"
      },
      x86 = {
        payg = "ami-039a727ef6ae90951"
        byol = "ami-0910b8a02faee91e7"
      }
    }
  }
}

variable "scenario" {
  default = "ha-tgw"
}

// password for FortiGate HA configuration
variable "password" {
  default = "fortinet"
}
# References of your environment
variable "region" {
  description = "Provide the region to deploy the VPC in"
  default     = "eu-west-1"
}

variable "availability_zone1" {
  description = "Provide the first availability zone to create the subnets in"
  default     = "eu-west-1a"
}

variable "availability_zone2" {
  description = "Provide the second availability zone to create the subnets in"
  default     = "eu-west-1c"
}

# References to your Networks
# security VPC
variable "security_vpc_cidr" {
  description = "Provide the network CIDR for the VPC"
  default     = "10.0.0.0/16"
}

#### data subnets
variable "security_vpc_data_subnet_cidr1" {
  description = "Provide the network CIDR for the data subnet1 in security vpc"
  default     = "10.0.1.0/24"
}

variable "security_vpc_data_gw1" {
  description = "Provide the default local router IP for the subnet1"
  default     = "10.0.1.1/24"
}

variable "security_vpc_data_subnet_cidr2" {
  description = "Provide the network CIDR for the data subnet1 in security vpc"
  default     = "10.0.10.0/24"
}

variable "security_vpc_data_gw2" {
  description = "Provide the default local router IP for the subnet2"
  default     = "10.0.10.1/24"
}

#### relay subnets
variable "security_vpc_relay_subnet_cidr1" {
  description = "Provide the network CIDR for the relay subnet1 in security vpc"
  default     = "10.0.101.0/24"
}

variable "security_vpc_relay_subnet_cidr2" {
  description = "Provide the network CIDR for the relay subnet2 in security vpc"
  default     = "10.0.102.0/24"
}

#### mgmt subnets
variable "security_vpc_mgmt_subnet_cidr1" {
  description = "Provide the network CIDR for the mgmt subnet1 in security vpc"
  default     = "10.0.4.0/24"
}

variable "security_vpc_mgmt_subnet1_gw" {
  description = "Provide the default local router IP for the subnet1"
  default     = "10.0.4.1/24"
}

variable "security_vpc_mgmt_subnet_cidr2" {
  description = "Provide the network CIDR for the mgmt subnet2 in security vpc"
  default     = "10.0.40.0/24"
}

variable "security_vpc_mgmt_subnet2_gw" {
  description = "Provide the default local router IP for the subnet2"
  default     = "10.0.40.1/24"
}

#### Heartbeat subnets
variable "security_vpc_heartbeat_subnet_cidr1" {
  description = "Provide the network CIDR for the public subnet1 in security vpc"
  default     = "10.0.3.0/24"
}

variable "security_vpc_heartbeat_subnet_cidr2" {
  description = "Provide the network CIDR for the public subnet1 in security vpc"
  default     = "10.0.30.0/24"
}

# spoke1 VPC
variable "spoke_vpc1_cidr" {
  description = "Provide the network CIDR for the VPC"
  default     = "10.1.0.0/16"
}

variable "spoke_vpc1_private_subnet_cidr1" {
  description = "Provide the network CIDR for the private subnet1 in spoke vpc1"
  default     = "10.1.1.0/24"
}

variable "spoke_vpc1_private_subnet_cidr2" {
  description = "Provide the network CIDR for the private subnet2 in spoke vpc1"
  default     = "10.1.10.0/24"
}

# spoke2 VPC
variable "spoke_vpc2_cidr" {
  description = "Provide the network CIDR for the VPC"
  default     = "10.2.0.0/16"
}

variable "spoke_vpc2_private_subnet_cidr1" {
  description = "Provide the network CIDR for the private subnet1 in spoke vpc2"
  default     = "10.2.1.0/24"
}

variable "spoke_vpc2_private_subnet_cidr2" {
  description = "Provide the network CIDR for the private subnet2 in spoke vpc2"
  default     = "10.2.10.0/24"
}

# Mgmt VPC
variable "mgmt_cidr" {
  description = "Provide the network CIDR for the Mgmt VPC"
  default     = "10.3.0.0/16"
}

variable "mgmt_private_subnet_cidr1" {
  description = "Provide the network CIDR for the mgmt subnet1 in spoke mgmt"
  default     = "10.3.1.0/24"
}

variable "mgmt_private_subnet_cidr2" {
  description = "Provide the network CIDR for the mgmt subnet2 in spoke mgmt"
  default     = "10.3.10.0/24"
}

# References to your FortiGate
variable "ami" {
  description = "Provide an AMI for the FortiGate instances"
  default     = "automatically gathered by terraform modules"
}

variable "keypair" {
  description = "Provide a keypair for accessing the FortiGate instances"
  default     = "<AWS SSH KEY>"
}

variable "cidr_for_access" {
  description = "Provide a network CIDR for accessing the FortiGate instances"
  default     = "0.0.0.0/0"
}
