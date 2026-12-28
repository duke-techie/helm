#!/bin/bash
helm install mongodb oci://registry-1.docker.io/bitnamicharts/mongodb -n mongo --create-namespace
helm list -n mongo
kubectl get all -n mongo
