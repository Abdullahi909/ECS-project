# ECS ClickOps evidence

I deployed Homer manually on AWS before moving on to Terraform. These screenshots show the working deployment on 7 December 2026, before cleanup.

The dashboard ran on ECS Fargate behind an Application Load Balancer. Cloudflare delegated `tm.abdullahimohamed.uk` to Route 53, and an ACM certificate provided HTTPS.

## Screenshots

1. [Live dashboard](01-live-dashboard.png): Homer running at `tm.abdullahimohamed.uk` with a secure connection.
2. [ECR repository](02-ecr-image.png): the `dashboard-v1` image in the private repository.
3. [ECS cluster](03-ecs-cluster.png): an active cluster with one service and two running tasks.
4. [Service health](04-ecs-service-health.png): two desired and running tasks, a successful deployment and two healthy targets.
5. [Task definition](05-task-definition-overview.png): revision 3 running on Fargate with Linux/ARM64.
6. [Container image](06-task-image.png): the ECR image selected by its digest in the task definition.
7. [Load balancer listeners](07-alb-listeners.png): the HTTPS listener forwards to the ECS target group using the `tm` certificate.
8. [ALB security group](08-alb-security-group.png): inbound HTTP on port 80 and HTTPS on port 443.
9. [Route 53](09-route53.png): the `tm` hosted zone with an alias to the ALB and the certificate validation record.
10. [ACM certificate](10-acm-certificate.png): the certificate for `tm.abdullahimohamed.uk` is issued and in use.
11. [ECS security group](11-ecs-security-group.png): port 3000 accepts traffic from the ALB security group.
12. [Private route table](12-private-route-table.png): the default route points to a NAT gateway.
13. [Public route table](13-public-route-table.png): the default route points to the internet gateway.
14. [Subnets and availability zones](14-subnets-and-azs.png): two public and two private subnets across `eu-west-2a` and `eu-west-2d`.

## What I learned

- My first deployment failed because the ALB and tasks were in different availability zones. I corrected the subnet layout so the ALB was enabled in the task zones.
- The tasks also needed the right security group to receive traffic from the ALB on port 3000.
- The certificate for the main domain did not cover `tm`. I requested and validated a separate certificate for the subdomain.

The HTTP listener was still forwarding to the target group when these screenshots were taken. An HTTP-to-HTTPS redirect was not configured in the captured setup.
