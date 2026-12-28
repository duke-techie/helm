#!/bin/bash
helm install my-duke duke -n duke --create-namespace
helm list -n duke
kubectl get all -n duke
