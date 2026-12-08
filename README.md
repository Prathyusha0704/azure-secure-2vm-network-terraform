# Secure 2-VM Network on Azure Using Terraform

## Project Overview

This project demonstrates the implementation of a secure
two-virtual-machine network architecture using Microsoft Azure
and Terraform.

A Windows virtual machine acts as a jump box to provide
controlled access to a private Ubuntu Linux virtual machine.

## Architecture

Laptop → RDP → Windows VM1 (Jump Box)
Windows VM1 → SSH → Ubuntu VM2 (Private Server)

## Technologies Used

- Microsoft Azure
- Terraform
- Windows Server(Public IP)
- Ubuntu 22.04
- Virtual Network (VNet)
- Subnets
- Network Security Groups (NSGs)
- RDP and SSH

## Azure Infrastructure

| Resource | Configuration |
|---|---|
| Resource Group | rg-secure-2vm-lab |
| Region | Central India |
| Virtual Network | vnet-lab |
| Address Space | 10.0.0.0/16 |
| VM1 | vm1-jumpbox |
| VM1 Private IP | 10.0.1.4 |
| VM2 | vm2-private |
| VM2 Private IP | 10.0.2.4 |
| VM2 Public IP | None |

## Security Configuration

1. RDP access to VM1 is restricted to the administrator's public IP.
2. VM2 does not have a public IP address.
3. SSH access to VM2 is allowed only from VM1's private IP.
4. Separate subnets provide network segmentation.
5. NSGs control inbound network traffic.

## Terraform Files

- main.tf – Azure infrastructure definitions.
- variables.tf – Input variables.
- outputs.tf – Deployment outputs.
- .gitignore – Excludes sensitive and temporary files.

## Connectivity Verification

- Verified laptop-to-VM1 RDP connectivity.
- Verified VM1-to-VM2 SSH connectivity.
- Verified direct laptop-to-VM2 SSH access was blocked.

## Infrastructure Cleanup

After completing the project and connectivity tests,
Terraform was used to delete the Azure infrastructure.

Command:

```bash
terraform destroy
```

## Project Status

Completed. Azure project resources were deleted after verification.

## Author

K Prathyusha