
#!/bin/bash
set -euxo pipefail

# Install Apache and Git
yum install -y httpd git

# Download Netflix website
git clone https://github.com/CleverProgrammers/pwj-netflix-clone.git /tmp/netflix-app

# Copy website files to Apache directory
cp -a /tmp/netflix-app/. /var/www/html/
rm -rf /var/www/html/.git

# Start and enable Apache
systemctl enable --now httpd

# Verify local website
curl -f http://localhost/
