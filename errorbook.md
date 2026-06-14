# Terraform Learning Notes & Troubleshooting Log

This document contains important concepts, troubleshooting notes, and learnings gathered while building AWS infrastructure using Terraform.

---

# 1. Terraform Output Error

## Error

```bash
terraform plan

Error: Unsupported attribute

on network_module/output.tf line 3, in output "vpc_name":
3: value = aws_vpc.tasklikho_vpc.Name

This object has no argument, nested block, or exported attribute named "Name".
```

## Root Cause

Terraform resources do not expose tags directly as attributes.

The VPC resource does not have an attribute named:

```hcl
aws_vpc.tasklikho_vpc.Name
```

or

```hcl
aws_vpc.tasklikho_vpc.name
```

## Solution

Access the value from the tags map:

```hcl
aws_vpc.tasklikho_vpc.tags["Name"]
```

## Learning

Resource tags are stored inside the `tags` map and should be accessed using:

```hcl
resource.tags["TagName"]
```

---

# 2. Route Table, CIDR Block & Internet Gateway

A Route Table determines how network traffic is routed.

Each route contains two important components:

## CIDR Block (Destination)

Specifies where the traffic wants to go.

Example:

```hcl
cidr_block = "0.0.0.0/0"
```

Meaning:

* Matches all IPv4 addresses.
* Represents the entire internet.

---

## Gateway ID (Next Hop)

Specifies where the traffic should be forwarded.

Example:

```hcl
gateway_id = aws_internet_gateway.tasklikho_igw.id
```

Meaning:

* Send traffic to the Internet Gateway.
* The Internet Gateway forwards traffic outside the VPC.

---

## Example Route

```hcl
route {
  cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.tasklikho_igw.id
}
```

Meaning:

```text
Any Internet Traffic
        ↓
Internet Gateway
        ↓
Internet
```

---

## Public EC2 Internet Access Requirements

For a public EC2 instance to access the internet:

### 1. Internet Gateway

Must be attached to the VPC.

### 2. Route Table

Must contain:

```text
0.0.0.0/0 → Internet Gateway
```

### 3. Public IP Address

The instance must have either:

* Public IP
* Elastic IP

---

## What Happens If...

### Internet Gateway Missing

Result:

* No internet access.
* Route exists but traffic has nowhere to go.

---

### Route Missing

Result:

* Internet Gateway exists.
* Traffic never reaches it.
* No internet access.

---

### Public IP Missing

Result:

* Traffic can leave the VPC.
* Return traffic cannot reach the instance.
* Internet access fails.

---

## Key Concept

```text
Route Table = Destination + Next Hop
```

### CIDR Block

Defines:

```text
Where traffic wants to go
```

### Gateway ID

Defines:

```text
Where traffic should be sent next
```

---

# 3. Security Group Rules

## Ingress Rules

Ingress controls incoming traffic.

Examples:

* HTTP (80)
* HTTPS (443)
* SSH (22)

Example:

```text
Internet → EC2
```

Ingress rules determine whether the traffic is allowed.

---

## Egress Rules

Egress controls outgoing traffic.

Example:

```text
EC2 → Internet
```

Egress rules determine whether the traffic can leave the instance.

---

# 4. Attaching Security Groups to EC2

Terraform:

```hcl
vpc_security_group_ids = [aws_security_group.tasklikho-sg.id]
```

## Why Use Square Brackets []?

Because:

```hcl
vpc_security_group_ids
```

expects a list of Security Group IDs.

Even if only one Security Group exists, Terraform still expects a list.

Example:

```hcl
vpc_security_group_ids = [
  aws_security_group.tasklikho-sg.id
]
```

This creates a list containing a single Security Group ID.

---

## Multiple Security Groups Example

```hcl
vpc_security_group_ids = [
  aws_security_group.web_sg.id,
  aws_security_group.ssh_sg.id
]
```

An EC2 instance can be attached to multiple Security Groups.

Terraform therefore expects:

```text
List(String)
```

rather than a single string.

---

