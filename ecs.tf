resource "aws_ecs_cluster" "main" {
  name = "flask-cluster"
}

resource "aws_ecs_task_definition" "app" {
  family                   = "flask-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["EC2"]
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn

  container_definitions = jsonencode([
    {
      name  = "flask-container"
      image = "664926622058.dkr.ecr.us-east-1.amazonaws.com/flask-mysql-app:latest"

      essential = true

      portMappings = [
        {
          containerPort = 80
          hostPort      = 80
        }
      ]

      environment = [
        { name = "DB_HOST", value = "100.53.138.231" },
        { name = "DB_USER", value = "admin" },
        { name = "DB_PASSWORD", value = "Admin123*" },
        { name = "DB_NAME", value = "appdb" }
      ]
    }
  ])
}

resource "aws_ecs_service" "app_service" {
  name            = "flask-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.app.arn
  desired_count   = 1

  force_new_deployment = true

  capacity_provider_strategy {
    capacity_provider = aws_ecs_capacity_provider.ecs_cp.name
    weight            = 1
  }

  network_configuration {
    subnets          = ["subnet-0ae9a326db0a33b30"]
    security_groups  = [aws_security_group.main_sg.id]
    assign_public_ip = true
  }
}
