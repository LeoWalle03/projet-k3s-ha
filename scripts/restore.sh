#!/bin/bash

velero restore create \
--from-backup backup-projet-app \
--wait

velero restore get
