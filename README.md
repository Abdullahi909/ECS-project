# Homer on AWS ECS

A hands-on DevOps project to deploy [Homer](https://github.com/bastienwirtz/homer), an open-source application, on AWS ECS Fargate. The project brings together containerisation, AWS networking, infrastructure as code and CI/CD.

## Project status

The project is currently at the containerisation stage. I have written a multi-stage Dockerfile to build Homer and serve the application with Lighttpd. Local runtime and health-check verification are ongoing.

## Planned stages

1. Build and verify the container locally.
2. Push a versioned image to Amazon ECR.
3. Deploy to AWS manually using ECS Fargate, an Application Load Balancer and HTTPS.
4. Tear down the manual deployment and recreate the infrastructure with Terraform.
5. Automate image builds and deployments with GitHub Actions.

This README will be updated as each stage is built and verified.

## Attribution

Homer is an open-source project by [Bastien Wirtz and contributors](https://github.com/bastienwirtz/homer). This repository retains the original [Apache 2.0 licence](LICENSE).
