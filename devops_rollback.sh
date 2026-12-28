#!/bin/bash
helm history my-devops -n devops
read -p "enter revision number you want to rollback to which version: " r
helm rollback my-devops $r -n devops
