#!/bin/bash
set -e

sleep 20

if [ "$HOSTNAME" = "mysql1" ]; then
  echo ">>> Bootstrapping Group Replication on mysql1..."
  mysql -uroot -proot123 -e "SET GLOBAL group_replication_bootstrap_group=ON;"
  mysql -uroot -proot123 -e "START GROUP_REPLICATION;"
  mysql -uroot -proot123 -e "SET GLOBAL group_replication_bootstrap_group=OFF;"
else
  echo ">>> Joining node $HOSTNAME to group..."
  mysql -uroot -proot123 -e "START GROUP_REPLICATION;"
fi
