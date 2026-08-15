resource_groups = {
  rg1 = {
    name     = "sandbox-rg"
    location = "centralindia"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "sandbox-vnet"
    location            = "centralindia"
    resource_group_name = "sandbox-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "sandbox-subnet1"
    resource_group_name  = "sandbox-rg"
    virtual_network_name = "sandbox-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ips = {
  sandbox_pip01 = {
    name                = "sandbox-pip01"
    resource_group_name = "sandbox-rg"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

nics = {
  nic1 = {
    name                          = "sandbox-nic01"
    location                      = "centralindia"
    resource_group_name           = "sandbox-rg"
    subnet_key                    = "subnet1"
    private_ip_address_allocation = "Dynamic"
  }
}