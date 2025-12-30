Static S3 Website 

What is a Static S3 Website?

BENEFITS- Static websites avoid server-side complexity. Instead of generating content on request, they serve pre-built HTML files directly to the browser. This results in faster load times, better security, and improved scalability.

Common examples of S3 static websites include:

Portfolios and Resumes: Photographers, designers, and developers often use S3 to host simple, image-heavy portfolios, as the content changes infrequently and does not require server-side logic.
Blogs and Documentation Sites: Many modern blogs and documentation sites are generated as static HTML files using tools like Jekyll, Hugo, or Gatsby, making them ideal for S3 hosting.
Simple Marketing or Landing Pages: A basic page advertising a product or service, collecting leads (via a third-party form provider), can be hosted entirely on S3.

Creating a Static Website Using the AWS Console

1. Create an S3 Bucket

-Open the AWS Management Console
-Go to S3
-Click Create bucket
-Choose General purpose
-Enter a globally unique bucket name
-Choose a region

2. Bucket Settings

-Object Ownership
-Set to ACLs disabled (recommended)
-Block Public Access
-Uncheck Block all public access
-Acknowledge the warning (this is required for public websites)
-Leave the rest as default and create the bucket

3. Upload Website Files

-Open the bucket
-Click Upload
-Upload your website files (e.g. index.html, images, CSS) by clikcing or dragging files over into bucket
-Click Upload

4. Add a Bucket Policy (Public Read Access)

-Go to the Permissions tab
-Scroll to Bucket policy → click Edit
-Click Policy generator or paste the policy manually
-Replace YOUR-BUCKET-NAME with your actual bucket name
-Save changes

5. Verify Public Access

-Open the Objects tab
-Click an uploaded file (e.g. an image)
-Copy the Object URL
-Paste it into a browser — the file should load successfully

6. Enable Static Website Hosting

-Go to the Properties tab
-Scroll to Static website hosting
-Click Edit
-Enable Static website hosting
-Hosting type: Host a static website
-Index document: index.html
-(Optional) Error document: error.html
-Save changes

7. Access the Website

-Copy the Bucket website endpoint
-Paste it into your browser

⚠️ Note:

S3 static website endpoints support HTTP only, not HTTPS

Do not use the S3 object endpoint for the website

8. Teardown (S3 Bucket)

-Select Bucket
-Select Empty Bucket
-Type “permanently delete”
-Click Empty
-Green banner will show successful
-Click Exit
-You can keep the bucket name (no change required)




Static S3 Website Terraform

Initial Setup

-Create a folder on your local PC
-Name the folder static-s3-website
-Open Terminal and path your way to folder
-Include .gitignore file and Authentication file 
-Type command → code space . to open and load modules into VSC

In Virtual Studio Code

-Create resources → this builds your infrastructure

Notes 

Configuration that is Not Default Settings
1. add bucket policy
2. disable block all public access
3. enable Static Website Hosting
4. upload objects


VS Code

 1. 0-Auth.tf- check for the right provider, version, region, source and make necessary edits
 # Terraform configuration block
# This defines the minimum Terraform version and required providers
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# AWS Provider configuration
# This tells Terraform how to connect to AWS
provider "aws" {
  region = "us-east-2"
  profile = "default"

}
terraform init (Successful)

2. Add new module 01-bucket.tf
-Use Terraform Registry
-AWS S3 bucket template
-Copy and paste template into your file and make necessary edits

resource "aws_s3_bucket" "website" {
  bucket_prefix = "website"
  force_destroy = true

  Note: In AWS Console, you have to empty the bucket first before deleting it. if you include this argument force destroy in Terraform, this will cause the bucket with objects to be destroyed automatically along with the bucket
  
  tags = {
    Name        = "website bucket"
     }
}


3) Add new module 02-bucket-config.tf

-Terraform Registry → copy aws_s3_bucket_website_configuration to VS Code
-Resource bucket = aws_s3_bucket.website.id
-You can keep index.html and error.html unless you change the names
-Add Public Access Block

Basic template:

aws_s3_bucket_public_access_block "example"
bucket = aws_s3_bucket.example.id
block_public_acls = true → Yes
block_public_policy = true → Yes
ignore_public_acls = true → Yes
restrict_public_buckets = true → Yes
(If set to false → No)

Bucket Policy

-Copy resource bucket policy template from Terraform Registry
-Copy and save bucket policy from AWS policy that you created
-Paste, then make edits

Wrap:

"${aws_s3_bucket.website.arn}/*" arn:aws:s3:::bucket-name/*
This will give ARN:
This is what we want under Resource in the Bucket Policy


Important Notes

We need to tell Terraform to evaluate
#1 expression first → it will evaluate in string first
Make sure it’s wrapped in braces
It will return the value of the attribute and then convert it to a string if it’s not already a string

4) Add new module 03-objects.tf

-Template in aws_s3_object
-Copy and paste objects

Recommend:

Make new seperate files, one for image.jpg, index.html, and error.html
Then drag each file for your local and drop in each matching file created
Copy relative path file for each file into your objects folder so that you can possibly create a shorter path to get objects

-Make edits:
bucket → bucket name
key → index.html (this is your object)
source → where it’s coming from (the path your object comes from)
content_type = "text/html"

Notes:

-copy relative path only
-Repeat for image
-Repeat for error.html
-Make sure the path names match.

Terraform Validate
Terraform Plan
Terraform Apply- yes

All should be created fine. Check errors if any.
Go to output and Static S3 Website link should show. Click and Open for verification

Terraform Destroy
----------------------------------------------------------------------------------------------------------------
