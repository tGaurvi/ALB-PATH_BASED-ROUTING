#!/bin/bash

apt-get update
apt-get install nginx -y

systemctl start nginx

echo "<h1>Registration Server Details</h1><p><strong>Hostname:</strong>${hostname}</p><p><sstrong>IP Address:</strong>$(hostname -l | cut-d"" -f1)</p>">/var/www/html/registration/index.html

systemctl restart nginx