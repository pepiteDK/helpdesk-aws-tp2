#!/bin/bash
# Arrete le service HelpDesk avant le remplacement des fichiers.
systemctl stop helpdesk || true
exit 0
