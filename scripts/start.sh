#!/bin/bash
# Recharge systemd puis (re)demarre HelpDesk et Nginx.
set -e
cp /opt/helpdesk/deploy/helpdesk.service /etc/systemd/system/helpdesk.service
systemctl daemon-reload
systemctl enable helpdesk
systemctl restart helpdesk
systemctl enable nginx
systemctl start nginx
