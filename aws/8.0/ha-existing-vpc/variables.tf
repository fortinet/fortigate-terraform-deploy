//AWS Configuration
variable "access_key" {}
variable "secret_key" {}

variable "region" {
  default = "eu-west-1"
}

// Availability zone 1 for the region
variable "az1" {
  default = "eu-west-1a"
}

// Availability zone 2 for the region
variable "az2" {
  default = "eu-west-1b"
}

variable "vpcid" {
  description = "VPC ID"
  default     = "vpc-xxxxx"
}

variable "vpccidr" {
  default = "20.1.0.0/16"
}

variable "publiccidraz1id" {
  description = "Public Subnet 1 AZ1 ID"
  default     = "subnet-xxxxx"
}

variable "privatecidraz1id" {
  description = "Private Subnet 1 AZ1 ID"
  default     = "subnet-xxxxx"
}

variable "hasynccidraz1id" {
  description = "HASYNC Subnet 1 AZ1 ID"
  default     = "subnet-xxxxx"
}

variable "hamgmtcidraz1id" {
  description = "HAMGMT Subnet 1 AZ1 ID"
  default     = "subnet-xxxxx"
}

variable "publiccidraz2id" {
  description = "Public Subnet 1 AZ2 ID"
  default     = "subnet-xxxxx"
}

variable "privatecidraz2id" {
  description = "Private Subnet 1 AZ2 ID"
  default     = "subnet-xxxxx"
}

variable "hasyncidraz2id" {
  description = "HASYNC Subnet 1 AZ2 ID"
  default     = "subnet-xxxxx"
}

variable "hamgmtidraz2id" {
  description = "HAMGMT Subnet 1 AZ2 ID"
  default     = "subnet-xxxxx"
}

variable "hamgmtcidraz2" {
  default = "20.1.13.0/24"
}

variable "publicrttableid" {
  description = "FGTVM Public Route Table ID"
  default     = "rtb-xxxxxxx"
}

// License Type to create FortiGate-VM
// Provide the license type for FortiGate-VM Instances, either byol or payg.
variable "license_type" {
  default = "payg"
}

// BYOL License format to create FortiGate-VM
// Provide the license type for FortiGate-VM Instances, file.
variable "license_format" {
  default = "file"
}

// use s3 bucket for bootstrap
// Either true or false
//
variable "bucket" {
  type    = bool
  default = "false"
}

// instance architect
// Either arm or x86
variable "arch" {
  default = "arm"
}

// instance type needs to match the architect
// c5n.xlarge is x86_64
// c6g.xlarge is arm
// For detail, refer to https://aws.amazon.com/ec2/instance-types/
variable "size" {
  default = "c6g.xlarge"
}

// AMIs for FGTVM-8.0.3
variable "fgtami" {
  type = map(any)
  default = {
    af-south-1 = {
      arm = {
        payg = "ami-0178074523d5053f5"
        byol = "ami-0bddbe784af94953c"
      },
      x86 = {
        byol = "ami-0a7417e9c0957dea4"
        payg = "ami-0ba48a8e0df3ec76d"
      }
    },
    ap-east-1 = {
      arm = {
        payg = "ami-05a35592fa934d3a7"
        byol = "ami-0cff6db2b005793a9"
      },
      x86 = {
        byol = "ami-03bb3d480fd8f56e8"
        payg = "ami-0ba9a4c3347b31e02"
      }
    },
    ap-east-2 = {
      arm = {
        payg = "ami-04d4c32e8bc6300d2"
        byol = "ami-0775408c9e76383d2"
      },
      x86 = {
        payg = "ami-069d70bc40a19ad60"
        byol = "ami-05f82c5f8d386376e"
      }
    },
    ap-northeast-1 = {
      arm = {
        byol = "ami-09a37d62682937cae"
        payg = "ami-0fe7154c33a7cf8c0"
      },
      x86 = {
        payg = "ami-084d15c4e316c93df"
        byol = "ami-0815f2b6affac933b"
      }
    },
    ap-northeast-2 = {
      arm = {
        payg = "ami-00b0fbf0ac410f828"
        byol = "ami-0a4148bca23eaf2b0"
      },
      x86 = {
        byol = "ami-02fbde88ccdd34487"
        payg = "ami-0f18d453e234cfc7f"
      }
    },
    p-northeast-3 = {
      arm = {
        byol = "ami-0bd72264e782b3e3d"
        payg = "ami-0f7a95614f87aa510"
      },
      x86 = {
        payg = "ami-07c2def038fbb7fab"
        byol = "ami-0db08213369941709"
      }
    },
    ap-south-1 = {
      arm = {
        byol = "ami-03c08684c10dc402d"
        payg = "ami-0bf54d6ba9155a98e"
      },
      x86 = {
        payg = "ami-0af5a7ef1d42131a7"
        byol = "ami-0f17edfa50ad85fc5"
      }
    },
    ap-south-2 = {
      arm = {
        byol = "ami-031695778bd588198"
        payg = "ami-072bb68c2b512419f"
      },
      x86 = {
        byol = "ami-06b311918653e5b26"
        payg = "ami-0c343518e80e35c38"
      }
    },
    ap-southeast-1 = {
      arm = {
        byol = "ami-02d3504f4ba2ede81"
        payg = "ami-0b7da50682198522b"
      },
      x86 = {
        payg = "ami-0325bd5ec259499d6"
        byol = "ami-0c692de6e739525d3"
      }
    },
    ap-southeast-2 = {
      arm = {
        byol = "ami-045ee46abd3c1f2d9"
        payg = "ami-07e32524e1ba07498"
      },
      x86 = {
        payg = "ami-004e409307ab07231"
        byol = "ami-07c12b729eeb542bc"
      }
    },
    ap-southeast-3 = {
      arm = {
        byol = "ami-0230f1049d44569a6"
        payg = "ami-0473f888727b25967"
      },
      x86 = {
        payg = "ami-05ee9ed6629ba30a1"
        byol = "ami-0c5c2ec3603ed896a"
      }
    },
    ap-southeast-4 = {
      arm = {
        byol = "ami-042d169341f8b0b2f"
        payg = "ami-074de14fc8cc017ae"
      },
      x86 = {
        byol = "ami-07106b4ca2b69fb69"
        payg = "ami-0697b873c6ede5860"
      }
    },
    ap-southeast-5 = {
      arm = {
        byol = "ami-08a53a0ee530b4fbe"
        payg = "ami-0e37e275bb85f8eef"
      },
      x86 = {
        byol = "ami-0d2717722047a89d9"
        payg = "ami-0d3b074d7f038f1d4"
      }
    },
    ap-southeast-6 = {
      arm = {
        payg = "ami-0bb9bc95dd94052e9"
        byol = "ami-0fa723f4cfc19b8de"
      },
      x86 = {
        payg = "ami-06bbdd67ef1552395"
        byol = "ami-0a29020dd7478e721"
      }
    },
    ap-southeast-7 = {
      arm = {
        byol = "ami-011193639b5cc1327"
        payg = "ami-044d6971b7f0255c5"
      },
      x86 = {
        payg = "ami-031e5803397638e5a"
        byol = "ami-0a0bce7f26d6fdebc"
      }
    },
    ca-central-1 = {
      arm = {
        payg = "ami-015c1c26ce163b16d"
        byol = "ami-06da7803aa68c81c0"
      },
      x86 = {
        payg = "ami-0775295b022e51b60"
        byol = "ami-0898b72abf28fe71a"
      }
    },
    ca-west-1 = {
      arm = {
        payg = "ami-0192c108bfa980743"
        byol = "ami-0efafa3b641327ea1"
      },
      x86 = {
        byol = "ami-05c467ef30375a30a"
        payg = "ami-0c61fba8b075cf6fe"
      }
    },
    eu-central-1 = {
      arm = {
        byol = "ami-025294dda3ea4d6bd"
        payg = "ami-096b9a1ca624afb10"
      },
      x86 = {
        byol = "ami-048ae4a4724058130"
        payg = "ami-0e69f465946b040fe"
      }
    },
    eu-central-2 = {
      arm = {
        payg = "ami-02af9bf8018940be6"
        byol = "ami-06a78684a0418fc0c"
      },
      x86 = {
        payg = "ami-010808a484ff3889f"
        byol = "ami-0ac6fbf19d5d157a0"
      }
    },
    eu-north-1 = {
      arm = {
        payg = "ami-0157149aad90749f0"
        byol = "ami-0c15a3fe93e0b7c51"
      },
      x86 = {
        byol = "ami-07c1b7e82ab863a4d"
        payg = "ami-0e785d27bd904685b"
      }
    },
    eu-south-1 = {
      arm = {
        byol = "ami-0dc3853176ff626b0"
        payg = "ami-0f4c9fc5467ed0fea"
      },
      x86 = {
        byol = "ami-01f48d779696fa83d"
        payg = "ami-038b30f779fd17911"
      }
    },
    eu-south-2 = {
      arm = {
        payg = "ami-08d43d92efb623f37"
        byol = "ami-0dc4a595a5238f7b4"
      },
      x86 = {
        byol = "ami-025c2611b42d32942"
        payg = "ami-0eeefaa193e09bab1"
      }
    },
    eu-west-1 = {
      arm = {
        byol = "ami-0007e6dd7806a04d0"
        payg = "ami-033fef549ccb18e95"
      },
      x86 = {
        byol = "ami-05dd4bebc1d96963a"
        payg = "ami-06c4de0482d58e6f2"
      }
    },
    eu-west-2 = {
      arm = {
        payg = "ami-00d796d587353c34c"
        byol = "ami-0f3bf4e4d1b13c67d"
      },
      x86 = {
        byol = "ami-0354db91d91f5f7b2"
        payg = "ami-07715dd10042730b7"
      }
    },
    eu-west-3 = {
      arm = {
        payg = "ami-0768c73a6695f7f63"
        byol = "ami-0b84967e4abef037a"
      },
      x86 = {
        payg = "ami-00bf337dbf6104841"
        byol = "ami-0c08a615a1d2757b0"
      }
    },
    il-central-1 = {
      arm = {
        payg = "ami-07510d8ebe09d004e"
        byol = "ami-0cbfead0082feb4f3"
      },
      x86 = {
        byol = "ami-059b66f0608f2acdc"
        payg = "ami-06bd512e377c6d72c"
      }
    },
    mx-central-1 = {
      arm = {
        byol = "ami-0697011beffaa7ccc"
        payg = "ami-0a80924d9447d64fa"
      },
      x86 = {
        byol = "ami-0530d0a8dde143ddd"
        payg = "ami-0f85ef740c96ef220"
      }
    },
    sa-east-1 = {
      arm = {
        payg = "ami-089cd1da46cf2b52c"
        byol = "ami-0b1ea78bc891daafd"
      },
      x86 = {
        payg = "ami-0e2ef5f69511e1342"
        byol = "ami-0fefc87d4ce0e18c6"
      }
    },
    us-east-1 = {
      arm = {
        byol = "ami-08635b3d1d9e391ce"
        payg = "ami-0a4d942feae867847"
      },
      x86 = {
        byol = "ami-012e0d3f02f3953a0"
        payg = "ami-0a72bc4c071aff85d"
      }
    },
    us-east-2 = {
      arm = {
        payg = "ami-02716316e5bb1446c"
        byol = "ami-01ed231efa4a27e49"
      },
      x86 = {
        byol = "ami-0431d5c6690ef3afa"
        payg = "ami-0ad43cdfb86d2366d"
      }
    },
    us-west-1 = {
      arm = {
        payg = "ami-02cb5b75c7ddb29ef"
        byol = "ami-073a5d6768bf99f12"
      },
      x86 = {
        payg = "ami-017c56d3f7996a5d4"
        byol = "ami-0ff4a9b64ee1caabb"
      }
    },
    us-west-2 = {
      arm = {
        byol = "ami-01192096aa40dddd5"
        payg = "ami-0ba7011e271f966e8"
      },
      x86 = {
        byol = "ami-01cbc4464ed36f5a2"
        payg = "ami-0f3e9fab0d0c89fbf"
      }
    }
  }
}


//  Existing SSH Key on the AWS 
variable "keyname" {
  default = "<AWS SSH KEY>"
}

// HTTPS access port
variable "adminsport" {
  default = "8443"
}

variable "activeport1" {
  description = "Active FGT port1 ip address, needs to be same subnet as Public Subnet in AZ1"
  default     = "20.1.0.10"
}

variable "activeport1mask" {
  default = "255.255.255.0"
}

variable "activeport2" {
  description = "Active FGT port2 ip address, needs to be same subnet as Private Subnet in AZ1"
  default     = "20.1.1.10"
}

variable "activeport2mask" {
  default = "255.255.255.0"
}

variable "activeport3" {
  description = "Active FGT port3 ip address, needs to be same subnet as HASYNC Subnet in AZ1"
  default     = "20.1.2.10"
}

variable "activeport3mask" {
  default = "255.255.255.0"
}

variable "activeport4" {
  description = "Active FGT port4 ip address, needs to be same subnet as HAMGMT Subnet in AZ1"
  default     = "20.1.3.10"
}

variable "activeport4mask" {
  default = "255.255.255.0"
}

variable "passiveport1" {
  description = "Passive FGT port1 ip address, needs to be same subnet as Public Subnet in AZ2"
  default     = "20.1.10.10"
}

variable "passiveport1mask" {
  default = "255.255.255.0"
}

variable "passiveport2" {
  description = "Passive FGT port2 ip address, needs to be same subnet as Private Subnet in AZ2"
  default     = "20.1.11.10"
}

variable "passiveport2mask" {
  default = "255.255.255.0"
}

variable "passiveport3" {
  description = "Passive FGT port3 ip address, needs to be same subnet as HASYNC Subnet in AZ2"
  default     = "20.1.12.10"
}

variable "passiveport3mask" {
  default = "255.255.255.0"
}

variable "passiveport4" {
  description = "Passive FGT port4 ip address, needs to be same subnet as HAMGMT Subnet in AZ2"
  default     = "20.1.13.10"
}

variable "passiveport4mask" {
  default = "255.255.255.0"
}

variable "activeport1gateway" {
  default = "20.1.0.1"
}

variable "activeport2gateway" {
  default = "20.1.1.1"
}

variable "activeport4gateway" {
  default = "20.1.3.1"
}

variable "passiveport1gateway" {
  default = "20.1.10.1"
}

variable "passiveport2gateway" {
  default = "20.1.11.1"
}

variable "passiveport4gateway" {
  default = "20.1.13.1"
}


variable "bootstrap-active" {
  // Change to your own path
  type    = string
  default = "config-active.conf"
}

variable "bootstrap-passive" {
  // Change to your own path
  type    = string
  default = "config-passive.conf"
}

//license files for the two fgts
variable "licenses" {
  // Change to your own byol license files
  type    = list(string)
  default = ["license.lic", "license2.lic"]
}
