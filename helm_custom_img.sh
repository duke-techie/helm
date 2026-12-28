#!/bin/bash
helm install my-duke duke -n duke --create-namespace
helm list -n duke
kubectl get all -n duke
sed -i 's/1.38.0/1.39.0/g' ./duke/Chart.yaml
helm upgrade my-duke duke -n duke -f Chart.yaml
kubectl get all -n duke
helm history my-duke -n duke
helm rollback my-duke 1 -n duke
kubectl get all -n duke
