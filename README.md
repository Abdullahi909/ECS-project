# Homer on AWS ECS

A work-in-progress DevOps project deploying [Homer](https://github.com/bastienwirtz/homer), an open-source dashboard, on AWS ECS Fargate. I am using the project to practise containerisation, AWS networking, infrastructure as code and deployment automation.

## Project status

The manual AWS deployment (ClickOps) is complete. The project is now at the Terraform stage, with infrastructure as code and CI/CD still to be implemented.

| Stage | Status |
| --- | --- |
| Containerise Homer and test locally | Complete |
| Push the image to Amazon ECR | Complete |
| Deploy the application manually with AWS | Complete |
| Recreate the infrastructure with Terraform | Current stage |
| Automate build and deployment | Planned |

Screenshots of the manual deployment are available in [evidence/clickops](evidence/clickops/).

## Architecture

The diagram describes the target architecture for the Terraform stage: two availability zones, each with a public subnet for the ALB and a private subnet for the Fargate service. One NAT gateway is planned in a public subnet for outbound access from both private subnets. Task security-group rules and route tables will be defined in Terraform.

![Homer on AWS ECS target architecture](docs/homer-ecs-architecture.png)

Traffic is intended to reach the Application Load Balancer through the Route 53 record. An ACM certificate provides HTTPS, and the load balancer forwards requests to the ECS service. The task definition references the Homer image in ECR.

## My contribution

Homer is an existing open-source application. My work in this project is the DevOps setup around it:

- Created a multi-stage Dockerfile to build the site and serve it with Lighttpd as a non-root user.
- Added a `/health` response and verified the container locally.
- Pushed the image to ECR and completed the manual AWS deployment stage.
- Am moving the manual infrastructure into Terraform; the project-specific deployment pipeline is still planned.

The application source and existing workflows in this repository come from Homer; they are not evidence of an ECS deployment pipeline.

## Run locally

From the project directory, build the image and start the container:

```bash
docker build -t homer:local .
docker run --rm -p 3000:3000 homer:local
```

Open `http://localhost:3000`, or use another terminal to check the health endpoint:

```bash
curl -i http://localhost:3000/health
```

The local test returned `200 OK` and `{"status": "ok"}`. The response is a static file: it checks that the web server can serve the file, not the health of other services. The tested response used the generic `application/octet-stream` content type; applications that require a JSON content type would need that configured.

## Debugging and lessons learned

- **Application configuration:** Lighttpd needed a `PORT` environment variable; publishing a Docker port alone did not set it.
- **Container identity:** Investigated a log permission error and ran the runtime container as the Lighttpd user.
- **Health checks:** A successful home page did not guarantee that `/health` existed; testing the endpoint exposed the missing response.

## Next steps

1. Implement and verify the Terraform infrastructure, including network access, ECS, the load balancer, IAM and DNS.
2. Confirm the ECR image has a version or commit-SHA tag, and verify the deployed HTTPS and `/health` endpoints.
3. Add a project-specific CI/CD pipeline and deployment verification.
4. Add ClickOps evidence and Terraform setup instructions when available.

## Attribution

[Homer](https://github.com/bastienwirtz/homer) is an open-source project by Bastien Wirtz and contributors. This repository retains the original [Apache 2.0 licence](LICENSE).
