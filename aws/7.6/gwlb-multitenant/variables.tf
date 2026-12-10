//AWS Configuration
variable "access_key" {}
variable "secret_key" {}

variable "region" {
  default = "eu-west-1"
}

// Availability zones for the region
variable "az1" {
  default = "eu-west-1a"
}

variable "az2" {
  default = "eu-west-1b"
}

// VPC for FortiGate Security VPC
variable "vpccidr" {
  default = "10.1.0.0/16"
}

variable "publiccidraz1" {
  default = "10.1.0.0/24"
}

variable "privatecidraz1" {
  default = "10.1.1.0/24"
}


// VPC for Customer VPC
variable "csvpccidr" {
  default = "20.1.0.0/16"
}

variable "cspubliccidraz1" {
  default = "20.1.0.0/24"
}

variable "csprivatecidraz1" {
  default = "20.1.1.0/24"
}


variable "cspubliccidraz2" {
  default = "20.1.2.0/24"
}

variable "csprivatecidraz2" {
  default = "20.1.3.0/24"
}


// VPC for Customer2 VPC
variable "cs2vpccidr" {
  default = "21.1.0.0/16"
}

variable "cs2publiccidraz1" {
  default = "21.1.0.0/24"
}

variable "cs2privatecidraz1" {
  default = "21.1.1.0/24"
}


variable "cs2publiccidraz2" {
  default = "21.1.2.0/24"
}

variable "cs2privatecidraz2" {
  default = "21.1.3.0/24"
}


// License Type to create FortiGate-VM
// Provide the license type for FortiGate-VM Instances, byol.
variable "license_type" {
  default = "byol"
}

// BYOL License format to create FortiGate-VM
// Provide the license type for FortiGate-VM Instances, either token or file.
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
// Either x86 or arm
variable "arch" {
  default = "x86"
}

// instance type needs to match the architect
// c5.xlarge is x86_64
// c6g.xlarge is arm
// For detail, refer to https://aws.amazon.com/ec2/instance-types/
variable "size" {
  default = "c5.xlarge"
}

// AMIs for FGTVM-7.6.9
variable "fgtami" {
  type = map(any)
  default = {
    af-south-1 = {
      arm = {
        byol = "ami-0923987f4ea83168b"
      },
      x86 = {
        byol = "ami-0b623a68558ffcea0"
      }
    },
    ap-east-1 = {
      arm = {
        byol = "ami-0e528e24108c328cc"
      },
      x86 = {
        byol = "ami-0beccb90561ecf38c"
      }
    },
    ap-east-2 = {
      arm = {
        byol = "ami-0b7117f98189ecee6"
      },
      x86 = {
        byol = "ami-072339a95f41323f8"
      }
    },
    ap-northeast-1 = {
      arm = {
        byol = "ami-0eceaa751d347b24f"
      },
      x86 = {
        byol = "ami-07265b420e134d1e8"
      }
    },
    ap-northeast-2 = {
      arm = {
        byol = "ami-04a3ec48a3d5f44ce"
      },
      x86 = {
        byol = "ami-08a1d49613d942368"
      }
    },
    p-northeast-3 = {
      arm = {
        byol = "ami-0b0bf5a917f39fbbc"
      },
      x86 = {
        byol = "ami-030357dd20663ea31"
      }
    },
    ap-south-1 = {
      arm = {
        byol = "ami-050fc82e126ba8eed"
      },
      x86 = {
        byol = "ami-088175fe01ed694bc"
      }
    },
    ap-south-2 = {
      arm = {
        byol = "ami-0e03d441005c8b2e5"
      },
      x86 = {
        byol = "ami-04a13611da697e960"
      }
    },
    ap-southeast-1 = {
      arm = {
        byol = "ami-0b9295cfa5785d8f3"
      },
      x86 = {
        byol = "ami-0e5996b31aec12d2e"
      }
    },
    ap-southeast-2 = {
      arm = {
        byol = "ami-0efd1a7aa69b7dc36"
      },
      x86 = {
        byol = "ami-014bd6c3895e058fa"
      }
    },
    ap-southeast-3 = {
      arm = {
        byol = "ami-08b5f66d75b1c2a5c"
      },
      x86 = {
        byol = "ami-060903c1696db3e1d"
      }
    },
    ap-southeast-4 = {
      arm = {
        byol = "ami-09cc174372290cf34"
      },
      x86 = {
        byol = "ami-0cbfa6f651c233f98"
      }
    },
    ap-southeast-5 = {
      arm = {
        byol = "ami-0ea18dee592667300"
      },
      x86 = {
        byol = "ami-0b0aa523f2f5f5015"
      }
    },
    ap-southeast-6 = {
      arm = {
        byol = "ami-079fa7b5c0a6b6be8"
      },
      x86 = {
        byol = "ami-00a33e0ac76e357a8"
      }
    },
    ap-southeast-7 = {
      arm = {
        byol = "ami-07143ca71fca57a54"
      },
      x86 = {
        byol = "ami-0b657f33eac7e91f5"
      }
    },
    ca-central-1 = {
      arm = {
        byol = "ami-00533d109480ab30e"
      },
      x86 = {
        byol = "ami-0f8b56b654d7dff20"
      }
    },
    ca-west-1 = {
      arm = {
        byol = "ami-01d60a04567449323"
      },
      x86 = {
        byol = "ami-07fd96d0b134e94b9"
      }
    },
    eu-central-1 = {
      arm = {
        byol = "ami-059e32f5feaac4ccf"
      },
      x86 = {
        byol = "ami-03ec94e1563b7f7f5"
      }
    },
    eu-central-2 = {
      arm = {
        byol = "ami-04d5c8631f5ff92e1"
      },
      x86 = {
        byol = "ami-08606f3c54b2834c4"
      }
    },
    eu-north-1 = {
      arm = {
        byol = "ami-0f160d675c3cadbb6"
      },
      x86 = {
        byol = "ami-09c31c5b25751b095"
      }
    },
    eu-south-1 = {
      arm = {
        byol = "ami-00249d28c6b981467"
      },
      x86 = {
        byol = "ami-0e566f639a4f7357b"
      }
    },
    eu-south-2 = {
      arm = {
        byol = "ami-020372fcc7e76c29d"
      },
      x86 = {
        byol = "ami-06b75613993a036b0"
      }
    },
    eu-west-1 = {
      arm = {
        byol = "ami-07cde673296bcbee1"
      },
      x86 = {
        byol = "ami-09c199a1bde5f1c1a"
      }
    },
    eu-west-2 = {
      arm = {
        byol = "ami-034d6a188d9b89e25"
      },
      x86 = {
        byol = "ami-09a72a0fd56ccb961"
      }
    },
    eu-west-3 = {
      arm = {
        byol = "ami-0e077822535f00b65"
      },
      x86 = {
        byol = "ami-0f8bb681bf5899331"
      }
    },
    il-central-1 = {
      arm = {
        byol = "ami-09c1168af34fa9183"
      },
      x86 = {
        byol = "ami-0bf501d5f46bbb05e"
      }
    },
    mx-central-1 = {
      arm = {
        byol = "ami-023bddf84d54a6f83"
      },
      x86 = {
        byol = "ami-05b5fdaed1eedeeff"
      }
    },
    sa-east-1 = {
      arm = {
        byol = "ami-0f6ba4bb37b6fe763"
      },
      x86 = {
        byol = "ami-0073e4934fe46f8fc"
      }
    },
    us-east-1 = {
      arm = {
        byol = "ami-04ee2baa55f769c7b"
      },
      x86 = {
        byol = "ami-0c9e6274a4f807b32"
      }
    },
    us-east-2 = {
      arm = {
        byol = "ami-0b452ee5e474bd350"
      },
      x86 = {
        byol = "ami-0e970f3cb0b70ed9a"
      }
    },
    us-west-1 = {
      arm = {
        byol = "ami-074f68387ca0f891a"
      },
      x86 = {
        byol = "ami-0483b440d92b706ac"
      }
    },
    us-west-2 = {
      arm = {
        byol = "ami-03ab25253a2632ddf"
      },
      x86 = {
        byol = "ami-009677f0b0f059318"
      }
    }
  }
}

//  Existing SSH Key on the AWS 
variable "keyname" {
  default = "<AWS SSH KEY>"
}

//  Admin HTTPS access port
variable "adminsport" {
  default = "443"
}

variable "bootstrap-fgtvm" {
  // Change to your own path
  type    = string
  default = "fgtvm.conf"
}

// license file for the active fgt
variable "license" {
  // Change to your own byol license file, license.lic
  type    = string
  default = "license.lic"
}
