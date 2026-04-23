# Simple Storage Service

This folder includes a `Makefile` for provisioning and tearing down an AWS S3 bucket using CloudFormation.

## Run the Makefile

From this directory:

```bash
make help
```

The `help` target lists available commands and a short description.

## AWS CLI login

Before running any Makefile commands, authenticate with AWS CLI:

```bash
aws configure
```

Enter your AWS Access Key ID, Secret Access Key, default region, and default output format when prompted. Alternatively, if you use named profiles:

```bash
aws configure --profile myprofile
```

Then run commands with the profile:

```bash
AWS_PROFILE=myprofile make s3
```

## Available targets

- `make s3` — deploys the S3 bucket stack
- `make s3_down` — deletes the S3 bucket and stack

## Optional parameters

The Makefile supports the following environment variables:

- `STACK_PREFIX` — prefix used for the CloudFormation stack and bucket name
- `REGION` — AWS region for deployment (default: `ap-southeast-2`)
- `BUCKET_NAME` — bucket name suffix (default: `${STACK_PREFIX}-s3-bucket`)

Example with custom values:

```bash
make s3 STACK_PREFIX=myproject REGION=us-east-1
```

## Tear down

```bash
make s3_down STACK_PREFIX=myproject REGION=us-east-1 BUCKET_NAME=myproject-s3-bucket
```

> Note: `make s3_down` removes all objects in the bucket before deleting the CloudFormation stack.

