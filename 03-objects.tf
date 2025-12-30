resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.website.bucket
  key    = "index.html"
  source = "/Users/punchie/Documents/lab/index.html"
  content_type = "text/html"

  etag = filemd5("/Users/punchie/Documents/lab/index.html")
}

resource "aws_s3_object" "error" {
  bucket = aws_s3_bucket.website.bucket
  key    = "error.html"
  source = "/Users/punchie/Documents/lab/error.html"
  content_type = "text/html"

  etag = filemd5("/Users/punchie/Documents/lab/error.html")
}

resource "aws_s3_object" "image" {
  bucket = aws_s3_bucket.website.bucket
  key    = "image.jpg"
  source = "/Users/punchie/Documents/lab/image.jpg"
  content_type = "image/jpeg"

  etag = filemd5("/Users/punchie/Documents/lab/image.jpg")
}