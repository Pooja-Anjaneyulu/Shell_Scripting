#!/bin/bash

#This script simply calls both the scripts in sequence.
#path of both the scripts
create_script="/home/ubuntu/bash/create-logfile-script.sh"
delete_script="/home/ubuntu/bash/test.sh"

#call both the scripts
/bin/bash "$create_script"
/bin/bash "$delete_script"

