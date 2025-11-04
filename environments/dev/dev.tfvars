cidr_block        = "10.0.0.0/16"
public_subnets    = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets   = ["10.0.11.0/24", "10.0.12.0/24"]
azs               = ["us-east-1a", "us-east-1b"]

cluster_name      = "car-catalog-dev"
app_family        = "car-catalog-dev"
ecs_cpu           = 256
ecs_memory        = 512

ecs_desired_count = 1
container_name    = "car-catalog-app"
container_port    = 5000
target_port       = 5000

rds_instance_class = "db.t3.micro"
rds_db_name       = "devdb"
rds_db_user       = "devuser"
rds_db_password   = "devpassword"
redis_node_type   = "cache.t2.micro"

s3_bucket_name    = "car-catalog-dev"
service_name      = "car-catalog-service"