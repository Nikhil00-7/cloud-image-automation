                                  Cloud-based Image Processing Pipeline with AWS Lambda and S3

## Overview

This project automates image processing in the cloud. When an image is uploaded to an S3 bucket, an AWS Lambda function written in Python is triggered to convert the image into multiple formats (e.g., JPG, PNG, WebP). Processed images are uploaded to separate S3 buckets, while CloudWatch monitors Lambda execution logs and sends alerts via SNS for any errors.

## Key Features

* Automatic Image Conversion: Converts uploaded images into 5 different formats using Python's image processing libraries (e.g., Pillow).
* Cloud Storage Management: Saves processed images to designated S3 buckets.
* Monitoring & Alerts:
  * Uses CloudWatch to monitor Lambda logs and metrics.
  * Sends notifications via SNS if an error occurs or threshold is breached.
* Serverless Architecture: Fully managed, scalable AWS services without the need for servers.


## Technologies Used

* AWS S3 – Storage for input and output images
* AWS Lambda (Python) – Serverless function for image conversion
* AWS CloudWatch – Logs and monitoring
* AWS SNS – Notification service
* Python Libraries: Pillow, boto3
* Terraform – Infrastructure as Code for provisioning all AWS resources


## Terraform Infrastructure

This project uses Terraform to create and manage AWS resources in a modular, reusable way.

* Resources Provisioned


1) S3 Buckets
  * Input bucket for uploading raw images.
  * Multiple output buckets for processed images in different formats (JPG, PNG, WebP, etc.).
  * Versioning enabled and lifecycle rules for automatic cleanup.
2) Lambda Function
  * Python Lambda triggered by S3 object creation events.
  * Converts images into multiple formats and uploads them to output buckets.
  * IAM role with least-privilege policies for S3 access and logging.
3) S3 Event Triggers
  * Configured to invoke Lambda automatically when a new image is uploaded to the input bucket.
4) SNS Topic
  * Sends notifications when Lambda execution fails or CloudWatch alarms are triggered.
5) CloudWatch Monitoring
  * Logs Lambda executions and metrics.
  * Alarms for error counts or performance thresholds.



  ## Terraform Folder Structure

├── lambda/                      # Python Lambda code + requirements.txt
├── modules/                     # Reusable Terraform modules
│   ├── s3/                      # Input & output S3 buckets
│   ├── lambda_function/         # Lambda function, IAM role, layer (if used)
│   ├── s3_trigger/              # S3 event notifications + Lambda permissions
│   ├── sns/                     # SNS topic for alerts
│   └── monitoring/              # CloudWatch alarms, metric filters, log groups
├── main.tf                      # Root module - wires everything together
├── variables.tf                 # Terraform variables
├── outputs.tf                   # Outputs like bucket names, Lambda ARN, SNS ARN
├── provider.tf                  # AWS provider config
├── terraform.tfvars.example     # Example variable values (do NOT commit secrets!)
├── build_layer_docker.sh        # (Optional) Builds custom Lambda layer with Pillow
└── ProjectDiagram.png           # Architecture diagram



## How It Works

1) Upload an image to the source S3 bucket.
2) Lambda function triggers automatically.
3) Python code in Lambda converts the image into multiple formats.
4) Converted images are uploaded to designated output S3 buckets.
5) CloudWatch monitors Lambda execution; SNS sends alerts if issues occur.


## How to Deploy with Terraform
1) Initialize Terraform:
   
      terraform init

2) Review the planned changes:
     
      terraform plan 

3) Apply the infrastructure:
      
      terraform apply -var-file="terraform.tfvars"

4) Verify resources in the AWS Console (S3, Lambda, SNS, CloudWatch).



## Potential Improvements

* Support more image formats – like GIF, HEIC, or TIFF.
* Add watermarks or text overlays – useful for branding or copyright protection.
* Optimize Lambda memory/execution – handle very large images faster and cheaper.
* Web dashboard for visualization – a UI to see uploaded and processed images.
* Authentication/Access control – restrict who can upload images to the S3 bucket.
