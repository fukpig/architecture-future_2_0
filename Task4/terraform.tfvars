project               = "future20"
region                = "eu-central-1"
key_name              = "my-keypair"
ssh_allowed_cidrs     = ["203.0.113.0/24"]

vpc_cidr              = "10.0.0.0/16"
public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs  = ["10.0.11.0/24", "10.0.12.0/24"]

app_port              = 8080
db_port               = 3306

bastion_instance_type = "t3.micro"
app_instance_type     = "t3.micro"
db_instance_type      = "t3.small"

bastion_root_size_gb  = 8
app_root_size_gb      = 8
db_root_size_gb       = 8
db_data_size_gb       = 20

tags = {
  Environment = "dev"
  Owner       = "data-platform"
}
