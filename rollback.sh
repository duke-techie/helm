#!/bin/bash
helm history my-duke -n duke
read -p "enter revision number you want to rollback to which version: " r
helm rollback my-duke $r -n duke
