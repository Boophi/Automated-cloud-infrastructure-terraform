
provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "my-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-southeast-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "my-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-route-table"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_security_group" "web_sg" {
  name        = "web-security-group"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["YOUR_PUBLIC_IP/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-security-group"
  }
}

resource "aws_instance" "web" {
  ami                         = "ami-0df4a32278e014e45"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  key_name                    = "my-key"
  associate_public_ip_address = true

  user_data = <<-EOF
#!/bin/bash
dnf install -y httpd
systemctl enable --now httpd

cat > /var/www/html/index.html <<'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AWS Cloud Infrastructure</title>

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #0b1220;
    color: #f1f5f9;
}

header {
    padding: 25px 8%;
    border-bottom: 1px solid #263449;
    font-size: 20px;
    font-weight: bold;
    color: #38bdf8;
}

main {
    max-width: 1050px;
    margin: 75px auto;
    padding: 25px;
    text-align: center;
}

.badge {
    display: inline-block;
    padding: 10px 20px;
    border-radius: 30px;
    background: #123b32;
    color: #4ade80;
    font-size: 14px;
}

h1 {
    font-size: 48px;
    margin: 25px 0 15px;
}

h1 span { color: #38bdf8; }

.subtitle {
    color: #a8b5c7;
    font-size: 18px;
    line-height: 1.7;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
    gap: 20px;
    margin-top: 50px;
}

.card {
    background: #162235;
    border: 1px solid #293b52;
    padding: 30px 15px;
    border-radius: 14px;
}

.card h2 {
    color: #38bdf8;
    font-size: 20px;
}

.card p { color: #a8b5c7; }

footer {
    margin-top: 65px;
    color: #8493a8;
    font-size: 14px;
}

@media (max-width: 600px) {
    h1 { font-size: 34px; }
    main { margin-top: 40px; }
}
</style>
</head>

<body>
<header>☁ CLOUD ENGINEERING PROJECT</header>

<main>
    <div class="badge">● SERVER ONLINE</div>

    <h1>AWS Cloud <span>Infrastructure</span></h1>

    <p class="subtitle">
        Successfully deployed and hosted using Terraform,
        Amazon EC2 and Apache Web Server.
    </p>

    <div class="cards">
        <div class="card">
            <h2>AWS EC2</h2>
            <p>Cloud Computing</p>
        </div>

        <div class="card">
            <h2>Terraform</h2>
            <p>Infrastructure as Code</p>
        </div>

        <div class="card">
            <h2>Amazon Linux</h2>
            <p>Cloud Operating System</p>
        </div>

        <div class="card">
            <h2>Apache</h2>
            <p>Web Server</p>
        </div>
    </div>

    <footer>
        Automated Cloud Infrastructure Deployment |
        Built with AWS and Terraform
    </footer>
</main>
</body>
</html>
HTML
EOF

  user_data_replace_on_change = true

  tags = {
    Name = "my-ec2"
  }
}
