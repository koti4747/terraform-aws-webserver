#!/bin/bash
# This runs automatically the first time the server boots.
# It installs the Apache web server and writes a welcome page.

dnf install -y httpd
systemctl enable --now httpd

# Ask AWS which availability zone this server is in (nice detail for the page).
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 60")
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

cat > /var/www/html/index.html <<HTML
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${project}</title>
<style>
  body { font-family: system-ui, sans-serif; background:#0f1c26; color:#e6edf3;
         text-align:center; padding:90px 20px; }
  h1 { font-size:40px; margin:0 0 10px; }
  .pill { display:inline-block; background:#15232e; border:1px solid #22323f;
          border-radius:999px; padding:8px 18px; margin-top:16px; }
</style>
</head>
<body>
  <h1>🚀 It works!</h1>
  <p>This server was created automatically by <b>Terraform</b> (Infrastructure as Code).</p>
  <p class="pill">Project: ${project} &middot; Zone: $AZ</p>
</body>
</html>
HTML
