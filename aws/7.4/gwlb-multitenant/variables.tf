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

// AMIs for FGTVM-7.4.14
variable "fgtami" {
  type = map(any)
  default = {
    af-south-1 = {
      arm = {
        byol = "ami-09799ea3deec2722b"
      },
      x86 = {
        byol = "ami-0161a2d9ee110c4bb"
      }
    },
    ap-east-1 = {
      arm = {
        byol = "ami-09a58b50037e232a4"
      },
      x86 = {
        byol = "ami-0a5cb1e282b98ae14"
      }
    },
    ap-east-2 = {
      arm = {
        byol = "ami-0530ef1f1e2d651d9"
      },
      x86 = {
        byol = "ami-00c8af6d82f3c1ab8"
      }
    },
    ap-northeast-1 = {
      arm = {
        byol = "ami-06f6403c72726c0cb"
      },
      x86 = {
        byol = "ami-010c17199ebaaffdc"
      }
    },
    ap-northeast-2 = {
      arm = {
        byol = "ami-0910764b5d5a6e0fe"
      },
      x86 = {
        byol = "ami-0702d78ec9d8c5d31"
      }
    },
    ap-northeast-3 = {
      arm = {
        byol = "ami-049a50883a4ec9881"
      },
      x86 = {
        byol = "ami-049735f3c1f71651e"
      }
    },
    ap-south-1 = {
      arm = {
        byol = "ami-0df1a557db8e6721f"
      },
      x86 = {
        byol = "ami-02b7108ef984f1a8d"
      }
    },
    ap-south-2 = {
      arm = {
        byol = "ami-0c5e6dda0c2025cd8"
      },
      x86 = {
        byol = "ami-02c8cd13c6b8d67a1"
      }
    },
    ap-southeast-1 = {
      arm = {
        byol = "ami-07fc13ba37e873195"
      },
      x86 = {
        byol = "ami-0018e183339e63e06"
      }
    },
    ap-southeast-2 = {
      arm = {
        byol = "ami-016a18f02c114fde3"
      },
      x86 = {
        byol = "ami-0220942c2c2e5700a"
      }
    },
    ap-southeast-3 = {
      arm = {
        byol = "ami-01cf6c556787f17a6"
      },
      x86 = {
        byol = "ami-0c4d4659522faf655"
      }
    },
    ap-southeast-4 = {
      arm = {
        byol = "ami-00f630642e17778bb"
      },
      x86 = {
        byol = "ami-0d4d6f8e2e188031c"
      }
    },
    ap-southeast-5 = {
      arm = {
        byol = "ami-02341630f919a4906"
      },
      x86 = {
        byol = "ami-0fd399dcf2f9e004b"
      }
    },
    ap-southeast-6 = {
      arm = {
        byol = "ami-087080447db80ef4c"
      },
      x86 = {
        byol = "ami-0e9fb5145059ebed5"
      }
    },
    ap-southeast-7 = {
      arm = {
        byol = "ami-0b8d39c312efd9efe"
      },
      x86 = {
        byol = "ami-0686257dcf6f337d1"
      }
    },
    ca-central-1 = {
      arm = {
        byol = "ami-07ff93c9ad6f06adb"
      },
      x86 = {
        byol = "ami-023cca29b01f455ec"
      }
    },
    ca-west-1 = {
      arm = {
        byol = "ami-0f12ce8d3ed920116"
      },
      x86 = {
        byol = "ami-031c430173241bdcb"
      }
    },
    eu-central-1 = {
      arm = {
        byol = "ami-0108dff86791849b9"
      },
      x86 = {
        byol = "ami-0e78ac0c425fe0967"
      }
    },
    eu-central-2 = {
      arm = {
        byol = "ami-0e626cdbbc10b37bd"
      },
      x86 = {
        byol = "ami-0b9357923d0674409"
      }
    },
    eu-north-1 = {
      arm = {
        byol = "ami-0d9668735038eb86e"
      },
      x86 = {
        byol = "ami-0f11096cabc322a14"
      }
    },
    eu-south-1 = {
      arm = {
        byol = "ami-06572ea3d8bd94999"
      },
      x86 = {
        byol = "ami-074af929ae00c6906"
      }
    },
    eu-south-2 = {
      arm = {
        byol = "ami-0ac9de6636e56b7d3"
      },
      x86 = {
        byol = "ami-03b19ae7e2db33832"
      }
    },
    eu-west-1 = {
      arm = {
        byol = "ami-085f68f913e77c718"
      },
      x86 = {
        byol = "ami-08ef9456d7d67d01f"
      }
    },
    eu-west-2 = {
      arm = {
        byol = "ami-0c207203d54b5f857"
      },
      x86 = {
        byol = "ami-0ffd19616905d6230"
      }
    },
    eu-west-3 = {
      arm = {
        byol = "ami-0a76bc34f47b05edf"
      },
      x86 = {
        byol = "ami-0f14fa3733846410e"
      }
    },
    il-central-1 = {
      arm = {
        byol = "ami-0353cfb546b66f0be"
      },
      x86 = {
        byol = "ami-0eaf8b6903d1456ba"
      }
    },
    mx-central-1 = {
      arm = {
        byol = "ami-042cf3a56dbedaf24"
      },
      x86 = {
        byol = "ami-0293fff07659200ed"
      }
    },
    sa-east-1 = {
      arm = {
        byol = "ami-0ea3f5099b9cbfb6f"
      },
      x86 = {
        byol = "ami-0e1e38ec41b7b408e"
      }
    },
    us-east-1 = {
      arm = {
        byol = "ami-0b50969d5fda7f73a"
      },
      x86 = {
        byol = "ami-06174cdd37694b8a5"
      }
    },
    us-east-2 = {
      arm = {
        byol = "ami-0179f15cd05c13472"
      },
      x86 = {
        byol = "ami-02a115bd458c244f3"
      }
    },
    us-west-1 = {
      arm = {
        byol = "ami-078831cffcd075be0"
      },
      x86 = {
        byol = "ami-067eab10f5c80477e"
      }
    },
    us-west-2 = {
      arm = {
        byol = "ami-0454fc8ebb6af47f7"
      },
      x86 = {
        byol = "ami-0910b8a02faee91e7"
      }
    }
  }
}


// AMIs 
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
