#!/bin/bash
# Prepare l'environnement Python apres la copie des fichiers.
set -e
cd /opt/helpdesk
chown -R ec2-user:ec2-user /opt/helpdesk
if [ ! -x /opt/helpdesk/venv/bin/python ]; then
  runuser -u ec2-user -- python3 -m venv /opt/helpdesk/venv
fi
runuser -u ec2-user -- /opt/helpdesk/venv/bin/pip install --quiet -r /opt/helpdesk/requirements.txt
