#! /bin/sh
set -e
# Make directories setting permissions to allow
# mosquitto image to run.
# Yes, ugo +rw (666) is sub-optimum solution.
# Watch this space:
# https://github.com/eclipse-mosquitto/mosquitto/issues/1078
#

working_dir="mosquitto"
target_dirs="config data log"
log_file="mosquitto.log"
db_file="mosquitto.db"
pass_file="password_file"
target_files="log/$log_file data/$db_file config/$pass_file"

# make directories if they don't exist
# this helps with testing the script
echo "Creating $working_dir directory, if it doesn't exist"
mkdir -p $working_dir
cd $working_dir

#create directories, if they don't exist
for file in $target_dirs; do
  echo "Creating $working_dir/$file directory, if it doesn't exist."
  mkdir -p $target_dirs
done

# create and set permission on files
umask 001 # to set 666 on files
for file in $target_files; do
  echo "Creating $working_dir/$file, setting permissions."
  touch $file || true
done
