#1.vpc
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "my-vpc"
  }
}

#2.subnets
resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidr
  availability_zone = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidr
  availability_zone = var.availability_zone
  tags = {
    Name = "private-subnet"
  }
}

#3 Internet gateway
resource "aws_internet_gateway" "igw"{
  vpc_id=aws_vpc.main.id
  tags={
    Name = "main-igw"
  }
}

#4 Nat gateway and elastic IP
resource "aws_eip" "nat_eip" {
  domain = "vpc"
  depends_on =[aws_internet_gateway.igw]
}

resource "aws_nat_gateway" "ngw"{
  allocation_id=aws_eip.nat_eip.id
  subnet_id=aws_subnet.public.id
  tags={
    Name = "main-nat"
  }

}
#5 Route table

resource "aws_route_table" "public"{
  vpc_id=aws_vpc.main.id
  route{
    cidr_block="0.0.0.0/0"
    gateway_id=aws_internet_gateway.igw.id
  }
tags={
  Name="route-public"
} 
}

resource "aws_route_table" "private"{
  vpc_id=aws_vpc.main.id
  route{
    cidr_block="0.0.0.0/0"
    gateway_id=aws_nat_gateway.ngw.id

  }
  tags ={
    Name= "route-private"
  }
}

#6 route table associations

resource "aws_route_table_association" "public"{
  subnet_id=aws_subnet.public.id
  route_table_id=aws_route_table.public.id
}

resource "aws_route_table_association" "private"{
  subnet_id=aws_subnet.private.id
  route_table_id=aws_route_table.private.id
}

#7 Ec2 instances
resource "aws_instance" "public_instance"{
  ami=var.ami_id
  instance_type= var.instance_type
  subnet_id=aws_subnet.public.id
  tags={
    name="ec2-public"
  }
}

resource "aws_instance" "private_instance"{
  ami=var.ami_id
  instance_type= var.instance_type
  subnet_id=aws_subnet.private.id
  tags={
    name="ec2-private"
  }
}


