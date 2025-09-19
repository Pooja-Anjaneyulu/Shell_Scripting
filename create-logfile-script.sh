#!/bin/bash

#Create a fikder
logfile_folder="/var/log/logfile_folder"

#Timestamp
timestamp=$(date +"%Y%m%d_%H%M%S")

#Go the folder
cd "$logfile_folder"

#I want create files every 5 minuts with timestamp
touch "logfile_$timestamp.log"

#send the created log to someother place
echo "Created logfile_$timestamp.log at $(date)"
