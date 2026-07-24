#!/bin/bash

velero backup create backup-projet-app \
--include-namespaces projet-app \
--wait

velero backup get
