Terraform AWS S3 Static Website

This project uses Terraform to deploy a simple and fully public static website infrastructure on Amazon Web Services (AWS) S3.

The main goal is to meet the requirements of a practical exercise that includes managing permissions, policies, and programmatically uploading content.

Architecture

The deployed infrastructure includes the following resources managed by Terraform:

aws_s3_bucket: The primary bucket hosting the web content.

aws_s3_bucket_public_access_block: Configuration to disable public access blocks (Requirement 4).

aws_s3_bucket_policy: Policy that grants s3:GetObject permission to * (anyone) for all objects (Requirement 5).

aws_s3_bucket_website_configuration: Configuration defining index.html and error.html as the index and error pages, respectively (Requirement 6).

aws_s3_object: Resources used to upload the content (index.html and error.html) directly from the Terraform code (Requirement 8).

Deployment

Follow these steps to deploy the infrastructure using Terraform.

1. Prerequisites

Install Terraform.

Have the AWS CLI configured with credentials that have permissions to create S3 resources.

Edit variables.tf to provide a globally unique bucket name.

2. Initialization

Navigate to the project folder in your terminal and initialize Terraform:

terraform init


3. Planning and Application

Review the execution plan and then apply the changes. This will create the bucket, configure permissions, and upload the HTML files.

terraform plan
terraform apply --auto-approve


4. Verification

Once the apply is successful, Terraform will display the website endpoint in the output:

Output:
website_endpoint = "nombre-unico-del-bucket.s3-website-us-east-1.amazonaws.com"


Open this link in your browser to verify that index.html and error.html load correctly.

Resource Cleanup

To avoid incurring unnecessary costs, it is crucial to delete all resources after completing the exercise.

Run the destroy command:

terraform destroy --auto-approve


This command will delete the S3 bucket and all associated configurations, including the objects uploaded by Terraform.

Repository Structure

.
├── main.tf                 # Defines all AWS resources and logic.
├── variables.tf            # Defines configurable variables (region, bucket name, tags).
├── index.html              # Main content of the static website.
├── error.html              # Content for the 404 error page.
└── .gitignore              # Ignores Terraform state files (.tfstate) and generated directories.
