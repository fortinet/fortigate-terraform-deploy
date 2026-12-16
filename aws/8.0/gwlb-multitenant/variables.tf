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

// AMIs for FGTVM-8.0.3
variable "fgtami" {
  type = map(any)
  default = {
    af-south-1 = {
      arm = {
        byol = "ami-0bddbe784af94953c"
      },
      x86 = {
        byol = "ami-0a7417e9c0957dea4"
      }
    },
    ap-east-1 = {
      arm = {
        byol = "ami-0cff6db2b005793a9"
      },
      x86 = {
        byol = "ami-03bb3d480fd8f56e8"
      }
    },
    ap-east-2 = {
      arm = {
        byol = "ami-0775408c9e76383d2"
      },
      x86 = {
        byol = "ami-05f82c5f8d386376e"
      }
    },
    ap-northeast-1 = {
      arm = {
        byol = "ami-09a37d62682937cae"
      },
      x86 = {
        byol = "ami-0815f2b6affac933b"
      }
    },
    ap-northeast-2 = {
      arm = {
        byol = "ami-0a4148bca23eaf2b0"
      },
      x86 = {
        byol = "ami-02fbde88ccdd34487"
      }
    },
    p-northeast-3 = {
      arm = {
        byol = "ami-0bd72264e782b3e3d"
      },
      x86 = {
        byol = "ami-0db08213369941709"
      }
    },
    ap-south-1 = {
      arm = {
        byol = "ami-03c08684c10dc402d"
      },
      x86 = {
        byol = "ami-0f17edfa50ad85fc5"
      }
    },
    ap-south-2 = {
      arm = {
        byol = "ami-031695778bd588198"
      },
      x86 = {
        byol = "ami-06b311918653e5b26"
      }
    },
    ap-southeast-1 = {
      arm = {
        byol = "ami-02d3504f4ba2ede81"
      },
      x86 = {
        byol = "ami-0c692de6e739525d3"
      }
    },
    ap-southeast-2 = {
      arm = {
        byol = "ami-045ee46abd3c1f2d9"
      },
      x86 = {
        byol = "ami-07c12b729eeb542bc"
      }
    },
    ap-southeast-3 = {
      arm = {
        byol = "ami-0230f1049d44569a6"
      },
      x86 = {
        byol = "ami-0c5c2ec3603ed896a"
      }
    },
    ap-southeast-4 = {
      arm = {
        byol = "ami-042d169341f8b0b2f"
      },
      x86 = {
        byol = "ami-07106b4ca2b69fb69"
      }
    },
    ap-southeast-5 = {
      arm = {
        byol = "ami-08a53a0ee530b4fbe"
      },
      x86 = {
        byol = "ami-0d2717722047a89d9"
      }
    },
    ap-southeast-6 = {
      arm = {
        byol = "ami-0fa723f4cfc19b8de"
      },
      x86 = {
        byol = "ami-0a29020dd7478e721"
      }
    },
    ap-southeast-7 = {
      arm = {
        byol = "ami-011193639b5cc1327"
      },
      x86 = {
        byol = "ami-0a0bce7f26d6fdebc"
      }
    },
    ca-central-1 = {
      arm = {
        byol = "ami-06da7803aa68c81c0"
      },
      x86 = {
        byol = "ami-0898b72abf28fe71a"
      }
    },
    ca-west-1 = {
      arm = {
        byol = "ami-0efafa3b641327ea1"
      },
      x86 = {
        byol = "ami-05c467ef30375a30a"
      }
    },
    eu-central-1 = {
      arm = {
        byol = "ami-025294dda3ea4d6bd"
      },
      x86 = {
        byol = "ami-048ae4a4724058130"
      }
    },
    eu-central-2 = {
      arm = {
        byol = "ami-06a78684a0418fc0c"
      },
      x86 = {
        byol = "ami-0ac6fbf19d5d157a0"
      }
    },
    eu-north-1 = {
      arm = {
        byol = "ami-0c15a3fe93e0b7c51"
      },
      x86 = {
        byol = "ami-07c1b7e82ab863a4d"
      }
    },
    eu-south-1 = {
      arm = {
        byol = "ami-0dc3853176ff626b0"
      },
      x86 = {
        byol = "ami-01f48d779696fa83d"
      }
    },
    eu-south-2 = {
      arm = {
        byol = "ami-0dc4a595a5238f7b4"
      },
      x86 = {
        byol = "ami-025c2611b42d32942"
      }
    },
    eu-west-1 = {
      arm = {
        byol = "ami-0007e6dd7806a04d0"
      },
      x86 = {
        byol = "ami-05dd4bebc1d96963a"
      }
    },
    eu-west-2 = {
      arm = {
        byol = "ami-0f3bf4e4d1b13c67d"
      },
      x86 = {
        byol = "ami-0354db91d91f5f7b2"
      }
    },
    eu-west-3 = {
      arm = {
        byol = "ami-0b84967e4abef037a"
      },
      x86 = {
        byol = "ami-0c08a615a1d2757b0"
      }
    },
    il-central-1 = {
      arm = {
        byol = "ami-0cbfead0082feb4f3"
      },
      x86 = {
        byol = "ami-059b66f0608f2acdc"
      }
    },
    mx-central-1 = {
      arm = {
        byol = "ami-0697011beffaa7ccc"
      },
      x86 = {
        byol = "ami-0530d0a8dde143ddd"
      }
    },
    sa-east-1 = {
      arm = {
        byol = "ami-0b1ea78bc891daafd"
      },
      x86 = {
        byol = "ami-0fefc87d4ce0e18c6"
      }
    },
    us-east-1 = {
      arm = {
        byol = "ami-08635b3d1d9e391ce"
      },
      x86 = {
        byol = "ami-012e0d3f02f3953a0"
      }
    },
    us-east-2 = {
      arm = {
        byol = "ami-01ed231efa4a27e49"
      },
      x86 = {
        byol = "ami-0431d5c6690ef3afa"
      }
    },
    us-west-1 = {
      arm = {
        byol = "ami-073a5d6768bf99f12"
      },
      x86 = {
        byol = "ami-0ff4a9b64ee1caabb"
      }
    },
    us-west-2 = {
      arm = {
        byol = "ami-01192096aa40dddd5"
      },
      x86 = {
        byol = "ami-01cbc4464ed36f5a2"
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
