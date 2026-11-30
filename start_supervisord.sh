#!/bin/bash

# Starts the supervisor service if it is not running
# Assumes that the conf is in the specified directory

# can also find the conf file by running:
# sudo find / -name "supervisord.conf" 2>/dev/null

sudo $(which supervisord) -c /etc/supervisor/supervisord.conf