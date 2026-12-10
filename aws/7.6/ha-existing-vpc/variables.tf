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

// AMIs for FGTVM-7.6.9
variable "fgtami" {
  type = map(any)
  default = {
    af-south-1 = {
      arm = {
        byol = "ami-0923987f4ea83168b"
        payg = "ami-0b32604d2ebe0e812"
      },
      x86 = {
        byol = "ami-0b623a68558ffcea0"
        payg = "ami-0eb71460a5e42a6e2"
      }
    },
    ap-east-1 = {
      arm = {
        payg = "ami-050ad840d8a8f2d89"
        byol = "ami-0e528e24108c328cc"
      },
      x86 = {
        byol = "ami-0beccb90561ecf38c"
        payg = "ami-0cb3c3e05b1612785"
      }
    },
    ap-east-2 = {
      arm = {
        payg = "ami-0572aba1d109bd2b6"
        byol = "ami-0b7117f98189ecee6"
      },
      x86 = {
        payg = "ami-0261db713e17a0eb2"
        byol = "ami-072339a95f41323f8"
      }
    },
    ap-northeast-1 = {
      arm = {
        payg = "ami-0681efe33cb0c7325"
        byol = "ami-0eceaa751d347b24f"
      },
      x86 = {
        byol = "ami-07265b420e134d1e8"
        payg = "ami-08c45309a13015068"
      }
    },
    ap-northeast-2 = {
      arm = {
        byol = "ami-04a3ec48a3d5f44ce"
        payg = "ami-0e9e9e0ac096593f1"
      },
      x86 = {
        payg = "ami-009da16c8d826193c"
        byol = "ami-08a1d49613d942368"
      }
    },
    p-northeast-3 = {
      arm = {
        payg = "ami-03245b82f86d6481a"
        byol = "ami-0b0bf5a917f39fbbc"
      },
      x86 = {
        byol = "ami-030357dd20663ea31"
        payg = "ami-0d54f1a4e80d60899"
      }
    },
    ap-south-1 = {
      arm = {
        byol = "ami-050fc82e126ba8eed"
        payg = "ami-0f132438a336e1779"
      },
      x86 = {
        byol = "ami-088175fe01ed694bc"
        payg = "ami-0f8ed46da6ff18581"
      }
    },
    ap-south-2 = {
      arm = {
        payg = "ami-08e8dd364b454846b"
        byol = "ami-0e03d441005c8b2e5"
      },
      x86 = {
        byol = "ami-04a13611da697e960"
        payg = "ami-093bef929c64df7b9"
      }
    },
    ap-southeast-1 = {
      arm = {
        payg = "ami-0a34c12890fe58eec"
        byol = "ami-0b9295cfa5785d8f3"
      },
      x86 = {
        payg = "ami-0622b90c1345b0f26"
        byol = "ami-0e5996b31aec12d2e"
      }
    },
    ap-southeast-2 = {
      arm = {
        payg = "ami-00ae8ec4cc177fd0c"
        byol = "ami-0efd1a7aa69b7dc36"
      },
      x86 = {
        byol = "ami-014bd6c3895e058fa"
        payg = "ami-0bb463dde64fac3e2"
      }
    },
    ap-southeast-3 = {
      arm = {
        payg = "ami-01ec8e78531ef8312"
        byol = "ami-08b5f66d75b1c2a5c"
      },
      x86 = {
        byol = "ami-060903c1696db3e1d"
        payg = "ami-0d38c8aaff40581f1"
      }
    },
    ap-southeast-4 = {
      arm = {
        payg = "ami-0046eeff229dbd465"
        byol = "ami-09cc174372290cf34"
      },
      x86 = {
        payg = "ami-0b20cc1e8f17dba03"
        byol = "ami-0cbfa6f651c233f98"
      }
    },
    ap-southeast-5 = {
      arm = {
        payg = "ami-0c52e534c31702060"
        byol = "ami-0ea18dee592667300"
      },
      x86 = {
        payg = "ami-0924e82938a2008a3"
        byol = "ami-0b0aa523f2f5f5015"
      }
    },
    ap-southeast-6 = {
      arm = {
        payg = "ami-00cee1af5f9cd3de2"
        byol = "ami-079fa7b5c0a6b6be8"
      },
      x86 = {
        byol = "ami-00a33e0ac76e357a8"
        payg = "ami-05c9bcccb86d2ca9d"
      }
    },
    ap-southeast-7 = {
      arm = {
        byol = "ami-07143ca71fca57a54"
        payg = "ami-07eb1882289da1fbf"
      },
      x86 = {
        payg = "ami-0074787eea3a3a17a"
        byol = "ami-0b657f33eac7e91f5"
      }
    },
    ca-central-1 = {
      arm = {
        byol = "ami-00533d109480ab30e"
        payg = "ami-0c890b43bedde9343"
      },
      x86 = {
        payg = "ami-08696f01e900b658e"
        byol = "ami-0f8b56b654d7dff20"
      }
    },
    ca-west-1 = {
      arm = {
        byol = "ami-01d60a04567449323"
        payg = "ami-0c23c8d1eb4b75710"
      },
      x86 = {
        byol = "ami-07fd96d0b134e94b9"
        payg = "ami-0ad5e737f6d4d0570"
      }
    },
    eu-central-1 = {
      arm = {
        payg = "ami-023ab2ad71a954ddd"
        byol = "ami-059e32f5feaac4ccf"
      },
      x86 = {
        byol = "ami-03ec94e1563b7f7f5"
        payg = "ami-0749c3967e94a89bf"
      }
    },
    eu-central-2 = {
      arm = {
        byol = "ami-04d5c8631f5ff92e1"
        payg = "ami-0852c67d194e1fb47"
      },
      x86 = {
        payg = "ami-04177f8c86ffe1f60"
        byol = "ami-08606f3c54b2834c4"
      }
    },
    eu-north-1 = {
      arm = {
        payg = "ami-04915459b92cdc4a3"
        byol = "ami-0f160d675c3cadbb6"
      },
      x86 = {
        byol = "ami-09c31c5b25751b095"
        payg = "ami-0c3b7d3d24ae17374"
      }
    },
    eu-south-1 = {
      arm = {
        byol = "ami-00249d28c6b981467"
        payg = "ami-032f05ca425424b40"
      },
      x86 = {
        byol = "ami-0e566f639a4f7357b"
        payg = "ami-0f8a5a689b0c78a48"
      }
    },
    eu-south-2 = {
      arm = {
        byol = "ami-020372fcc7e76c29d"
        payg = "ami-038a2751f1da4acfa"
      },
      x86 = {
        payg = "ami-00e90878bf7cbb442"
        byol = "ami-06b75613993a036b0"
      }
    },
    eu-west-1 = {
      arm = {
        payg = "ami-044a747e6939cdb55"
        byol = "ami-07cde673296bcbee1"
      },
      x86 = {
        byol = "ami-09c199a1bde5f1c1a"
        payg = "ami-0e30afdabd8b23506"
      }
    },
    eu-west-2 = {
      arm = {
        byol = "ami-034d6a188d9b89e25"
        payg = "ami-0be4b9a808cccd864"
      },
      x86 = {
        payg = "ami-00c84b6eba90fbf5d"
        byol = "ami-09a72a0fd56ccb961"
      }
    },
    eu-west-3 = {
      arm = {
        payg = "ami-0d3b85e6d203c8463"
        byol = "ami-0e077822535f00b65"
      },
      x86 = {
        payg = "ami-0767ec78416ba770c"
        byol = "ami-0f8bb681bf5899331"
      }
    },
    il-central-1 = {
      arm = {
        byol = "ami-09c1168af34fa9183"
        payg = "ami-09f86525de6595a7a"
      },
      x86 = {
        payg = "ami-05fc74fae9ceb8301"
        byol = "ami-0bf501d5f46bbb05e"
      }
    },
    mx-central-1 = {
      arm = {
        byol = "ami-023bddf84d54a6f83"
        payg = "ami-0b75ae8b8924c5ea3"
      },
      x86 = {
        byol = "ami-05b5fdaed1eedeeff"
        payg = "ami-0ad0a7b36d37e146c"
      }
    },
    sa-east-1 = {
      arm = {
        payg = "ami-0cc080a03f92ba2b9"
        byol = "ami-0f6ba4bb37b6fe763"
      },
      x86 = {
        byol = "ami-0073e4934fe46f8fc"
        payg = "ami-0bef3e982eff229dc"
      }
    },
    us-east-1 = {
      arm = {
        byol = "ami-04ee2baa55f769c7b"
        payg = "ami-0c211743544080acb"
      },
      x86 = {
        payg = "ami-084f9cd46ce98ab03"
        byol = "ami-0c9e6274a4f807b32"
      }
    },
    us-east-2 = {
      arm = {
        payg = "ami-0444a99a720f170e6"
        byol = "ami-0b452ee5e474bd350"
      },
      x86 = {
        payg = "ami-04f10aee31ff56b9d"
        byol = "ami-0e970f3cb0b70ed9a"
      }
    },
    us-west-1 = {
      arm = {
        byol = "ami-074f68387ca0f891a"
        payg = "ami-07da8055ed96b5725"
      },
      x86 = {
        byol = "ami-0483b440d92b706ac"
        payg = "ami-0ab4bcad00b7bfbb1"
      }
    },
    us-west-2 = {
      arm = {
        byol = "ami-03ab25253a2632ddf"
        payg = "ami-0a2f99cfe01007c53"
      },
      x86 = {
        byol = "ami-009677f0b0f059318"
        payg = "ami-02273908cb549cef9"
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
