#!/bin/bash

###################################
# Author: Pooja Anjaneyulu
# Date: 09/18/2025
#
# This script outputs the node health
#
# Version: v1
####################################

#Debug mode: prints the command and the result
set -x
set -e #exit the script when there's an error
set -o pipefail 

#Printing disk space
df -h

#Printing memory
free -g

#Printing Cpu's
nproc

#Printing process ID of the running process amazon
ps -ef | grep "amazon" | awk -F" " '{print $2}'
