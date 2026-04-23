
STACK_PREFIX ?= unique-prefix
REGION ?= ap-southeast-2
BUCKET_NAME ?= ${STACK_PREFIX}-s3-bucket

.PHONY: help
help:
	@cat $(MAKEFILE_LIST) \
		| grep -e "^[a-zA-Z0-9_\-]*: *.*## *" \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

s3: ## Setup an S3 bucket
	aws cloudformation deploy \
		--template-file ./s3.yaml \
		--stack-name ${STACK_PREFIX}-s3-bucket \
		--capabilities CAPABILITY_IAM CAPABILITY_NAMED_IAM CAPABILITY_AUTO_EXPAND \
		--region ${REGION} \
		--parameter-overrides \
			BucketName=${STACK_PREFIX}-${BUCKET_NAME} \
			Region=${REGION} \
		--no-fail-on-empty-changeset \
    	--disable-rollback

s3_down: ## Tear down the S3 bucket 
	aws s3 rm s3://${BUCKET_NAME} --recursive
	aws cloudformation delete-stack \
		--stack-name ${STACK_PREFIX}-s3-bucket \
		--region ${REGION}
