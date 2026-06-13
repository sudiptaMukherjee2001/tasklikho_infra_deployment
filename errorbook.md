1 .  terraform plan
╷
│ Error: Unsupported attribute
│ 
│   on network_module/output.tf line 3, in output "vpc_name":
│    3:   value=aws_vpc.tasklikho_vpc.Name
│ 
│ This object has no argument, nested block, or exported attribute named "Name".
╵


Sol-> use this "aws_vpc.tasklikho_vpc.tags["Name"]" 
      instead of this -> aws_vpc.tasklikho_vpc.name

2 . in rt we have to specify the 

route {
    cidr_block = "0.0.0.0/0"             # Represents the entire internet
    gateway_id = aws_internet_gateway.igw.id # References your Internet Gateway ID
  }

ans -> it basically tells ,

### Route Table, CIDR Block and Internet Gateway

A Route Table decides where network traffic should go.

Each route has two important parts:

#### 1. CIDR Block (Destination)

Specifies the destination network for the traffic.

Example:
0.0.0.0/0

Meaning:

* Match all IPv4 addresses.
* Represents "anywhere on the internet".

#### 2. Gateway ID (Next Hop)

Specifies where the traffic should be sent next.

Example:
gateway_id = aws_internet_gateway.tasklikho_igw.id

Meaning:

* Send the traffic to the Internet Gateway.
* The Internet Gateway forwards the traffic outside the VPC to the internet.

### Example Route

0.0.0.0/0 → Internet Gateway

Meaning:
"Any traffic going outside the VPC should be sent to the Internet Gateway."

### Public EC2 Internet Access Requirements

For a public EC2 instance to access the internet, all of the following are required:

1. Internet Gateway attached to the VPC.
2. Route Table containing:
   0.0.0.0/0 → Internet Gateway
3. Public IP or Elastic IP assigned to the EC2 instance.

### What Happens If...

#### Internet Gateway is missing

* EC2 cannot communicate with the internet.
* Route exists but there is no gateway to forward traffic.

#### Route to Internet Gateway is missing

* Internet Gateway exists but traffic never reaches it.
* EC2 cannot access the internet.

#### Public IP is missing

* Traffic can leave through the Internet Gateway.
* Responses cannot return to the private IP address.
* EC2 cannot access the internet directly through the Internet Gateway.

### Key Idea

Route Table = Destination + Next Hop

CIDR Block = Where the traffic wants to go.

Gateway ID = Which gateway/service should handle the traffic next.

